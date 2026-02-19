<?php

namespace App\Filament\Widgets;

use App\Models\User;
use App\Models\PowerBiDashboardAccessLog;
use Filament\Widgets\ChartWidget;
use Illuminate\Support\Facades\DB;

class MostActiveUsersChart extends ChartWidget
{
    protected static ?string $heading = 'Usuarios más activos';
    protected static ?string $maxHeight = '300px';
    protected int | string | array $columnSpan = 'full';

    protected function getData(): array
    {
        $topUsers = User::select('name')
            ->join('power_bi_dashboard_access_logs', 'users.id', '=', 'power_bi_dashboard_access_logs.user_id')
            ->groupBy('users.id', 'name')
            ->orderByRaw('COUNT(power_bi_dashboard_access_logs.id) DESC')
            ->limit(5)
            ->pluck('name');

        $views = PowerBiDashboardAccessLog::select(DB::raw('user_id, COUNT(*) as total'))
            ->whereNotNull('user_id')
            ->groupBy('user_id')
            ->orderByDesc('total')
            ->limit(5)
            ->pluck('total');

        return [
            'datasets' => [
                [
                    'label' => 'Vistas',
                    'data' => $views,
                    'backgroundColor' => '#372C53',
                ],
            ],
            'labels' => $topUsers,
        ];
    }

    protected function getType(): string
    {
        return 'bar';
    }

    protected function getOptions(): array
    {
        return [
            'indexAxis' => 'y', // Barras horizontales
            'plugins' => [
                'legend' => [
                    'display' => false,
                ],
            ],
            'scales' => [
                'x' => [
                    'beginAtZero' => true,
                ],
            ],
        ];
    }
}
