<?php

namespace App\Filament\Pages;

use Filament\Pages\Dashboard as BaseDashboard;

class Dashboard extends BaseDashboard
{
    // Personalizar la página de dashboard
    protected static ?string $title = 'Metricas de Usabilidad';
    
    protected static ?string $navigationIcon = 'heroicon-o-home';
    
    protected static ?string $navigationLabel = 'Metricas de Usabilidad';
    
    protected static ?int $navigationSort = -2; // Para que aparezca al principio
}
