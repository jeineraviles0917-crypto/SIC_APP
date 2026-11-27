<?php

namespace App\Services;

use App\Models\Cargo;
use App\Repositories\Contracts\CargoRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class CargoService
{
    public function __construct(
        private CargoRepositoryInterface $cargos
    ) {
    }

    public function listarCargos(): Collection
    {
        return $this->cargos->findAll();
    }

    public function consultarCargo(int $id): Cargo
    {
        return $this->obtenerCargo($id);
    }

    public function crearCargo(array $data): Cargo
    {
        $data = $this->limpiar($data);

        if ($this->cargos->findByNombre($data['nombre_cargo'])) {
            throw new DomainException('Ya existe un cargo con ese nombre.');
        }

        $data['estado_cargo'] = 'Activo';

        return $this->cargos->save($data);
    }

    public function actualizarCargo(int $id, array $data): Cargo
    {
        $cargo = $this->obtenerCargo($id);
        $data = $this->limpiar($data);

        if (isset($data['nombre_cargo'])) {
            $otro = $this->cargos->findByNombre($data['nombre_cargo']);

            if ($otro && (int) $otro->id_cargo !== (int) $cargo->id_cargo) {
                throw new DomainException('Ya existe un cargo con ese nombre.');
            }
        }

        return $this->cargos->save($data, $id);
    }

    public function activarInactivarCargo(int $id): Cargo
    {
        $cargo = $this->obtenerCargo($id);

        if ($cargo->estado_cargo === 'Activo') {
            if ($this->cargos->contarEmpleadosActivos($id) > 0) {
                throw new DomainException(
                    'No se puede inactivar el cargo porque tiene empleados activos asignados.'
                );
            }

            return $this->cargos->save(['estado_cargo' => 'Inactivo'], $id);
        }

        return $this->cargos->save(['estado_cargo' => 'Activo'], $id);
    }

    private function limpiar(array $data): array
    {
        $data = array_intersect_key($data, array_flip(['nombre_cargo', 'descripcion_cargo']));

        if (isset($data['nombre_cargo'])) {
            $data['nombre_cargo'] = trim($data['nombre_cargo']);
        }

        return $data;
    }

    private function obtenerCargo(int $id): Cargo
    {
        $cargo = $this->cargos->findById($id);

        if (! $cargo) {
            throw new DomainException('El cargo no existe.');
        }

        return $cargo;
    }
}