<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;

class Vacante extends Model
{
    protected $table = 't_vacantes';
    protected $primaryKey = 'id_vacante';
    public $timestamps = false;

    protected $fillable = [
        'codigo_vacante',
        'id_cargo',
        'id_solicitante',
        'id_empleado_reemplazo',
        'area',
        'motivo_vacante',
        'estado_vacante',
    ];

    public function cargo(): BelongsTo
    {
        return $this->belongsTo(Cargo::class, 'id_cargo', 'id_cargo');
    }

    public function solicitante(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_solicitante', 'id_empleado');
    }

    public function empleadoReemplazo(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_empleado_reemplazo', 'id_empleado');
    }

    public function reemplazo(): BelongsTo
    {
        return $this->empleadoReemplazo();
    }

    public function postulaciones(): HasMany
    {
        return $this->hasMany(Postulacion::class, 'id_vacante', 'id_vacante');
    }

    public function ingreso(): HasOne
    {
        return $this->hasOne(Ingreso::class, 'id_vacante', 'id_vacante');
    }

    public function scopeAbiertas(Builder $query): Builder
    {
        return $query->where('estado_vacante', 'Abierta');
    }
}
