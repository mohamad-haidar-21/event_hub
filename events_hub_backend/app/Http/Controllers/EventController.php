<?php

namespace App\Http\Controllers;
use App\Models\Event;
use Illuminate\Http\Request;

class EventController extends Controller
{
    public function index(){
        $events = Event::with('creator')->withCount('attendees')->orderBy('date_time','asc')->get();
        return response()->json($events);
    }
    public function store(Request $request){
        $validated = $request->validate([
            'title' => 'required|string|max:255',
            'description' => 'required|string',
            'location' => 'required|string|max:255',
            'date_time' => 'required|date|after:now',
            'max_attendees' => 'required|integer|min:1',
        ]);
        $validated['creator_id'] = $request->user()->id;

        $event = Event::create($validated);

        return response()->json($event, 201);
    }
    public function show($id)
{
    $event = Event::with(['creator', 'attendees'])
                ->withCount('attendees')
                ->find($id);

    if (!$event) {
        return response()->json(['message' => 'Event not found'], 404);
    }

    return response()->json($event);
}

    public function update(Request $request,$id){
        $event = Event::find($id);
        if (!$event) {
            return response()->json(['message' => 'Event not found'], 404);
        }

        $validated = $request->validate([
            'title' => 'sometimes|required|string|max:255',
            'description' => 'sometimes|required|string',
            'location' => 'sometimes|required|string|max:255',
            'date_time' => 'sometimes|required|date|after:now',
            'max_attendees' => 'sometimes|required|integer|min:1',
        ]);

        $event->update($validated);

        return response()->json($event);
    }
    public function destroy($id){
        $event = Event::find($id);
        if (!$event) {
            return response()->json(['message' => 'Event not found'], 404);
        }

        $event->delete();

        return response()->json(['message' => 'Event deleted successfully']);
    }
    public function join($id){
        $event = Event::find($id);
        if (!$event) {
            return response()->json(['message' => 'Event not found'], 404);
        }
        if($event->attendees()->where('user_id', auth()->id())->exists()){
            return response()->json(['message' => 'Already joined this event'], 409);
        }
        if($event->attendees()->count() >= $event->max_attendees){
            return response()->json(['message' => 'Event is full'], 403);
        }
        $event->attendees()->attach(auth()->id());
        return response()->json(['message' => 'Successfully joined the event']);

    }
    public function leave($id){
        $event = Event::find($id);
        if (!$event) {
            return response()->json(['message' => 'Event not found'], 404);
        }
        if(!$event->attendees()->where('user_id', auth()->id())->exists()){
            return response()->json(['message' => 'Not joined in this event'], 409);
        }
        $event->attendees()->detach(auth()->id());
        return response()->json(['message' => 'Successfully left the event']);
    }

}

