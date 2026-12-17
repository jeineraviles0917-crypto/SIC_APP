<?php

namespace App\Services;

use App\Models\Ingreso;
use App\Repositories\Contracts\IngresoRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class IngresoService
{
    public function __construct(
        private IngresoRepositoryInterface $ingresos
    ) {
    }

    public function listarIngresos(): Collection
    {
        return $this->ingresos->findAll();
    }

    public function consultarIngreso(int $id): Ingreso
    {
        $ingreso = $this->ingresos->findById($id);
        if (! $ingreso) {
            throw new DomainException('El registro de ingreso no existe.');
        }
        return $ingreso;
    }

    public function crearIngreso(array $data): Ingreso
    {
        return $this->ingresos->save([
            'id_empleado' => $data['id_empleado'],
            'id_vacante' => $data['id_vacante'],
            'id_responsable_th' => $data['id_responsable_th'] ?? null,
            'id_jefe_inmediato' => $data['id_jefe_inmediato'] ?? null,
            'gestionar_ingreso' => $data['gestionar_ingreso'] ?? 'Pendiente',
            'validacion_documental' => $data['validacion_documental'] ?? 'Pendiente',
            'vinculacion' => $data['vinculacion'] ?? 'Pendiente',
            'controlar_cumplimientos_requisitos' => $data['controlar_cumplimientos_requisitos'] ?? 'Pendiente',
        ]);
    }

    public function actualizarIngreso(int $id, array $data): Ingreso
    {
        $ingreso = $this->consultarIngreso($id);

        return $this->ingresos->save([
            'id_responsable_th' => $data['id_responsable_th'] ?? $ingreso->id_responsable_th,
            'id_jefe_inmediato' => $data['id_jefe_inmediato'] ?? $ingreso->id_jefe_inmediato,
            'gestionar_ingreso' => $data['gestionar_ingreso'] ?? $ingreso->gestionar_ingreso,
            'validacion_documental' => $data['validacion_documental'] ?? $ingreso->validacion_documental,
            'vinculacion' => $data['vinculacion'] ?? $ingreso->vinculacion,
            'controlar_cumplimientos_requisitos' => $data['controlar_cumplimientos_requisitos'] ?? $ingreso->controlar_cumplimientos_requisitos,
        ], $id);
    }
}
