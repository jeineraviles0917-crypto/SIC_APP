<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Solicitud extends Model
{
    protected $table = 't_solicitudes';
    protected $primaryKey = 'id_solicitud';
    public $timestamps = false;

    protected $fillable = [
        'id_empleado',
        'id_tipo_solicitud',
        'descripcion_solicitud',
        'fecha_solicitud',
        'estado_solicitud',
        'id_autorizador',
    ];

    protected function casts(): array
    {
        return ['fecha_solicitud' => 'datetime'];
    }

    public function empleado(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_empleado', 'id_empleado');
    }

    public function tipo(): BelongsTo
    {
        return $this->belongsTo(TipoSolicitud::class, 'id_tipo_solicitud', 'id_tipo_solicitud');
    }

    public function anexos(): HasMany
    {
        return $this->hasMany(AnexoSolicitud::class, 'id_solicitud', 'id_solicitud');
    }

    public function autorizaciones(): HasMany
    {
        return $this->hasMany(Autorizacion::class, 'id_solicitud', 'id_solicitud')->orderBy('nivel');
    }

    public function respuesta(): HasOne
    {
        return $this->hasOne(RespuestaSolicitud::class, 'id_solicitud', 'id_solicitud');
    }
}