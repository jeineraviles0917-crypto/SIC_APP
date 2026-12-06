<?php

namespace App\Http\Controllers;

use App\Services\CertificadoService;
use DomainException;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\View\View;

class CertificadoController extends Controller
{
    public function __construct(
        private CertificadoService $service
    ) {
    }

    public function laboral(Request $request, int $id): View|RedirectResponse
    {
        try {
            $datos = $this->service->certificadoLaboral($request->user(), $id);
        } catch (DomainException $e) {
            return redirect()->route('solicitudes.show', $id)
                ->withErrors(['certificado' => $e->getMessage()]);
        }

        return view('certificados.laboral', $datos);
    }
}