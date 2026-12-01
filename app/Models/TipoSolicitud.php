<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

class TipoSolicitud extends Model
{
    protected $table = 't_tipo_solicitudes';
    protected $primaryKey = 'id_tipo_solicitud';
    public $timestamps = false;

    protected $fillable = [
        'nombre_tipo_solicitud',
        'descripcion_tipo_solicitud',
        'descripcion_tramite',
        'soporte_documento',
        'estado_tipo_solicitud',
    ];

    public function scopeActivos(Builder $query): Builder
    {
        return $query->where('estado_tipo_solicitud', 'Activo');
    }
}