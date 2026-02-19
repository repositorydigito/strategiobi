<?php

namespace App\Filament\Widgets;

use App\Models\PowerBiDashboardAccessLog;
use Filament\Widgets\TableWidget as BaseWidget;
use Filament\Tables;
use Filament\Tables\Table;

class DailyViewsTable extends BaseWidget
{
    protected static ?string $heading = 'Vistas Diarias (últimos 10)';
    protected int | string | array $columnSpan = 'full';

    public function table(Table $table): Table
    {
        return $table
            ->query(
                PowerBiDashboardAccessLog::query()
                    ->latest('accessed_at')
                    ->limit(10)
            )
            ->columns([
                Tables\Columns\TextColumn::make('dashboard.title')
                    ->label('Reporte')
                    ->sortable(),
                Tables\Columns\TextColumn::make('user.name')
                    ->label('Usuario')
                    ->default('-')
                    ->sortable(),
                Tables\Columns\TextColumn::make('access_ip')
                    ->label('IP')
                    ->sortable(),
                Tables\Columns\TextColumn::make('accessed_at')
                    ->label('Fecha y Hora')
                    ->dateTime('d/m/Y H:i')
                    ->sortable(),
            ]);
    }
}
