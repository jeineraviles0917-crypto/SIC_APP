<?php

namespace App\Repositories\Contracts;

use App\Models\EmpleadoJefe;
use Illuminate\Database\Eloquent\Collection;

interface EmpleadoJefeRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?EmpleadoJefe;

    public function findJefeVigente(int $idEmpleado): ?EmpleadoJefe;

    public function save(array $data, ?int $id = null): EmpleadoJefe;

    public function finalizarRelacionesActivas(int $idEmpleado): void;
}
