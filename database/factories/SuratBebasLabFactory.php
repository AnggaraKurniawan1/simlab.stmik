<?php

namespace Database\Factories;

use App\Models\SuratBebasLab;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<SuratBebasLab>
 */
class SuratBebasLabFactory extends Factory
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
            'tanggal_pengajuan' => $this->faker->date(),
            'status' => 'menunggu',
        ];
    }
}
