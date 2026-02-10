<?php

namespace App\Http\Controllers;

use App\Models\Event;
use App\Models\User;
use Illuminate\Http\Request;

class AdminEventController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $events = Event::with('creator')
            ->withCount('attendees')
            ->latest('date_time')
            ->paginate(10);

        return view('admin.events.index', compact('events'));
    }
    

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Event $event)
    {
        $event->load(['creator', 'attendees']);
        return view('admin.events.edit', compact('event'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Event $event)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'location' => 'required|string|max:255',
            'date_time' => 'required|date',
            'max_attendees' => 'required|integer|min:1',
        ]);

        $event->update($request->only([
            'title',
            'description',
            'location',
            'date_time',
            'max_attendees',
        ]));

        return redirect()->route('admin.events.index')->with('success', 'Event updated successfully.');
    }
    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Event $event)
    {
        $event->delete();
        return back()->with('success', 'Event deleted successfully.');
    }

    public function removeAttendee(Event $event, User $user)
    {
        if (!$event->attendees()->whereKey($user->id)->exists()) {
            return back()->with('error', 'User is not an attendee of this event.');
        }

        $event->attendees()->detach($user->id);

        return back()->with('success', 'Attendee removed successfully.');
    }
}
