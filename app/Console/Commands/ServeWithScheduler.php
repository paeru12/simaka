<?php

namespace App\Console\Commands;

use Illuminate\Console\Command;
use Symfony\Component\Process\Process;

class ServeWithScheduler extends Command
{
    protected $signature = 'serve:with-scheduler';

    protected $description = 'Start Laravel development server with scheduler';

    public function handle()
    {
        $this->info('Starting Laravel server...');
        $this->info('Starting scheduler...');
        $this->newLine();

        $php = PHP_BINARY;
        $artisan = base_path('artisan');

        // Laravel development server
        $server = new Process([
            $php,
            $artisan,
            'serve',
        ]);

        // Laravel scheduler
        $scheduler = new Process([
            $php,
            $artisan,
            'schedule:work',
        ]);

        $server->setTimeout(null);
        $scheduler->setTimeout(null);

        $server->start(function ($type, $buffer) {
            echo $buffer;
        });

        $scheduler->start(function ($type, $buffer) {
            echo $buffer;
        });

        $this->info('Laravel server and scheduler are running.');
        $this->newLine();
        $this->line('Press Ctrl+C to stop.');

        // Tunggu sampai salah satu process berhenti
        while ($server->isRunning() || $scheduler->isRunning()) {
            usleep(100000);
        }

        return self::SUCCESS;
    }
}