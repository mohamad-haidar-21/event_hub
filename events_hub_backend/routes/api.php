<?php

use Illuminate\Http\Request;
use App\Http\Controllers\AuthController;
use App\Http\Controllers\EventController;
use Illuminate\Support\Facades\Route;

Route::post("/register", [AuthController::class, "register"]); 
Route::post("/login", [AuthController::class,"login"]);


Route::middleware('auth:sanctum')->group(function () {
    Route::post('/logout', [AuthController::class, 'logout']);
    Route::get('/profile', [AuthController::class, 'profile']);
    Route::put('/profile', [AuthController::class, 'updateProfile']);
    Route::delete('/profile/{id}', [AuthController::class, 'deleteUser']);

    // Events routes
    Route::get('/events', [EventController::class, 'index']);       // List all events
    Route::get('/events/{id}', [EventController::class, 'show']);   // Event details
    Route::post('/events', [EventController::class, 'store']);      // Create event
    Route::put('/events/{id}', [EventController::class, 'update']); // Update event
    Route::delete('/events/{id}', [EventController::class, 'destroy']); // Delete event

    // Participation
    Route::post('/events/{id}/join', [EventController::class, 'join']);
    Route::post('/events/{id}/leave', [EventController::class, 'leave']);
});
Route::middleware(['auth:sanctum', 'admin'])
    ->prefix('admin')
    ->group(function () {
        Route::get('/users', [AuthController::class, 'listUsers']);
        Route::delete('/users/{id}', [AuthController::class, 'deleteUser']);
        Route::put('/users/{id}', [AuthController::class, 'updateUser']);
        Route::put('/users/{id}/promote', [AuthController::class, 'promoteToAdmin']);

        Route::get('/events', [EventController::class, 'adminListEvents']);
        Route::delete('/events/{id}', [EventController::class, 'adminDeleteEvent']);
        Route::put('/events/{id}', [EventController::class, 'editEvent']);
    });
