<?php

namespace Database\Factories;

use App\Models\JadwalSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<JadwalSertifikasi>
 */
class JadwalSertifikasiFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'skema_id' => \App\Models\SkemaSertifikasi::factory(),
            'tanggal' => $this->faker->date(),
            'kuota' => $this->faker->numberBetween(10, 50),
        ];
    }
}
