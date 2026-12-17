<?php

namespace App\Repositories;

use App\Models\Ingreso;
use App\Repositories\Contracts\IngresoRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class IngresoRepository implements IngresoRepositoryInterface
{
    public function findAll(): Collection
    {
        return Ingreso::with(['empleado', 'vacante.cargo', 'responsableTH', 'jefeInmediato'])->orderByDesc('id_ingreso')->get();
    }

    public function findById(int $id): ?Ingreso
    {
        return Ingreso::with(['empleado', 'vacante.cargo', 'responsableTH', 'jefeInmediato'])->find($id);
    }

    public function save(array $data, ?int $id = null): Ingreso
    {
        if ($id === null) {
            return Ingreso::create($data);
        }

        $ingreso = Ingreso::findOrFail($id);
        $ingreso->update($data);

        return $ingreso;
    }

    public function delete(int $id): bool
    {
        return Ingreso::destroy($id) > 0;
    }
}
