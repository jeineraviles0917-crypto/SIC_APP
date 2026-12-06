<?php

namespace App\Repositories;

use App\Models\Autorizacion;
use App\Repositories\Concerns\EjecutaProcedimientos;
use App\Repositories\Contracts\AutorizacionRepositoryInterface;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\DB;

class AutorizacionRepository implements AutorizacionRepositoryInterface
{
    use EjecutaProcedimientos;

    public function findById(int $id): ?Autorizacion
    {
        return Autorizacion::with([
            'solicitud.empleado.cargo',
            'solicitud.tipo',
            'solicitud.anexos',
            'solicitud.autorizaciones.autorizador',
            'solicitud.respuesta.usuarioResponsable',
        ])->find($id);
    }

    public function findPendientesDeAutorizador(int $idEmpleado): Collection
    {
        return $this->pendientes($idEmpleado)
            ->with(['solicitud.empleado', 'solicitud.tipo'])
            ->orderBy('fecha_limite')
            ->get();
    }

    public function contarPendientes(int $idEmpleado): int
    {
        return $this->pendientes($idEmpleado)->count();
    }

    public function crear(int $idSolicitud, int $idAutorizador, int $idUsuarioResponsable, int $ronda, int $nivel, int $diasLimite): int
    {
        return (int) $this->llamar(function () use ($idSolicitud, $idAutorizador, $idUsuarioResponsable, $ronda, $nivel, $diasLimite) {
            DB::statement(
                'CALL sp_autorizacion_crear(?, ?, ?, ?, ?, ?, @id_autorizacion)',
                [$idSolicitud, $idAutorizador, $idUsuarioResponsable, $ronda, $nivel, $diasLimite]
            );

            return DB::selectOne('SELECT @id_autorizacion AS id')->id;
        });
    }

    public function registrarDecision(int $idAutorizacion, string $decision, ?string $observacion): void
    {
        $this->llamar(function () use ($idAutorizacion, $decision, $observacion) {
            DB::statement('CALL sp_autorizacion_registrar_decision(?, ?, ?)', [$idAutorizacion, $decision, $observacion]);
        });
    }

    private function pendientes(int $idEmpleado): Builder
    {
        return Autorizacion::where('id_autorizador', $idEmpleado)
            ->where(function (Builder $q) {
                $q->whereNull('decision')->orWhere('decision', 'Pendiente');
            });
    }
}