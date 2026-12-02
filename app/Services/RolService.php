<?php

namespace App\Services;

use App\Models\Rol;
use App\Repositories\Contracts\RolRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class RolService
{
    private const ROL_ADMINISTRADOR = 'Administrador';

    public function __construct(
        private RolRepositoryInterface $roles
    ) {
    }

    public function listarRoles(): Collection
    {
        return $this->roles->findAll();
    }

    public function consultarRol(int $id): Rol
    {
        return $this->obtenerRol($id);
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
            if ($rol->nombre_rol === self::ROL_ADMINISTRADOR
                && $data['nombre_rol'] !== self::ROL_ADMINISTRADOR) {
                throw new DomainException('El nombre del rol Administrador no se puede cambiar.');
            }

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

        if ($rol->estado_rol === 'Activo') {
            if ($rol->nombre_rol === self::ROL_ADMINISTRADOR) {
                throw new DomainException('El rol Administrador no se puede inactivar.');
            }

            if ($this->roles->contarUsuariosActivos($id) > 0) {
                throw new DomainException(
                    'No se puede inactivar el rol porque tiene usuarios activos asignados.'
                );
            }

            return $this->roles->save(['estado_rol' => 'Inactivo'], $id);
        }

        return $this->roles->save(['estado_rol' => 'Activo'], $id);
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