<?php

namespace App\Repositories;

use App\Models\Cargo;
use App\Repositories\Contracts\CargoRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;
use Illuminate\Support\Facades\DB;

class CargoRepository implements CargoRepositoryInterface
{
    public function findAll(): Collection
    {
        return Cargo::orderBy('nombre_cargo')->get();
    }

    public function findById(int $id): ?Cargo
    {
        return Cargo::find($id);
    }

    public function findByNombre(string $nombre): ?Cargo
    {
        return Cargo::where('nombre_cargo', $nombre)->first();
    }

    public function save(array $data, ?int $id = null): Cargo
    {
        if ($id === null) {
            return Cargo::create($data);
        }

        $cargo = Cargo::findOrFail($id);
        $cargo->update($data);

        return $cargo;
    }

    public function delete(int $id): bool
    {
        return Cargo::destroy($id) > 0;
    }

    public function contarEmpleadosActivos(int $idCargo): int
    {
        return DB::table('t_empleado')
            ->where('id_cargo', $idCargo)
            ->where('estado_laboral', 'Activo')
            ->count();
    }
}