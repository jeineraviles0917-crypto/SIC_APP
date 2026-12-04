<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class AnexoSolicitud extends Model
{
    protected $table = 't_anexos_solicitud';
    protected $primaryKey = 'id_documento_solicitud';
    public $timestamps = false;

    protected $fillable = [
        'id_solicitud',
        'tipo_documento',
        'nombre_archivo',
        'ruta_archivo',
        'fecha_carga',
        'estado_documento',
    ];

    protected function casts(): array
    {
        return ['fecha_carga' => 'datetime'];
    }
}