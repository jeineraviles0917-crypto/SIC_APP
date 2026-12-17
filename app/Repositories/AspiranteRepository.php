<?php

namespace App\Repositories;

use App\Models\Aspirante;
use App\Repositories\Contracts\AspiranteRepositoryInterface;
use Illuminate\Database\Eloquent\Collection;

class AspiranteRepository implements AspiranteRepositoryInterface
{
    public function findAll(): Collection
    {
        return Aspirante::with('soportes')->orderBy('fecha_registro', 'desc')->get();
    }

    public function findById(int $id): ?Aspirante
    {
        return Aspirante::with('soportes')->find($id);
    }

    public function findByDocumento(string $documento): ?Aspirante
    {
        return Aspirante::where('numero_documento', $documento)->first();
    }

    public function findByCorreo(string $correo): ?Aspirante
    {
        return Aspirante::where('correo_electronico', $correo)->first();
    }

    public function save(array $data, ?int $id = null): Aspirante
    {
        if ($id === null) {
            return Aspirante::create($data);
        }

        $aspirante = Aspirante::findOrFail($id);
        $aspirante->update($data);

        return $aspirante;
    }

    public function delete(int $id): bool
    {
        return Aspirante::destroy($id) > 0;
    }
}