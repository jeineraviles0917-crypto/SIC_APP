<?php

namespace App\Services;

use App\Models\Autorizacion;
use App\Models\Usuario;
use App\Repositories\Contracts\AutorizacionRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use DomainException;
use Illuminate\Auth\Access\AuthorizationException;
use Illuminate\Database\Eloquent\Collection;

class AutorizacionService
{
    public function __construct(
        private AutorizacionRepositoryInterface $autorizaciones,
        private EmpleadoRepositoryInterface $empleados
    ) {
    }

    public function listarPendientes(Usuario $usuario): Collection
    {
        $empleado = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

        if (! $empleado) {
            return new Collection();
        }

        return $this->autorizaciones->findPendientesDeAutorizador((int) $empleado->id_empleado);
    }

    public function consultar(Usuario $usuario, int $id): Autorizacion
    {
        $autorizacion = $this->autorizaciones->findById($id);

        if (! $autorizacion) {
            throw new DomainException('La autorización no existe.');
        }

        $empleado = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

        if (! $empleado || (int) $autorizacion->id_autorizador !== (int) $empleado->id_empleado) {
            throw new AuthorizationException('Esta autorización no está asignada a usted.');
        }

        return $autorizacion;
    }

    public function decidir(Usuario $usuario, int $id, string $decision, ?string $observacion): void
    {
        $this->consultar($usuario, $id);

        if (! in_array($decision, ['Aprobada', 'Rechazada'], true)) {
            throw new DomainException('La decisión no es válida.');
        }

        $observacion = $observacion !== null ? trim($observacion) : null;

        if ($decision === 'Rechazada' && ($observacion === null || $observacion === '')) {
            throw new DomainException('Para rechazar una solicitud debes escribir el motivo.');
        }

        $this->autorizaciones->registrarDecision($id, $decision, $observacion ?: null);
    }
}