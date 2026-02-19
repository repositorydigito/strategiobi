<?php

namespace App\Http\Controllers;

use App\Models\Tenant;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Log;

class TenantRedirectController extends Controller
{
    /**
     * Redirige al usuario a su tenant principal o al primer tenant al que tiene acceso
     */
    public function redirectToUserTenant(Request $request)
    {
        $user = Auth::user();
        
        if (!$user) {
            return redirect()->route('login');
        }
        
        Log::info('TenantRedirectController - Redirigiendo usuario a su tenant', [
            'user_id' => $user->id,
            'user_email' => $user->email,
        ]);
        
        // Si es administrador global, redirigir al panel de administración
        if ($user->is_admin) {
            Log::info('TenantRedirectController - Usuario es admin global, redirigiendo a panel admin');
            return redirect()->route('filament.admin.pages.dashboard');
        }
        
        // Obtener todos los tenants a los que el usuario tiene acceso
        $userTenants = $user->getAllTenants();
        
        Log::info('TenantRedirectController - Tenants disponibles para el usuario', [
            'tenant_count' => $userTenants->count(),
            'tenant_ids' => $userTenants->pluck('id')->toArray(),
        ]);
        
        if ($userTenants->isEmpty()) {
            Log::warning('TenantRedirectController - Usuario no tiene acceso a ningún tenant', [
                'user_id' => $user->id,
            ]);
            abort(403, 'No tienes acceso a ninguna organización. Contacta al administrador.');
        }
        
        // Priorizar el tenant principal del usuario
        if ($user->tenant_id) {
            $primaryTenant = $userTenants->firstWhere('id', $user->tenant_id);
            if ($primaryTenant) {
                Log::info('TenantRedirectController - Redirigiendo a tenant principal', [
                    'tenant_id' => $primaryTenant->id,
                    'tenant_slug' => $primaryTenant->slug,
                ]);
                return redirect()->route('cliente.power-bi.index', ['tenant' => $primaryTenant->slug]);
            }
        }
        
        // Si no hay tenant principal o no está en la lista, usar el primer tenant disponible
        $firstTenant = $userTenants->first();
        
        Log::info('TenantRedirectController - Redirigiendo a primer tenant disponible', [
            'tenant_id' => $firstTenant->id,
            'tenant_slug' => $firstTenant->slug,
        ]);
        
        return redirect()->route('cliente.power-bi.index', ['tenant' => $firstTenant->slug]);
    }
}
