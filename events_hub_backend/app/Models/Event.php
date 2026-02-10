<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Event extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'description',
        'location',
        'date_time',
        'max_attendees',
        'creator_id',
    ];

    protected $casts = [
        'date_time' => 'datetime',
    ];

    public function creator()
    {
        return $this->belongsTo(User::class, 'creator_id');
    }

    // Users who joined this event
    public function attendees()
    {
        return $this->belongsToMany(User::class, 'event_user')->withTimestamps();
    }
}
