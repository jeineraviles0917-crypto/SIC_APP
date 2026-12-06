<?php

namespace App\Services;

use App\Models\Usuario;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use Carbon\Carbon;
use DomainException;
use Illuminate\Auth\Access\AuthorizationException;

class CertificadoService
{
    public function __construct(
        private SolicitudService $solicitudes,
        private EmpleadoRepositoryInterface $empleados
    ) {
    }

    /**
     * Datos del certificado laboral de una solicitud.
     * Talento Humano puede verlo siempre; el colaborador solo cuando ya fue expedido.
     *
     * @return array<string, mixed>
     */
    public function certificadoLaboral(Usuario $usuario, int $idSolicitud): array
    {
        $solicitud = $this->solicitudes->consultarParaUsuario($usuario, $idSolicitud);

        $nombreTipo = mb_strtolower((string) $solicitud->tipo?->nombre_tipo_solicitud);

        if (! str_contains($nombreTipo, 'certificado laboral')) {
            throw new DomainException('Esta solicitud no es un certificado laboral.');
        }

        $esTH = $usuario->rol?->nombre_rol === 'Talento Humano';

        if (! $esTH) {
            $propio = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

            if (! $propio || (int) $propio->id_empleado !== (int) $solicitud->id_empleado) {
                throw new AuthorizationException('Este certificado no le pertenece.');
            }

            if (! $solicitud->respuesta || ! in_array($solicitud->estado_solicitud, ['Aprobada', 'Cerrada'], true)) {
                throw new DomainException('El certificado aún no ha sido expedido por Talento Humano.');
            }
        }

        $empleado = $solicitud->empleado;

        if (! $empleado) {
            throw new DomainException('No se encontró el empleado de la solicitud.');
        }

        $retirado = $empleado->estado_laboral === 'Retirado' && $empleado->fecha_retiro !== null;
        $fin = $retirado ? $empleado->fecha_retiro : Carbon::now();
        $tiempo = $empleado->fecha_ingreso ? $empleado->fecha_ingreso->diff($fin) : null;

        $expedicion = $solicitud->respuesta?->fecha_respuesta ?? Carbon::now();
        $firmante = $solicitud->respuesta?->usuarioResponsable?->empleado ?? $usuario->empleado;

        return [
            'numero' => sprintf('CL-%s-%04d', $expedicion->format('Y'), $solicitud->id_solicitud),
            'solicitud' => $solicitud,
            'empleado' => $empleado,
            'retirado' => $retirado,
            'tiempo' => $tiempo,
            'salario' => $empleado->salario_basico,
            'expedicion' => $expedicion,
            'firmante' => $firmante,
        ];
    }
}