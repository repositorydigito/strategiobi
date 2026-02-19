<?php

namespace App\Console\Commands;

use App\Models\User;
use App\Models\Tenant;
use Illuminate\Console\Command;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Schema;

class MigrateToMultiTenant extends Command
{
    /**
     * The name and signature of the console command.
     *
     * @var string
     */
    protected $signature = 'app:migrate-to-multi-tenant';

    /**
     * The console command description.
     *
     * @var string
     */
    protected $description = 'Migra los datos existentes a la nueva estructura multi-tenant';

    /**
     * Execute the console command.
     */
    public function handle()
    {
        $this->info('Iniciando migración a multi-tenant...');

        // Verificar si la tabla tenant_user existe
        if (!Schema::hasTable('tenant_user')) {
            $this->error('La tabla tenant_user no existe. Ejecute las migraciones primero.');
            return 1;
        }

        // Obtener todos los usuarios que tienen un tenant_id
        $users = User::whereNotNull('tenant_id')->get();
        $this->info("Se encontraron {$users->count()} usuarios con tenant_id.");

        $bar = $this->output->createProgressBar($users->count());
        $bar->start();

        DB::beginTransaction();

        try {
            foreach ($users as $user) {
                // Verificar si el usuario ya tiene este tenant en la relación
                $existingRelation = DB::table('tenant_user')
                    ->where('user_id', $user->id)
                    ->where('tenant_id', $user->tenant_id)
                    ->exists();

                if (!$existingRelation) {
                    // Crear la relación en la tabla pivot
                    DB::table('tenant_user')->insert([
                        'user_id' => $user->id,
                        'tenant_id' => $user->tenant_id,
                        'is_tenant_admin' => $user->is_tenant_admin ? 1 : 0,
                        'created_at' => now(),
                        'updated_at' => now(),
                    ]);

                    $this->line(" - Usuario {$user->name} (ID: {$user->id}) asociado al tenant {$user->tenant_id}");
                }

                $bar->advance();
            }

            DB::commit();
            $bar->finish();

            $this->newLine();
            $this->info('Migración completada con éxito.');

            return 0;
        } catch (\Exception $e) {
            DB::rollBack();
            $this->error("Error durante la migración: {$e->getMessage()}");
            Log::error("Error en MigrateToMultiTenant: {$e->getMessage()}", [
                'trace' => $e->getTraceAsString()
            ]);

            return 1;
        }
    }
}
