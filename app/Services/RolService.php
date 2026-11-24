<?php

namespace App\Services;

use App\Models\Rol;
use App\Repositories\Contracts\RolRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class RolService
{
    public function __construct(
        private RolRepositoryInterface $roles
    ) {
    }

    public function listarRoles(): Collection
    {
        return $this->roles->findAll();
    }

    public function crearRol(array $data): Rol
    {
        if ($this->roles->findByNombre($data['nombre_rol'])) {
            throw new DomainException('Ya existe un rol con ese nombre.');
        }

        $data['estado_rol'] = $data['estado_rol'] ?? 'Activo';

        return $this->roles->save($data);
    }

    public function actualizarRol(int $id, array $data): Rol
    {
        $rol = $this->obtenerRol($id);

        if (isset($data['nombre_rol'])) {
            $otro = $this->roles->findByNombre($data['nombre_rol']);

            if ($otro && (int) $otro->id_rol !== (int) $rol->id_rol) {
                throw new DomainException('Ya existe un rol con ese nombre.');
            }
        }

        return $this->roles->save($data, $id);
    }

    public function activarInactivarRol(int $id): Rol
    {
        $rol = $this->obtenerRol($id);

        if ($rol->nombre_rol === 'Administrador' && $rol->estado_rol === 'Activo') {
            throw new DomainException('El rol Administrador no se puede inactivar.');
        }

        $nuevoEstado = $rol->estado_rol === 'Activo' ? 'Inactivo' : 'Activo';

        return $this->roles->save(['estado_rol' => $nuevoEstado], $id);
    }

    private function obtenerRol(int $id): Rol
    {
        $rol = $this->roles->findById($id);

        if (! $rol) {
            throw new DomainException('El rol no existe.');
        }

        return $rol;
    }
}