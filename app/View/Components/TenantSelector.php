<?php

namespace App\View\Components;

use App\Models\Tenant;
use Illuminate\View\Component;
use Illuminate\Support\Collection;

class TenantSelector extends Component
{
    /**
     * Lista de tenants disponibles
     *
     * @var Collection
     */
    public $tenants;
    
    /**
     * Tenant actual
     *
     * @var Tenant
     */
    public $currentTenant;
    
    /**
     * Create a new component instance.
     *
     * @param Collection $tenants
     * @param Tenant $currentTenant
     * @return void
     */
    public function __construct(Collection $tenants, Tenant $currentTenant)
    {
        $this->tenants = $tenants;
        $this->currentTenant = $currentTenant;
    }

    /**
     * Get the view / contents that represent the component.
     *
     * @return \Illuminate\Contracts\View\View|\Closure|string
     */
    public function render()
    {
        return view('components.tenant-selector');
    }
}
