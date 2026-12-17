<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;

class Aspirante extends Model
{
    protected $table = 't_aspirante';
    protected $primaryKey = 'id_aspirante';
    public $timestamps = false;

    protected $fillable = [
        'numero_documento',
        'tipo_documento',
        'nombre_aspirante',
        'apellido_aspirante',
        'fecha_nacimiento',
        'correo_electronico',
        'numero_celular',
        'estado_aspirante',
        'fecha_registro',
    ];

    protected function casts(): array
    {
        return [
            'fecha_nacimiento' => 'datetime',
            'fecha_registro' => 'datetime',
        ];
    }

    public function soportes(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(SoporteAspirante::class, 'id_aspirante', 'id_aspirante');
    }

    public function postulaciones(): \Illuminate\Database\Eloquent\Relations\HasMany
    {
        return $this->hasMany(Postulacion::class, 'id_aspirante', 'id_aspirante');
    }

    public function scopeActivos(Builder $query): Builder
    {
        return $query->where('estado_aspirante', '<>', 'Inactivo');
    }

    public function scopeEnProceso(Builder $query): Builder
    {
        return $query->whereIn('estado_aspirante', ['Registrado', 'En proceso']);
    }
}