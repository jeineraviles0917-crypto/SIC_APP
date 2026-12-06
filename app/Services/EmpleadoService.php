<?php

namespace App\Services;

use App\Models\Empleado;
use App\Models\Usuario;
use App\Repositories\Contracts\EmpleadoJefeRepositoryInterface;
use App\Repositories\Contracts\EmpleadoRepositoryInterface;
use DomainException;

class EmpleadoService
{
    public function __construct(
        private EmpleadoRepositoryInterface $empleados,
        private EmpleadoJefeRepositoryInterface $jefes
    ) {
    }

    public function empleadoDe(Usuario $usuario): Empleado
    {
        $empleado = $this->empleados->findByUsuarioId((int) $usuario->id_usuario);

        if (! $empleado) {
            throw new DomainException('Tu usuario no tiene un registro de empleado asociado.');
        }

        return $empleado;
    }

    /**
     * @return array{empleado: Empleado, jefe: ?Empleado}
     */
    public function consultarPerfil(Usuario $usuario): array
    {
        $empleado = $this->empleadoDe($usuario);
        $relacion = $this->jefes->findJefeVigente((int) $empleado->id_empleado);

        return ['empleado' => $empleado, 'jefe' => $relacion?->jefe];
    }

    public function actualizarDatosPersonales(Usuario $usuario, array $data): Empleado
    {
        $empleado = $this->empleadoDe($usuario);

        $datos = [
            'correo_personal' => trim($data['correo_personal']),
            'numero_celular' => trim($data['numero_celular']),
        ];

        return $this->empleados->save($datos, (int) $empleado->id_empleado);
    }
}