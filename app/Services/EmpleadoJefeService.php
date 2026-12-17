<?php

namespace App\Services;

use App\Models\EmpleadoJefe;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use Carbon\Carbon;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class EmpleadoJefeService
{
    public function __construct(
        private EmpleadoJefeRepositoryInterface $relaciones
    ) {
    }

    public function listarRelaciones(): Collection
    {
        return $this->relaciones->findAll();
    }

    public function consultarRelacion(int $id): EmpleadoJefe
    {
        $relacion = $this->relaciones->findById($id);
        if (! $relacion) {
            throw new DomainException('La asignación de jefe no existe.');
        }
        return $relacion;
    }

    public function asignarJefe(array $data): EmpleadoJefe
    {
        $idEmpleado = (int) $data['id_empleado'];
        $idJefe = (int) $data['id_jefe'];

        if ($idEmpleado === $idJefe) {
            throw new DomainException('Un empleado no puede ser su propio jefe.');
        }

        // Finalizar relación vigente anterior antes de asignar nueva
        $this->relaciones->finalizarRelacionesActivas($idEmpleado);

        return $this->relaciones->save([
            'id_empleado' => $idEmpleado,
            'id_jefe' => $idJefe,
            'fecha_inicio' => $data['fecha_inicio'] ?? Carbon::now(),
            'estado_relacion' => 'Vigente',
        ]);
    }

    public function finalizarRelacion(int $id): void
    {
        $relacion = $this->consultarRelacion($id);
        $relacion->update([
            'estado_relacion' => 'Inactivo',
            'fecha_fin' => Carbon::now(),
        ]);
    }
}
