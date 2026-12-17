<?php

namespace App\Repositories;

use App\Models\EmpleadoJefe;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;
use Carbon\Carbon;

class EmpleadoJefeRepository implements EmpleadoJefeRepositoryInterface
{
    public function findAll(): Collection
    {
        return EmpleadoJefe::with(['empleado.cargo', 'jefe.cargo'])->orderByDesc('id_empleado_jefe')->get();
    }

    public function findById(int $id): ?EmpleadoJefe
    {
        return EmpleadoJefe::with(['empleado', 'jefe'])->find($id);
    }

    public function findJefeVigente(int $idEmpleado): ?EmpleadoJefe
    {
        return EmpleadoJefe::with('jefe')
            ->vigente()
            ->where('id_empleado', $idEmpleado)
            ->first();
    }

    public function save(array $data, ?int $id = null): EmpleadoJefe
    {
        if ($id === null) {
            return EmpleadoJefe::create($data);
        }

        $relacion = EmpleadoJefe::findOrFail($id);
        $relacion->update($data);

        return $relacion;
    }

    public function finalizarRelacionesActivas(int $idEmpleado): void
    {
        EmpleadoJefe::where('id_empleado', $idEmpleado)
            ->where('estado_relacion', 'Vigente')
            ->update([
                'estado_relacion' => 'Inactivo',
                'fecha_fin' => Carbon::now(),
            ]);
    }
}
