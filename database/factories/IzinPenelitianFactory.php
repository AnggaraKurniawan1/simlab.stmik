<?php

namespace Database\Factories;

use App\Models\IzinPenelitian;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<IzinPenelitian>
 */
class IzinPenelitianFactory extends Factory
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
            'judul_penelitian' => $this->faker->sentence(),
            'tujuan' => $this->faker->paragraph(),
            'status' => 'menunggu',
        ];
    }
}
