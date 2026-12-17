<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Postulacion extends Model
{
    protected $table = 't_postulacion';
    protected $primaryKey = 'id_postulacion';
    public $timestamps = false;

    protected $fillable = [
        'id_vacante',
        'id_aspirante',
        'fecha_postulacion',
        'estado_postulacion',
        'observacion',
    ];

    protected function casts(): array
    {
        return [
            'fecha_postulacion' => 'datetime',
        ];
    }

    public function vacante(): BelongsTo
    {
        return $this->belongsTo(Vacante::class, 'id_vacante', 'id_vacante');
    }

    public function aspirante(): BelongsTo
    {
        return $this->belongsTo(Aspirante::class, 'id_aspirante', 'id_aspirante');
    }
}
