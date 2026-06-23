<?php

namespace Database\Factories;

use App\Models\SuratBebasLab;
use Illuminate\Database\Eloquent\Factories\Factory;

class SuratBebasLabFactory extends Factory
{
    public function definition(): array
    {
        return [
            'user_id' => \App\Models\User::factory(),
            'tanggal_pengajuan' => $this->faker->date(),
            'status' => 'menunggu',
        ];
    }
}
