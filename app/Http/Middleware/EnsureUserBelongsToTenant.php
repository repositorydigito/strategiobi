<?php

namespace App\Http\Middleware;

use Closure;
use Filament\Facades\Filament;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;
use Symfony\Component\HttpFoundation\Response;
use App\Models\User;


class EnsureUserBelongsToTenant
{
    public function handle(Request $request, Closure $next): Response
    {
        Log::info('Middleware EnsureUserBelongsToTenant: Entrando a handle().'); // Log inicio

        $user = Auth::user();
        $tenant = Filament::getTenant();

        // Información detallada para debugging
        if ($user && $tenant) {
            Log::debug('EnsureUserBelongsToTenant - Detalles:', [
                'user_id' => $user->id,
                'user_email' => $user->email,
                'user_tenant_id' => $user->tenant_id,
                'is_admin' => $user->is_admin ? 'true' : 'false',
                'is_tenant_admin' => $user->is_tenant_admin ? 'true' : 'false',
                'tenant_id' => $tenant->id,
                'tenant_name' => $tenant->name,
                'tenant_slug' => $tenant->slug,
                'comparación_ids' => ((string)$user->tenant_id === (string)$tenant->id) ? 'true' : 'false',
            ]);
        }

        // Verificar si el usuario tiene acceso al tenant
        // - Administradores globales tienen acceso a todos los tenants
        // - Usuarios tienen acceso a todos los tenants a los que pertenecen (principal o adicionales)
        $userBelongsToTenant = false;

        if ($user && $tenant) {
            if ($user->is_admin) {
                $userBelongsToTenant = true;
                Log::info('EnsureUserBelongsToTenant: Acceso permitido - Usuario es administrador global');
            }
            else {
                // Verificar si el tenant está en la lista de tenants del usuario
                $userTenants = $user->getAllTenants();
                $userTenantIds = $userTenants->pluck('id')->toArray();

                if (in_array($tenant->id, $userTenantIds)) {
                    $userBelongsToTenant = true;
                    Log::info('EnsureUserBelongsToTenant: Acceso permitido - Usuario tiene acceso a este tenant');
                }
            }
        }

        if ($userBelongsToTenant) {
            Log::info("Middleware EnsureUserBelongsToTenant: Acceso permitido para usuario ID {$user->id} al tenant ID {$tenant->id}");
            $response = $next($request);
            Log::info('Middleware EnsureUserBelongsToTenant: Saliendo de handle() - Acceso permitido.'); // Log fin permitido
            return $response;
        }

        // Verificar que tanto usuario como tenant existan antes de registrar el log
        if ($user && $tenant) {
            Log::warning("Middleware EnsureUserBelongsToTenant: Acceso DENEGADO para usuario ID {$user->id} al tenant ID {$tenant->id}");
        } else {
            Log::warning('Middleware EnsureUserBelongsToTenant: Acceso DENEGADO - Usuario o tenant no disponible');
        }

        // Si el usuario tiene acceso a otros tenants, redirigir al primero
        if ($user && $user->getAllTenants()->isNotEmpty()) {
            $firstTenant = $user->getAllTenants()->first();
            Log::info('EnsureUserBelongsToTenant: Redirigiendo a otro tenant disponible', [
                'user_id' => $user->id,
                'tenant_id' => $firstTenant->id,
                'tenant_slug' => $firstTenant->slug,
            ]);

            // Construir la URL de redirección manteniendo la misma estructura de ruta
            $currentPath = $request->path();
            $segments = explode('/', $currentPath);

            // Reemplazar el segmento del tenant con el nuevo slug
            if (count($segments) > 1) {
                $segments[1] = $firstTenant->slug;
                $newPath = implode('/', $segments);
                return redirect($newPath);
            }

            // Si no podemos construir la ruta, redirigir a la ruta principal del tenant
            return redirect()->route('cliente.power-bi.index', ['tenant' => $firstTenant->slug]);
        }

        Log::error('Middleware EnsureUserBelongsToTenant: Abortando con 403.'); // Log abort

        // Mensaje de error más amigable y seguro (evitando posibles errores si user o tenant son nulos)
        $errorMessage = 'No tienes acceso a esta organización.';

        // Añadir detalles técnicos solo si tanto usuario como tenant existen
        if ($user && $tenant) {
            $errorMessage .= sprintf(
                ' [Usuario: %s, Organización solicitada: %s]',
                $user->email,
                $tenant->name
            );
        }

        abort(403, $errorMessage);
    }
}
