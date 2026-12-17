<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class EmpleadoJefe extends Model
{
    protected $table = 't_empleado_jefe';
    protected $primaryKey = 'id_empleado_jefe';
    public $timestamps = false;

    protected $fillable = [
        'id_empleado',
        'id_jefe',
        'fecha_inicio',
        'fecha_fin',
        'estado_relacion',
    ];

    protected function casts(): array
    {
        return ['fecha_inicio' => 'datetime', 'fecha_fin' => 'datetime'];
    }

    public function jefe(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_jefe', 'id_empleado');
    }

    public function scopeVigente(Builder $query): Builder
    {
        return $query->where('estado_relacion', 'Vigente');
    }

    public function empleado(): \Illuminate\Database\Eloquent\Relations\BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_empleado', 'id_empleado');
    }
}
