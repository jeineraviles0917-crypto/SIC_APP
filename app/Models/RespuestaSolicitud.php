<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class RespuestaSolicitud extends Model
{
    protected $table = 't_respuesta_solicitud';
    protected $primaryKey = 'id_respuesta';
    public $timestamps = false;

    protected $fillable = [
        'id_solicitud',
        'id_usuario_responsable',
        'respuesta',
        'observacion_responsable',
        'fecha_respuesta',
    ];

    protected function casts(): array
    {
        return ['fecha_respuesta' => 'datetime'];
    }

    public function usuarioResponsable(): BelongsTo
    {
        return $this->belongsTo(Usuario::class, 'id_usuario_responsable', 'id_usuario');
    }

    public function solicitud(): \Illuminate\Database\Eloquent\Relations\BelongsTo
    {
        return $this->belongsTo(Solicitud::class, 'id_solicitud', 'id_solicitud');
    }
}
