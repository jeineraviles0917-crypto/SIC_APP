<?php

namespace App\Services;

use App\Models\Vacante;
use App\Repositories\Contracts\VacanteRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class VacanteService
{
    public function __construct(
        private VacanteRepositoryInterface $vacantes
    ) {
    }

    public function listarVacantes(): Collection
    {
        return $this->vacantes->findAll();
    }

    public function consultarVacante(int $id): Vacante
    {
        $vacante = $this->vacantes->findById($id);
        if (! $vacante) {
            throw new DomainException('La vacante no existe.');
        }
        return $vacante;
    }

    public function crearVacante(array $data): Vacante
    {
        return $this->vacantes->save([
            'codigo_vacante' => strtoupper(trim($data['codigo_vacante'])),
            'id_cargo' => $data['id_cargo'] ?? null,
            'id_solicitante' => $data['id_solicitante'] ?? null,
            'id_empleado_reemplazo' => $data['id_empleado_reemplazo'] ?? null,
            'area' => trim($data['area'] ?? ''),
            'motivo_vacante' => trim($data['motivo_vacante'] ?? ''),
            'estado_vacante' => 'Abierta',
        ]);
    }

    public function actualizarVacante(int $id, array $data): Vacante
    {
        $vacante = $this->vacantes->findById($id);
        if (! $vacante) {
            throw new DomainException('La vacante no existe.');
        }

        return $this->vacantes->save([
            'id_cargo' => $data['id_cargo'] ?? $vacante->id_cargo,
            'id_empleado_reemplazo' => $data['id_empleado_reemplazo'] ?? $vacante->id_empleado_reemplazo,
            'area' => trim($data['area'] ?? $vacante->area),
            'motivo_vacante' => trim($data['motivo_vacante'] ?? $vacante->motivo_vacante),
            'estado_vacante' => $data['estado_vacante'] ?? $vacante->estado_vacante,
        ], $id);
    }
}
