<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('hari_liburs', function (Blueprint $table) {

            $table->string('id', 36)->primary();

            $table->string('nama', 150);

            $table->date('tanggal_mulai');

            $table->date('tanggal_selesai');

            $table->enum('jenis', [
                'NASIONAL',
                'SEKOLAH'
            ]);

            $table->enum('sumber', [
                'MANUAL',
                'NAGER'
            ])->default('MANUAL');

            $table->boolean('aktif')->default(true);

            $table->timestamps();

            // Index
            $table->index('tanggal_mulai');
            $table->index('tanggal_selesai');
            $table->index('aktif');
            $table->index('jenis');
            $table->index('sumber');

            // Hindari data identik
            $table->unique([
                'nama',
                'tanggal_mulai',
                'tanggal_selesai'
            ], 'kalender_unique');
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('hari_liburs');
    }
};
