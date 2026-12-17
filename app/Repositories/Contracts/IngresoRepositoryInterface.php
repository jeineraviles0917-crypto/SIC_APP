<?php

namespace App\Repositories\Contracts;

use App\Models\Ingreso;
use Illuminate\Database\Eloquent\Collection;

interface IngresoRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Ingreso;

    public function save(array $data, ?int $id = null): Ingreso;

    public function delete(int $id): bool;
}
