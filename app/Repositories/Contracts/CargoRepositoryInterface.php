<?php

namespace App\Repositories\Contracts;

use App\Models\Cargo;
use Illuminate\Database\Eloquent\Collection;

interface CargoRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Cargo;

    public function findByNombre(string $nombre): ?Cargo;

    public function save(array $data, ?int $id = null): Cargo;

    public function delete(int $id): bool;

    public function contarEmpleadosActivos(int $idCargo): int;
}