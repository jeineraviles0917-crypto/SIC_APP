<?php

namespace App\Repositories;

use App\Models\Vacante;
use App\Repositories\Contracts\VacanteRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class VacanteRepository implements VacanteRepositoryInterface
{
    public function findAll(): Collection
    {
        return Vacante::with(['cargo', 'solicitante', 'reemplazo'])->orderByDesc('id_vacante')->get();
    }

    public function findById(int $id): ?Vacante
    {
        return Vacante::with(['cargo', 'solicitante', 'reemplazo', 'postulaciones.aspirante'])->find($id);
    }

    public function save(array $data, ?int $id = null): Vacante
    {
        if ($id === null) {
            return Vacante::create($data);
        }

        $vacante = Vacante::findOrFail($id);
        $vacante->update($data);

        return $vacante;
    }

    public function delete(int $id): bool
    {
        return Vacante::destroy($id) > 0;
    }
}
