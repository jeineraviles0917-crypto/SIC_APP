<?php

namespace App\Repositories;

use App\Models\Rol;
use App\Models\Usuario;
use App\Repositories\Contracts\RolRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class RolRepository implements RolRepositoryInterface
{
    public function findAll(): Collection
    {
        return Rol::all();
    }

    public function findById(int $id): ?Rol
    {
        return Rol::find($id);
    }

    public function findByNombre(string $nombre): ?Rol
    {
        return Rol::where('nombre_rol', $nombre)->first();
    }

    public function save(array $data, ?int $id = null): Rol
    {
        if ($id === null) {
            return Rol::create($data);
        }

        $rol = Rol::findOrFail($id);
        $rol->update($data);

        return $rol;
    }

    public function delete(int $id): bool
    {
        return Rol::destroy($id) > 0;
    }

    public function contarUsuariosActivos(int $idRol): int
    {
        return Usuario::where('id_rol', $idRol)
            ->where('estado_cuenta', 'Activo')
            ->count();
    }
}