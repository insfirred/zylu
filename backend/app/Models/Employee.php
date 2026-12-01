<?php

namespace App\Models;

use Carbon\Carbon;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Employee extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',
        'email',
        'designation',
        'join_date',
        'is_active',
    ];

    protected function casts(): array
    {
        return [
            'join_date' => 'date',
            'is_active' => 'boolean',
        ];
    }

    public function getYearsOfServiceAttribute(): int
    {
        return (int) $this->join_date->diffInYears(Carbon::today());
    }

    public function getIsHighlightedAttribute(): bool
    {
        return $this->is_active
            && $this->join_date->copy()->addYears(5)->lt(Carbon::today());
    }
}
