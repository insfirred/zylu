<?php

namespace Database\Factories;

use App\Models\Employee;
use Illuminate\Database\Eloquent\Factories\Factory;

/**
 * @extends Factory<Employee>
 */
class EmployeeFactory extends Factory
{
    public function definition(): array
    {
        return [
            'name' => fake()->name(),
            'email' => fake()->unique()->safeEmail(),
            'designation' => fake()->jobTitle(),
            'join_date' => fake()->dateTimeBetween(
                '-10 years',
                'now'
            )->format('Y-m-d'),
            'is_active' => fake()->boolean(80),
        ];
    }
}