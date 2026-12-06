<?php

namespace App\Repositories\Contracts;

use App\Models\EmpleadoJefe;

interface EmpleadoJefeRepositoryInterface
{
    public function findJefeVigente(int $idEmpleado): ?EmpleadoJefe;
}