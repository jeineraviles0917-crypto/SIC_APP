<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Casts\Attribute;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Empleado extends Model
{
    protected $table = 't_empleado';
    protected $primaryKey = 'id_empleado';
    public $timestamps = false;

    protected $fillable = [
        'id_usuario',
        'id_cargo',
        'numero_documento',
        'tipo_documento',
        'nombre_empleado',
        'apellido_empleado',
        'fecha_nacimiento',
        'correo_personal',
        'numero_celular',
        'fecha_ingreso',
        'fecha_retiro',
        'estado_laboral',
    ];

    protected function casts(): array
    {
        return [
            'fecha_nacimiento' => 'datetime',
            'fecha_ingreso' => 'datetime',
            'fecha_retiro' => 'datetime',
        ];
    }

    public function usuario(): BelongsTo
    {
        return $this->belongsTo(Usuario::class, 'id_usuario', 'id_usuario');
    }

    public function cargo(): BelongsTo
    {
        return $this->belongsTo(Cargo::class, 'id_cargo', 'id_cargo');
    }

    protected function nombreCompleto(): Attribute
    {
        return Attribute::get(
            fn () => trim("{$this->nombre_empleado} {$this->apellido_empleado}")
        );
    }

    public function scopeActivos(Builder $query): Builder
    {
        return $query->where('estado_laboral', 'Activo');
    }
}