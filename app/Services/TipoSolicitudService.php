<?php

namespace App\Services;

use App\Models\TipoSolicitud;
use App\Repositories\Contracts\TipoSolicitudRepositoryInterface;
use DomainException;
use Illuminate\Database\Eloquent\Collection;

class TipoSolicitudService
{
    public function __construct(
        private TipoSolicitudRepositoryInterface $tipos
    ) {
    }

    public function listarTipos(): Collection
    {
        return $this->tipos->findAll();
    }

    public function listarTiposActivos(): Collection
    {
        return $this->tipos->findActivos();
    }

    public function consultarTipo(int $id): TipoSolicitud
    {
        return $this->obtenerTipo($id);
    }

    public function crearTipo(array $data): TipoSolicitud
    {
        $data = $this->limpiar($data);

        if ($this->tipos->findByNombre($data['nombre_tipo_solicitud'])) {
            throw new DomainException('Ya existe un tipo de solicitud con ese nombre.');
        }

        $data['estado_tipo_solicitud'] = 'Activo';

        return $this->tipos->save($data);
    }

    public function actualizarTipo(int $id, array $data): TipoSolicitud
    {
        $tipo = $this->obtenerTipo($id);
        $data = $this->limpiar($data);

        if (isset($data['nombre_tipo_solicitud'])) {
            $otro = $this->tipos->findByNombre($data['nombre_tipo_solicitud']);

            if ($otro && (int) $otro->id_tipo_solicitud !== (int) $tipo->id_tipo_solicitud) {
                throw new DomainException('Ya existe un tipo de solicitud con ese nombre.');
            }
        }

        return $this->tipos->save($data, $id);
    }

    public function activarInactivarTipo(int $id): TipoSolicitud
    {
        $tipo = $this->obtenerTipo($id);

        $nuevoEstado = $tipo->estado_tipo_solicitud === 'Activo' ? 'Inactivo' : 'Activo';

        return $this->tipos->save(['estado_tipo_solicitud' => $nuevoEstado], $id);
    }

    private function limpiar(array $data): array
    {
        $data = array_intersect_key($data, array_flip([
            'nombre_tipo_solicitud',
            'descripcion_tipo_solicitud',
            'descripcion_tramite',
            'soporte_documento',
        ]));

        foreach ($data as $campo => $valor) {
            $valor = is_string($valor) ? trim($valor) : $valor;
            $data[$campo] = $valor === '' ? null : $valor;
        }

        return $data;
    }

    private function obtenerTipo(int $id): TipoSolicitud
    {
        $tipo = $this->tipos->findById($id);

        if (! $tipo) {
            throw new DomainException('El tipo de solicitud no existe.');
        }

        return $tipo;
    }
}