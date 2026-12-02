<?php

namespace App\Repositories;

use App\Models\AnexoSolicitud;
use App\Models\Solicitud;
use App\Repositories\Concerns\EjecutaProcedimientos;
use App\Repositories\Contracts\SolicitudRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\DB;

class SolicitudRepository implements SolicitudRepositoryInterface
{
    use EjecutaProcedimientos;

    private const RELACIONES = [
        'empleado.cargo',
        'tipo',
        'anexos',
        'autorizaciones.autorizador',
        'respuesta.usuarioResponsable',
    ];

    public function findByEmpleado(int $idEmpleado): Collection
    {
        return Solicitud::with('tipo')
            ->where('id_empleado', $idEmpleado)
            ->orderByDesc('fecha_solicitud')
            ->get();
    }

    public function findAll(): Collection
    {
        return Solicitud::with(['empleado', 'tipo', 'respuesta'])
            ->orderByDesc('fecha_solicitud')
            ->get();
    }

    public function findById(int $id): ?Solicitud
    {
        return Solicitud::with(self::RELACIONES)->find($id);
    }

    public function findAnexoById(int $id): ?AnexoSolicitud
    {
        return AnexoSolicitud::find($id);
    }

    public function radicar(int $idEmpleado, int $idTipo, string $descripcion): int
    {
        return (int) $this->llamar(function () use ($idEmpleado, $idTipo, $descripcion) {
            DB::statement('CALL sp_solicitud_radicar(?, ?, ?, @id_solicitud)', [$idEmpleado, $idTipo, $descripcion]);

            return DB::selectOne('SELECT @id_solicitud AS id')->id;
        });
    }

    public function adjuntarAnexo(int $idSolicitud, string $tipoDocumento, string $nombreArchivo, string $ruta): int
    {
        return (int) $this->llamar(function () use ($idSolicitud, $tipoDocumento, $nombreArchivo, $ruta) {
            DB::statement('CALL sp_anexo_solicitud_adjuntar(?, ?, ?, ?, @id_anexo)', [$idSolicitud, $tipoDocumento, $nombreArchivo, $ruta]);

            return DB::selectOne('SELECT @id_anexo AS id')->id;
        });
    }

    public function responder(int $idSolicitud, int $idUsuario, string $respuesta, ?string $observacion, string $nuevoEstado): int
    {
        return (int) $this->llamar(function () use ($idSolicitud, $idUsuario, $respuesta, $observacion, $nuevoEstado) {
            DB::statement('CALL sp_solicitud_responder(?, ?, ?, ?, ?, @id_respuesta)', [$idSolicitud, $idUsuario, $respuesta, $observacion, $nuevoEstado]);

            return DB::selectOne('SELECT @id_respuesta AS id')->id;
        });
    }

    public function contarPorEstado(int $idEmpleado): array
    {
        return Solicitud::where('id_empleado', $idEmpleado)
            ->selectRaw('estado_solicitud, COUNT(*) AS total')
            ->groupBy('estado_solicitud')
            ->pluck('total', 'estado_solicitud')
            ->map(fn ($total) => (int) $total)
            ->all();
    }

    public function contarSinRespuesta(): int
    {
        return Solicitud::whereDoesntHave('respuesta')
            ->where('estado_solicitud', '<>', 'Cancelada')
            ->count();
    }
}