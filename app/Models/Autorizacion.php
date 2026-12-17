<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Autorizacion extends Model
{
    protected $table = 't_autorizaciones';
    protected $primaryKey = 'id_autorizaciones';
    public $timestamps = false;

    protected $fillable = [
        'id_solicitud',
        'id_autorizador',
        'id_usuario_responsable',
        'ronda',
        'nivel',
        'decision',
        'observacion',
        'fecha_asignacion',
        'fecha_limite',
        'fecha_decision',
    ];

    protected function casts(): array
    {
        return [
            'fecha_asignacion' => 'datetime',
            'fecha_limite' => 'datetime',
            'fecha_decision' => 'datetime',
        ];
    }

    public function solicitud(): BelongsTo
    {
        return $this->belongsTo(Solicitud::class, 'id_solicitud', 'id_solicitud');
    }

    public function autorizador(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_autorizador', 'id_empleado');
    }

    public function estaPendiente(): bool
    {
        return $this->decision === null || $this->decision === 'Pendiente';
    }

    public function usuarioResponsable(): \Illuminate\Database\Eloquent\Relations\BelongsTo
    {
        return $this->belongsTo(Usuario::class, 'id_usuario_responsable', 'id_usuario');
    }
}
