<?php

namespace App\Repositories\Contracts;

use App\Models\TipoSolicitud;
use Illuminate\Database\Eloquent\Collection;

interface TipoSolicitudRepositoryInterface
{
    public function findAll(): Collection;

    public function findActivos(): Collection;

    public function findById(int $id): ?TipoSolicitud;

    public function findByNombre(string $nombre): ?TipoSolicitud;

    public function save(array $data, ?int $id = null): TipoSolicitud;

    public function delete(int $id): bool;
}