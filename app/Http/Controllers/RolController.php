<?php

namespace App\Http\Controllers;

use App\Services\RolService;
use Illuminate\View\View;

class RolController extends Controller
{
    public function __construct(
        private RolService $service
    ) {
    }

    public function index(): View
    {
        $roles = $this->service->listarRoles();

        return view('roles.index', compact('roles'));
    }
}