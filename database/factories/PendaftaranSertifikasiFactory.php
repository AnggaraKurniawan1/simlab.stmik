<?php

namespace Database\Factories;

use App\Models\PendaftaranSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

class PendaftaranSertifikasiFactory extends Factory
{
    public function definition(): array
    {
        return [
            'user_id' => \App\Models\User::factory(),
            'jadwal_id' => \App\Models\JadwalSertifikasi::factory(),
            'status' => 'menunggu',
        ];
    }
}
