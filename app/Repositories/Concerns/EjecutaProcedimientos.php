<?php

namespace App\Repositories\Concerns;

use DomainException;
use Illuminate\Database\QueryException;

trait EjecutaProcedimientos
{
    /**
     * Ejecuta un procedimiento almacenado. Los errores que la base de datos
     * lanza con SIGNAL (SQLSTATE 45000) se convierten en DomainException,
     * con el mensaje que escribió el procedimiento.
     */
    protected function llamar(callable $accion): mixed
    {
        try {
            return $accion();
        } catch (QueryException $e) {
            if (($e->errorInfo[0] ?? '') === '45000') {
                throw new DomainException($e->errorInfo[2] ?? 'La operación no está permitida.');
            }

            throw $e;
        }
    }
}