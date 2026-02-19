<?php

namespace App\Filament\Resources\UserResource\RelationManagers;

use App\Models\Tenant;
use Filament\Forms;
use Filament\Forms\Form;
use Filament\Resources\RelationManagers\RelationManager;
use Filament\Tables;
use Filament\Tables\Table;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\SoftDeletingScope;
use Illuminate\Support\Facades\Auth;

class TenantsRelationManager extends RelationManager
{
    protected static string $relationship = 'tenants';

    protected static ?string $title = 'Acceso a organizaciones adicionales';

    protected static ?string $description = 'Esta sección permite asignar organizaciones adicionales a las que el usuario puede acceder, además de su organización principal.';

    protected static ?string $recordTitleAttribute = 'name';

    public function form(Form $form): Form
    {
        return $form
            ->schema([
                Forms\Components\Select::make('tenant_id')
                    ->label('Organización')
                    ->options(function () {
                        // Obtener el usuario actual
                        $user = $this->getOwnerRecord();

                        // Obtener todos los tenants
                        $allTenants = Tenant::all();

                        // Obtener los IDs de los tenants ya asignados al usuario
                        $assignedTenantIds = $user->tenants->pluck('id')->toArray();

                        // Excluir el tenant principal del usuario
                        if ($user->tenant_id) {
                            $assignedTenantIds[] = $user->tenant_id;
                        }

                        // Filtrar los tenants que no están asignados
                        return $allTenants
                            ->whereNotIn('id', $assignedTenantIds)
                            ->pluck('name', 'id');
                    })
                    ->required()
                    ->searchable(),

                Forms\Components\Toggle::make('is_tenant_admin')
                    ->label('¿Es administrador de esta organización?')
                    ->helperText('Los administradores de organización pueden gestionar usuarios dentro de la organización')
                    ->default(false),
            ]);
    }

    public function table(Table $table): Table
    {
        return $table
            ->recordTitleAttribute('name')
            ->columns([
                Tables\Columns\TextColumn::make('name')
                    ->label('Nombre')
                    ->searchable()
                    ->sortable(),

                Tables\Columns\TextColumn::make('slug')
                    ->label('Identificador')
                    ->searchable(),

                Tables\Columns\IconColumn::make('pivot.is_tenant_admin')
                    ->label('Admin de organización')
                    ->boolean()
                    ->trueIcon('heroicon-o-check-circle')
                    ->falseIcon('heroicon-o-x-circle')
                    ->trueColor('success')
                    ->falseColor('danger'),

                Tables\Columns\IconColumn::make('is_active')
                    ->label('Activo')
                    ->boolean()
                    ->trueIcon('heroicon-o-check-circle')
                    ->falseIcon('heroicon-o-x-circle')
                    ->trueColor('success')
                    ->falseColor('danger'),
            ])
            ->filters([
                //
            ])
            ->headerActions([
                Tables\Actions\CreateAction::make()
                    ->label('Añadir organización')
                    ->modalHeading('Añadir organización al usuario')
                    ->using(function (array $data, string $model): Tenant {
                        // Obtener el tenant
                        $tenant = Tenant::find($data['tenant_id']);

                        // Obtener el usuario
                        $user = $this->getOwnerRecord();

                        // Crear la relación con los datos del pivot
                        $user->tenants()->attach($tenant->id, [
                            'is_tenant_admin' => $data['is_tenant_admin'] ?? false,
                        ]);

                        return $tenant;
                    }),
            ])
            ->actions([
                Tables\Actions\EditAction::make()
                    ->label('Editar permisos')
                    ->modalHeading('Editar permisos en la organización')
                    ->form([
                        Forms\Components\Toggle::make('is_tenant_admin')
                            ->label('¿Es administrador de esta organización?')
                            ->default(function ($record) {
                                return $record->pivot->is_tenant_admin;
                            }),
                    ])
                    ->using(function (Tenant $record, array $data): Tenant {
                        // Obtener el usuario
                        $user = $this->getOwnerRecord();

                        // Actualizar la relación con los nuevos datos del pivot
                        $user->tenants()->updateExistingPivot($record->id, [
                            'is_tenant_admin' => $data['is_tenant_admin'] ?? false,
                        ]);

                        return $record;
                    }),

                Tables\Actions\DetachAction::make()
                    ->label('Quitar acceso')
                    ->modalHeading('Quitar acceso a la organización')
                    ->modalDescription('¿Está seguro de que desea quitar el acceso del usuario a esta organización?'),
            ])
            ->bulkActions([
                Tables\Actions\BulkActionGroup::make([
                    Tables\Actions\DetachBulkAction::make(),
                ]),
            ]);
    }
}
