<?php

namespace Database\Factories;

use App\Models\PendaftaranSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<PendaftaranSertifikasi>
 */
class PendaftaranSertifikasiFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'user_id' => \App\Models\User::factory(),
            'jadwal_id' => \App\Models\JadwalSertifikasi::factory(),
            'status' => 'menunggu',
        ];
    }
}
