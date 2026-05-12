<?php

namespace Database\Factories;

use App\Models\SkemaSertifikasi;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<SkemaSertifikasi>
 */
class SkemaSertifikasiFactory extends Factory
{
    /**
     * Define the model's default state.
     *
     * @return array<string, mixed>
     */
    public function definition(): array
    {
        return [
            'nama_skema' => $this->faker->words(3, true),
            'deskripsi' => $this->faker->sentence(),
        ];
    }
}
