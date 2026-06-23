<?php

namespace Database\Factories;

use App\Models\SkemaSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

class SkemaSertifikasiFactory extends Factory
{
    public function definition(): array
    {
        return [
            'nama_skema' => $this->faker->words(3, true),
            'deskripsi' => $this->faker->sentence(),
        ];
    }
}
