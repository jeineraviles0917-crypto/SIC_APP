<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Ingreso extends Model
{
    protected $table = 't_ingreso';
    protected $primaryKey = 'id_ingreso';
    public $timestamps = false;

    protected $fillable = [
        'id_empleado',
        'id_vacante',
        'id_responsable_th',
        'id_jefe_inmediato',
        'gestionar_ingreso',
        'validacion_documental',
        'vinculacion',
        'controlar_cumplimientos_requisitos',
    ];

    public function empleado(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_empleado', 'id_empleado');
    }

    public function vacante(): BelongsTo
    {
        return $this->belongsTo(Vacante::class, 'id_vacante', 'id_vacante');
    }

    public function responsableTH(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_responsable_th', 'id_empleado');
    }

    public function jefeInmediato(): BelongsTo
    {
        return $this->belongsTo(Empleado::class, 'id_jefe_inmediato', 'id_empleado');
    }
}
