<?php

namespace App\Models;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasOne;
class Usuario extends Authenticatable
{
    protected $table = 't_usuarios';
    protected $primaryKey = 'id_usuario';
    public $timestamps = false;

    protected $fillable = [
        'id_rol',
        'numero_documento',
        'nombre_usuario',
        'correo_electronico',
        'numero_celular',
        'contrasena_almacenada',
        'estado_cuenta',
    ];

    protected $hidden = [
        'contrasena_almacenada',
    ];

    protected function casts(): array
    {
        return [
            'contrasena_almacenada' => 'hashed',
            'fecha_creacion' => 'datetime',
        ];
    }

    public function rol(): BelongsTo
    {
        return $this->belongsTo(Rol::class, 'id_rol', 'id_rol');
    }
        public function getAuthPassword(): string
    {
        return $this->contrasena_almacenada;
    }

    public function getRememberTokenName(): string
    {
        return '';
    }
        public function empleado(): HasOne
    {
        return $this->hasOne(Empleado::class, 'id_usuario', 'id_usuario');
    }
}