<?php

namespace App\Http\Middleware;

use App\Models\Tenant;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\DB;

class TenantMiddleware
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     */
    public function handle(Request $request, Closure $next): Response
    {
        $tenant = $request->route('tenant');
        $user = $request->user();

        // Log inicial básico
        Log::debug('TenantMiddleware - Inicio de verificación', [
            'ruta' => $request->path(),
            'user_id' => $user ? $user->id : 'no autenticado',
        ]);

        // Verificar si el tenant existe y convertirlo a objeto si es un slug
        if (! $tenant instanceof Tenant) {
            try {
                $tenant = Tenant::where('slug', $tenant)->firstOrFail();
                $request->route()->setParameter('tenant', $tenant);
            } catch (\Exception $e) {
                Log::error('TenantMiddleware - Tenant no encontrado', ['slug' => $tenant]);
                abort(404, 'Organización no encontrada.');
            }
        }

        // Verificar si hay un usuario autenticado
        if (! $user) {
            abort(403, 'Debes iniciar sesión para acceder a este recurso.');
        }

        // 1. PRIMERO: Administradores globales pueden acceder a cualquier tenant
        if ($user->is_admin == 1) {
            Log::info('TenantMiddleware - Administrador global accediendo a tenant', [
                'user_id' => $user->id,
                'tenant_id' => $tenant->id,
            ]);
            return $next($request);
        }

        // 2. SEGUNDO: Verificar si el usuario tiene acceso a este tenant (principal o adicional)
        $userTenants = $user->getAllTenants();
        $userTenantIds = $userTenants->pluck('id')->toArray();

        if (in_array($tenant->id, $userTenantIds)) {
            // Verificar si es admin de este tenant específico
            $isTenantAdmin = false;

            // Verificar si es admin en el tenant principal
            if ($user->is_tenant_admin && (string)$user->tenant_id === (string)$tenant->id) {
                $isTenantAdmin = true;
            }

            // Verificar si es admin en la relación pivot
            if (!$isTenantAdmin) {
                $pivotData = $user->tenants()->where('tenant_id', $tenant->id)->first();
                if ($pivotData && $pivotData->pivot->is_tenant_admin) {
                    $isTenantAdmin = true;
                }
            }

            Log::info('TenantMiddleware - Usuario accediendo a tenant permitido', [
                'user_id' => $user->id,
                'tenant_id' => $tenant->id,
                'is_tenant_admin' => $isTenantAdmin ? 'true' : 'false',
            ]);

            return $next($request);
        }

        // 4. Cualquier otro caso: denegar acceso
        Log::warning('TenantMiddleware - Acceso denegado a tenant no autorizado', [
            'user_id' => $user->id,
            'user_tenant_id' => $user->tenant_id,
            'tenant_solicitado' => $tenant->id,
        ]);

        abort(403, 'No tienes permisos para acceder a esta organización.');
    }
}
