<?php

namespace Database\Factories;

use App\Models\PeminjamanLab;
use Illuminate\Database\Eloquent\Factories\Factory;

class PeminjamanLabFactory extends Factory
{
    public function definition(): array
    {
        return [
            'user_id' => \App\Models\User::factory(),
            'ruangan' => 'Lab Komputer',
            'tanggal_pinjam' => $this->faker->date(),
            'jam_mulai' => '08:00',
            'jam_selesai' => '10:00',
            'keperluan' => $this->faker->sentence(),
            'status' => 'menunggu',
        ];
    }
}
