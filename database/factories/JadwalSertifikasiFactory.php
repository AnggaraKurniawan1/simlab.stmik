<?php

namespace Database\Factories;

use App\Models\JadwalSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

class JadwalSertifikasiFactory extends Factory
{
    public function definition(): array
    {
        return [
            'skema_id' => \App\Models\SkemaSertifikasi::factory(),
            'tanggal' => $this->faker->date(),
            'kuota' => $this->faker->numberBetween(10, 50),
        ];
    }
}
