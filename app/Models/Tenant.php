<?php

// app/Models/Tenant.php
namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\BelongsToMany;
use Filament\Models\Contracts\HasName;

class Tenant extends Model implements HasName
{
    protected $fillable = ['name', 'slug', 'is_active'];

    /**
     * Usuarios que tienen este tenant como principal
     */
    public function users()
    {
        return $this->hasMany(User::class);
    }

    /**
     * Usuarios adicionales que tienen acceso a este tenant
     * Esta es la nueva relación que permite a múltiples usuarios acceder a este tenant
     */
    public function additionalUsers()
    {
        return $this->belongsToMany(User::class, 'tenant_user')
            ->withPivot('is_tenant_admin')
            ->withTimestamps();
    }

    /**
     * Obtiene todos los usuarios que tienen acceso a este tenant
     * Combina los usuarios principales con los usuarios adicionales
     */
    public function getAllUsers()
    {
        $users = $this->users;
        $additionalUsers = $this->additionalUsers;

        if ($additionalUsers->isNotEmpty()) {
            $users = $users->merge($additionalUsers);
        }

        return $users->unique('id');
    }

    public function getFilamentName(): string
    {
        return $this->name;
    }

    /**
     * Obtiene los dashboards de Power BI asociados a este tenant
     *
     * @return BelongsToMany
     */
    public function powerBiDashboards(): BelongsToMany
    {
        return $this->belongsToMany(PowerBiDashboard::class, 'power_bi_dashboard_tenant', 'tenant_id', 'dashboard_id')
            ->withTimestamps();
    }
}
