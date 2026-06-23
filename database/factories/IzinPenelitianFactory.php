<?php

namespace Database\Factories;

use App\Models\IzinPenelitian;
use Illuminate\Database\Eloquent\Factories\Factory;

class IzinPenelitianFactory extends Factory
{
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
