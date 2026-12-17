<?php

namespace App\Repositories\Contracts;

use App\Models\Aspirante;
use Illuminate\Database\Eloquent\Collection;

interface AspiranteRepositoryInterface
{
    public function findAll(): Collection;

    public function findById(int $id): ?Aspirante;

    public function findByDocumento(string $documento): ?Aspirante;

    public function findByCorreo(string $correo): ?Aspirante;

    public function save(array $data, ?int $id = null): Aspirante;

    public function delete(int $id): bool;
}