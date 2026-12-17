<?php

namespace App\Repositories\Contracts;

use App\Models\Vacante;
use Illuminate\Database\Eloquent\Collection;

interface VacanteRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Vacante;

    public function save(array $data, ?int $id = null): Vacante;

    public function delete(int $id): bool;
}
