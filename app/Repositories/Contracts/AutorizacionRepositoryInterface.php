<?php

namespace App\Repositories\Contracts;

use App\Models\Autorizacion;
use Illuminate\Database\Eloquent\Collection;

interface AutorizacionRepositoryInterface
{
    public function findById(int $id): ?Autorizacion;

    public function findPendientesDeAutorizador(int $idEmpleado): Collection;

    public function contarPendientes(int $idEmpleado): int;

    public function crear(int $idSolicitud, int $idAutorizador, int $idUsuarioResponsable, int $ronda, int $nivel, int $diasLimite): int;

    public function registrarDecision(int $idAutorizacion, string $decision, ?string $observacion): void;
}