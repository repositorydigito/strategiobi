<div class="tenant-selector">
    <label for="tenant-select">Organización:</label>
    <select id="tenant-select" onchange="window.location.href = this.value">
        @foreach($tenants as $tenant)
            <option value="{{ route('tenant.power-bi.index', ['tenant' => $tenant->slug]) }}" 
                {{ $currentTenant->id == $tenant->id ? 'selected' : '' }}>
                {{ $tenant->name }}
            </option>
        @endforeach
    </select>
</div>

<style>
    .tenant-selector {
        display: flex;
        align-items: center;
        margin-right: 20px;
    }
    
    .tenant-selector label {
        margin-right: 10px;
        font-weight: 500;
    }
    
    .tenant-selector select {
        padding: 5px 10px;
        border-radius: 4px;
        border: 1px solid #ccc;
        background-color: white;
        font-size: 14px;
    }
</style>
