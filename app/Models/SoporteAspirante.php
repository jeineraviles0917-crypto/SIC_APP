<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class SoporteAspirante extends Model
{
    protected $table = 't_soportes_aspirante';
    protected $primaryKey = 'id_documento_aspirante';
    public $timestamps = false;
}
