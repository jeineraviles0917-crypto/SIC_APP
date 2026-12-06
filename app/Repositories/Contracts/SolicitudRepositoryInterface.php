<?php

namespace App\Repositories\Contracts;

use App\Models\AnexoSolicitud;
use App\Models\Solicitud;
use Illuminate\Database\Eloquent\Collection;

interface SolicitudRepositoryInterface
{
    public function findByEmpleado(int $idEmpleado): Collection;

    public function findAll(): Collection;

    public function findById(int $id): ?Solicitud;

    public function findAnexoById(int $id): ?AnexoSolicitud;

    public function radicar(int $idEmpleado, int $idTipo, string $descripcion): int;

    public function adjuntarAnexo(int $idSolicitud, string $tipoDocumento, string $nombreArchivo, string $ruta): int;

    public function responder(int $idSolicitud, int $idUsuario, string $respuesta, ?string $observacion, string $nuevoEstado): int;

    /** @return array<string,int> estado => total */
    public function contarPorEstado(int $idEmpleado): array;

    public function contarSinRespuesta(): int;
}