<?php

namespace App\Http\Controllers;

use App\Services\SolicitudService;
use DomainException;
use Illuminate\Filesystem\FilesystemAdapter;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Storage;
use Symfony\Component\HttpFoundation\StreamedResponse;

class AnexoController extends Controller
{
    public function __construct(
        private SolicitudService $service
    ) {
    }

    public function descargar(Request $request, int $id): StreamedResponse|RedirectResponse
    {
        try {
            $anexo = $this->service->consultarAnexo($request->user(), $id);
        } catch (DomainException $e) {
            return back()->withErrors(['anexo' => $e->getMessage()]);
        }

        /** @var FilesystemAdapter $disco */
        $disco = Storage::disk('local');

        return $disco->download($anexo->ruta_archivo, $anexo->nombre_archivo);
    }
}