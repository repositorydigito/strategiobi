<div class="w-full h-full overflow-hidden">
            @php
                use Illuminate\Support\Facades\Crypt;
                use Illuminate\Support\Str;
                use Filament\Facades\Filament;
                use Illuminate\Support\Facades\Log;
                
                // Usar directamente la URL de embed sin proxy
                $embedUrl = $record->embed_url;
                
                // Registrar el acceso para estadísticas
                try {
                    // Obtener el tenant actual del contexto de Filament
                    $tenant = Filament::getTenant();
                    $tenantId = $tenant ? $tenant->id : null;
                    
                    // Registrar el acceso en logs
                    Log::info('Preview Dashboard en Modal', [
                        'dashboard_id' => $record->id,
                        'tenant_id' => $tenantId,
                        'user_id' => auth()->check() ? auth()->id() : null,
                        'direct_url' => true
                    ]);
                } catch (\Exception $e) {
                    Log::error('Error al registrar acceso a dashboard en modal: ' . $e->getMessage());
                }
            @endphp

    @if($embedUrl)
        <iframe
            src="{{ $embedUrl }}"
            frameborder="0"
            allowfullscreen
            class="w-full h-full"
            allow="accelerometer; autoplay; clipboard-write; clipboard-read; encrypted-media; gyroscope; picture-in-picture; web-share"
            style="border: none; width: 100%; height: 100%;"
            scrolling="no"
        ></iframe>
    @else
        <div class="p-4 text-red-700 bg-red-100 border border-red-300 rounded-md h-full flex items-center justify-center">
            <strong>Error:</strong> No se encontró la URL del dashboard.
        </div>
    @endif
</div>
