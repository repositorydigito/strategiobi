<?php

namespace App\Filament\Widgets;

use App\Models\PowerBiDashboard;
use App\Models\PowerBiDashboardAccessLog;
use App\Models\User;
use Filament\Widgets\ChartWidget;
use Illuminate\Support\Facades\DB;

class MostViewedReportsChart extends ChartWidget
{
    protected static ?string $heading = 'Reportes más vistos';
    protected static ?string $maxHeight = '300px';
    protected int | string | array $columnSpan = 'full';

    protected function getData(): array
    {
        $topReports = PowerBiDashboard::select('title')
            ->join('power_bi_dashboard_access_logs', 'power_bi_dashboards.id', '=', 'power_bi_dashboard_access_logs.dashboard_id')
            ->groupBy('power_bi_dashboards.id', 'title')
            ->orderByRaw('COUNT(power_bi_dashboard_access_logs.id) DESC')
            ->limit(7)
            ->pluck('title');

        $views = PowerBiDashboardAccessLog::select(DB::raw('dashboard_id, COUNT(*) as total'))
            ->groupBy('dashboard_id')
            ->orderByDesc('total')
            ->limit(7)
            ->pluck('total');

        return [
            'datasets' => [
                [
                    'label' => 'Vistas',
                    'data' => $views,
                    'backgroundColor' => '#C6AFFF',
                ],
            ],
            'labels' => $topReports,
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
