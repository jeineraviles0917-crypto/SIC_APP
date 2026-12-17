<?php

namespace App\Services;

use App\Models\Aspirante;
use App\Repositories\Contracts\AspiranteRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class AspiranteService
{
    public function __construct(
        private AspiranteRepositoryInterface $aspirantes
    ) {
    }

    public function listarAspirantes(): Collection
    {
        return $this->aspirantes->findAll();
    }

    public function consultarAspirante(int $id): Aspirante
    {
        $aspirante = $this->aspirantes->findById($id);
        if (! $aspirante) {
            throw new DomainException('El aspirante no existe.');
        }
        return $aspirante;
    }

    public function crearAspirante(array $data): Aspirante
    {
        $existente = $this->aspirantes->findByDocumento($data['numero_documento'] ?? '');
        if ($existente) {
            throw new DomainException('Ya existe un aspirante registrado con ese número de documento.');
        }

        return $this->aspirantes->save([
            'tipo_documento' => $data['tipo_documento'] ?? 'CC',
            'numero_documento' => trim($data['numero_documento']),
            'nombre_aspirante' => trim($data['nombre_aspirante']),
            'apellido_aspirante' => trim($data['apellido_aspirante']),
            'fecha_nacimiento' => $data['fecha_nacimiento'] ?? null,
            'correo_electronico' => strtolower(trim($data['correo_electronico'] ?? '')) ?: null,
            'numero_celular' => trim($data['numero_celular'] ?? '') ?: null,
            'estado_aspirante' => 'Registrado',
        ]);
    }

    public function actualizarAspirante(int $id, array $data): Aspirante
    {
        $aspirante = $this->consultarAspirante($id);

        return $this->aspirantes->save([
            'tipo_documento' => $data['tipo_documento'] ?? $aspirante->tipo_documento,
            'numero_documento' => trim($data['numero_documento'] ?? $aspirante->numero_documento),
            'nombre_aspirante' => trim($data['nombre_aspirante'] ?? $aspirante->nombre_aspirante),
            'apellido_aspirante' => trim($data['apellido_aspirante'] ?? $aspirante->apellido_aspirante),
            'fecha_nacimiento' => $data['fecha_nacimiento'] ?? $aspirante->fecha_nacimiento,
            'correo_electronico' => strtolower(trim($data['correo_electronico'] ?? $aspirante->correo_electronico ?? '')) ?: null,
            'numero_celular' => trim($data['numero_celular'] ?? $aspirante->numero_celular ?? '') ?: null,
        ], $id);
    }
}
