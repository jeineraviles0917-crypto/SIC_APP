<?php

namespace App\Repositories;

use App\Models\TipoSolicitud;
use App\Repositories\Contracts\TipoSolicitudRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class TipoSolicitudRepository implements TipoSolicitudRepositoryInterface
{
    public function findAll(): Collection
    {
        return TipoSolicitud::orderBy('nombre_tipo_solicitud')->get();
    }

    public function findActivos(): Collection
    {
        return TipoSolicitud::activos()->orderBy('nombre_tipo_solicitud')->get();
    }

    public function findById(int $id): ?TipoSolicitud
    {
        return TipoSolicitud::find($id);
    }

    public function findByNombre(string $nombre): ?TipoSolicitud
    {
        return TipoSolicitud::where('nombre_tipo_solicitud', $nombre)->first();
    }

    public function save(array $data, ?int $id = null): TipoSolicitud
    {
        if ($id === null) {
            return TipoSolicitud::create($data);
        }

        $tipo = TipoSolicitud::findOrFail($id);
        $tipo->update($data);

        return $tipo;
    }

    public function delete(int $id): bool
    {
        return TipoSolicitud::destroy($id) > 0;
    }
}