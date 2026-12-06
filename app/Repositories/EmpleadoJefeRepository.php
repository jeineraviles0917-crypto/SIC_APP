<?php

namespace App\Repositories;

use App\Models\EmpleadoJefe;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;

class EmpleadoJefeRepository implements EmpleadoJefeRepositoryInterface
{
    public function findJefeVigente(int $idEmpleado): ?EmpleadoJefe
    {
        return EmpleadoJefe::with('jefe')
            ->vigente()
            ->where('id_empleado', $idEmpleado)
            ->first();
    }
}