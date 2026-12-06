<?php

namespace App\Repositories;

use App\Models\Empleado;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class EmpleadoRepository implements EmpleadoRepositoryInterface
{
    public function findAll(): Collection
    {
        return Empleado::with(['cargo', 'usuario'])
            ->orderBy('apellido_empleado')
            ->get();
    }

    public function findById(int $id): ?Empleado
    {
        return Empleado::with(['cargo', 'usuario'])->find($id);
    }

    public function findByUsuarioId(int $idUsuario): ?Empleado
    {
        return Empleado::with(['cargo', 'usuario'])
            ->where('id_usuario', $idUsuario)
            ->first();
    }

    public function findByDocumento(string $documento): ?Empleado
    {
        return Empleado::where('numero_documento', $documento)->first();
    }

    public function save(array $data, ?int $id = null): Empleado
    {
        if ($id === null) {
            return Empleado::create($data);
        }

        $empleado = Empleado::findOrFail($id);
        $empleado->update($data);

        return $empleado;
    }

    public function delete(int $id): bool
    {
        return Empleado::destroy($id) > 0;
    }
}