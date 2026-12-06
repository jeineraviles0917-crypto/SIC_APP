<?php

namespace App\Services;

use App\Models\AnexoSolicitud;
use App\Models\Solicitud;
use App\Models\TipoSolicitud;
use App\Models\Usuario;
use App\Repositories\Contracts\AutorizacionRepositoryInterface;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use App\Repositories\Contracts\SolicitudRepositoryInterface;
use App\Repositories\Contracts\TipoSolicitudRepositoryInterface;
use DomainException;
use Illuminate\Auth\Access\AuthorizationException;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;


class SolicitudService
{
    public function __construct(
        private SolicitudRepositoryInterface $solicitudes,
        private AutorizacionRepositoryInterface $autorizaciones,
        private EmpleadoRepositoryInterface $empleados,
        private EmpleadoJefeRepositoryInterface $jefes,
        private TipoSolicitudRepositoryInterface $tipos
    ) {
    }

    public function listarMisSolicitudes(Usuario $usuario): Collection
    {
        return $this->solicitudes->findByEmpleado($this->idEmpleado($usuario));
    }

    public function listarTodas(): Collection
    {
        return $this->solicitudes->findAll();
    }

    public function tiposDisponibles(): Collection
    {
        return $this->tipos->findActivos();
    }

    /**
     * Radica la solicitud, guarda los soportes y asigna la autorización al jefe inmediato vigente.
     *
     * @param  UploadedFile[]  $archivos
     */
    public function radicar(Usuario $usuario, array $data, array $archivos = []): Solicitud
    {
        $idEmpleado = $this->idEmpleado($usuario);

        $tipo = $this->tipos->findById((int) $data['id_tipo_solicitud']);

        if (! $tipo || $tipo->estado_tipo_solicitud !== 'Activo') {
            throw new DomainException('El tipo de solicitud no está disponible.');
        }

        if ($tipo->soporte_documento && count($archivos) === 0) {
            throw new DomainException('Este trámite requiere adjuntar: ' . $tipo->soporte_documento . '.');
        }

        $idSolicitud = $this->solicitudes->radicar($idEmpleado, (int) $tipo->id_tipo_solicitud, trim($data['descripcion_solicitud']));

        $tipoDocumento = mb_substr($tipo->soporte_documento ?: 'Soporte', 0, 30);

        foreach ($archivos as $archivo) {
            $ruta = $archivo->store("solicitudes/{$idSolicitud}", 'local');

            $this->solicitudes->adjuntarAnexo(
                $idSolicitud,
                $tipoDocumento,
                mb_substr($archivo->getClientOriginalName(), 0, 255),
                $ruta
            );
        }

                       if ($this->requiereJefe($tipo)) {
            $relacion = $this->jefes->findJefeVigente($idEmpleado);

            if ($relacion && $relacion->jefe) {
                $this->autorizaciones->crear(
                    $idSolicitud,
                    (int) $relacion->id_jefe,
                    (int) $relacion->jefe->id_usuario,
                    1,
                    1,
                    3
                );
            }
        }

        return $this->solicitudes->findById($idSolicitud);
    }

    public function consultarParaUsuario(Usuario $usuario, int $id): Solicitud
    {
        $solicitud = $this->solicitudes->findById($id);

        if (! $solicitud) {
            throw new DomainException('La solicitud no existe.');
        }

        if ($usuario->rol?->nombre_rol === 'Talento Humano') {
            return $solicitud;
        }

        $empleado = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

        if ($empleado) {
            $esDueno = (int) $solicitud->id_empleado === (int) $empleado->id_empleado;
            $esAutorizador = $solicitud->autorizaciones
                ->contains(fn ($a) => (int) $a->id_autorizador === (int) $empleado->id_empleado);

            if ($esDueno || $esAutorizador) {
                return $solicitud;
            }
        }

        throw new AuthorizationException('No tiene permiso para ver esta solicitud.');
    }

    public function consultarAnexo(Usuario $usuario, int $idAnexo): AnexoSolicitud
    {
        $anexo = $this->solicitudes->findAnexoById($idAnexo);

        if (! $anexo) {
            throw new DomainException('El archivo no existe.');
        }

        $this->consultarParaUsuario($usuario, (int) $anexo->id_solicitud);

        if (! Storage::disk('local')->exists($anexo->ruta_archivo)) {
            throw new DomainException('El archivo no está disponible en el servidor.');
        }

        return $anexo;
    }

    /**
     * Estados que Talento Humano puede dar al responder (la BD no deja cambiar una solicitud ya resuelta).
     *
     * @return string[]
     */
    public function opcionesRespuesta(Solicitud $solicitud): array
    {
        if ($solicitud->respuesta || $solicitud->estado_solicitud === 'Cancelada') {
            return [];
        }

        // Si aún espera la decisión del autorizador, Talento Humano no puede responder todavía
        if ($solicitud->estado_solicitud === 'En autorizacion') {
            return [];
        }

        if (in_array($solicitud->estado_solicitud, ['Aprobada', 'Rechazada'], true)) {
            return [$solicitud->estado_solicitud];
        }

        return ['Aprobada', 'Rechazada', 'Cerrada'];
    }

    /**
     * El trámite del tipo de solicitud indica quién autoriza: si menciona al jefe,
     * la solicitud pasa primero por el jefe inmediato; si no, la atiende Talento Humano.
     */
    private function requiereJefe(TipoSolicitud $tipo): bool
    {
        return str_contains(mb_strtolower((string) $tipo->descripcion_tramite), 'jefe');
    }

    public function responder(Usuario $usuario, int $idSolicitud, array $data): void
    {
        $solicitud = $this->solicitudes->findById($idSolicitud);

        if (! $solicitud) {
            throw new DomainException('La solicitud no existe.');
        }

        if (! in_array($data['estado'], $this->opcionesRespuesta($solicitud), true)) {
            throw new DomainException('No se puede responder la solicitud con ese estado.');
        }

        $this->solicitudes->responder(
            $idSolicitud,
            (int) $usuario->id_usuario,
            trim($data['respuesta']),
            isset($data['observacion']) ? trim($data['observacion']) : null,
            $data['estado']
        );
    }

    private function idEmpleado(Usuario $usuario): int
    {
        $empleado = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

        if (! $empleado) {
            throw new DomainException('Tu usuario no tiene un registro de empleado asociado.');
        }

        return (int) $empleado->id_empleado;
    }
}