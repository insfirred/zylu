<?php

namespace App\Http\Controllers;

use App\Models\Employee;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;

class EmployeeController extends Controller
{
    public function index(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'limit' => 'sometimes|integer|min:1|max:100',
            'offset' => 'sometimes|integer|min:0',
        ]);

        $limit = $validated['limit'] ?? 20;
        $offset = $validated['offset'] ?? 0;

        $total = Employee::count();

        $employees = Employee::query()
            ->orderBy('name')
            ->orderBy('id')
            ->skip($offset)
            ->take($limit)
            ->get();

        $data = $employees->map(fn(Employee $e) => [
            'id' => $e->id,
            'name' => $e->name,
            'email' => $e->email,
            'designation' => $e->designation,
            'join_date' => $e->join_date->format('Y-m-d'),
            'is_active' => $e->is_active,
            'years_of_service' => $e->years_of_service,
            'is_highlighted' => $e->is_highlighted,
        ]);

        return response()->json([
            'data' => $data,
            'meta' => [
                'total' => $total,
                'limit' => $limit,
                'offset' => $offset,
                'has_more' => $offset + $employees->count() < $total,
            ],
        ]);
    }
}