<?php

namespace Database\Seeders;

use App\Models\Employee;
use Carbon\Carbon;
use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    public function run(): void
    {
        $today = Carbon::today();

        // Edge case 1: Long-tenured active (highlighted)
        Employee::factory()->create([
            'name' => 'Alice Veteran',
            'email' => 'alice.veteran@example.com',
            'join_date' => $today->copy()->subYears(8),
            'is_active' => true,
        ]);

        // Edge case 2: Long-tenured inactive (not highlighted)
        Employee::factory()->create([
            'name' => 'Bob Retired',
            'email' => 'bob.retired@example.com',
            'join_date' => $today->copy()->subYears(8),
            'is_active' => false,
        ]);

        // Edge case 3: Anniversary exactly today (not highlighted)
        Employee::factory()->create([
            'name' => 'Carol Fivetoday',
            'email' => 'carol.fivetoday@example.com',
            'join_date' => $today->copy()->subYears(5),
            'is_active' => true,
        ]);

        // Edge case 4: One day past 5-year anniversary (highlighted)
        Employee::factory()->create([
            'name' => 'Dave Pastfive',
            'email' => 'dave.pastfive@example.com',
            'join_date' => $today->copy()->subYears(5)->subDay(),
            'is_active' => true,
        ]);

        // Edge case 5: One day before 5-year anniversary (not highlighted)
        Employee::factory()->create([
            'name' => 'Eve Almostfive',
            'email' => 'eve.almostfive@example.com',
            'join_date' => $today->copy()->subYears(5)->addDay(),
            'is_active' => true,
        ]);

        // Edge case 6: Recent joiner active (not highlighted)
        Employee::factory()->create([
            'name' => 'Frank Newbie',
            'email' => 'frank.newbie@example.com',
            'join_date' => $today->copy()->subYear(),
            'is_active' => true,
        ]);

        // Edge case 7: Recent joiner inactive (not highlighted)
        Employee::factory()->create([
            'name' => 'Grace Gonequick',
            'email' => 'grace.gonequick@example.com',
            'join_date' => $today->copy()->subYear(),
            'is_active' => false,
        ]);

        // Same-name employees for BR-4 tie-breaker
        Employee::factory()->create([
            'name' => 'Duplicate Name',
            'email' => 'duplicate.one@example.com',
            'join_date' => $today->copy()->subYears(3),
            'is_active' => true,
        ]);

        Employee::factory()->create([
            'name' => 'Duplicate Name',
            'email' => 'duplicate.two@example.com',
            'join_date' => $today->copy()->subYears(6),
            'is_active' => true,
        ]);

        // Fill up to 50+ total
        Employee::factory()->count(45)->create();
    }
}