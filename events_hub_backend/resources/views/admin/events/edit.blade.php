@extends('admin.layout')

@section('content')
    <div class="d-flex align-items-center justify-content-between mb-3">
        <div>
            <h3 class="fw-bold mb-1">Edit Event</h3>
            <p class="text-muted mb-0">Update event details and manage attendees</p>
        </div>
        <a href="{{ route('admin.events.index') }}" class="btn btn-outline-secondary">
            <i class="bi bi-arrow-left"></i> Back to events
        </a>
    </div>

    @if(session('success'))
        <div class="alert alert-success">{{ session('success') }}</div>
    @endif

    @if(session('error'))
        <div class="alert alert-danger">{{ session('error') }}</div>
    @endif

    <div class="row g-3">
        <div class="col-lg-8">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <form action="{{ route('admin.events.update', $event) }}" method="POST">
                        @csrf
                        @method('PUT')

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Title</label>
                                <input type="text" name="title" class="form-control"
                                       value="{{ old('title', $event->title) }}" required>
                                @error('title')
                                    <div class="text-danger small">{{ $message }}</div>
                                @enderror
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Date &amp; Time</label>
                                <input type="datetime-local" name="date_time" class="form-control"
                                       value="{{ old('date_time', $event->date_time?->format('Y-m-d\\TH:i')) }}" required>
                                @error('date_time')
                                    <div class="text-danger small">{{ $message }}</div>
                                @enderror
                            </div>
                        </div>

                        <div class="mt-3">
                            <label class="form-label">Location</label>
                            <input type="text" name="location" class="form-control"
                                   value="{{ old('location', $event->location) }}" required>
                            @error('location')
                                <div class="text-danger small">{{ $message }}</div>
                            @enderror
                        </div>

                        <div class="mt-3">
                            <label class="form-label">Max Attendees</label>
                            <input type="number" name="max_attendees" class="form-control" min="1"
                                   value="{{ old('max_attendees', $event->max_attendees) }}" required>
                            @error('max_attendees')
                                <div class="text-danger small">{{ $message }}</div>
                            @enderror
                        </div>

                        <div class="mt-3">
                            <label class="form-label">Description</label>
                            <textarea name="description" rows="4" class="form-control" required>{{ old('description', $event->description) }}</textarea>
                            @error('description')
                                <div class="text-danger small">{{ $message }}</div>
                            @enderror
                        </div>

                        <div class="mt-4 d-flex gap-2">
                            <button class="btn btn-primary">
                                <i class="bi bi-save"></i> Save changes
                            </button>
                            <a href="{{ route('admin.events.index') }}" class="btn btn-outline-secondary">Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-lg-4">
            <div class="card border-0 shadow-sm mb-3">
                <div class="card-body">
                    <h6 class="fw-bold">Event Info</h6>
                    <div class="small text-muted">Creator</div>
                    <div class="mb-2">{{ $event->creator?->name ?? '-' }}</div>
                    <div class="small text-muted">Attendees</div>
                    <div>{{ $event->attendees->count() }} / {{ $event->max_attendees }}</div>
                </div>
            </div>

            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex align-items-center justify-content-between mb-2">
                        <h6 class="fw-bold mb-0">Attendees</h6>
                    </div>
                    @if($event->attendees->isEmpty())
                        <div class="text-muted small">No attendees yet.</div>
                    @else
                        <ul class="list-group list-group-flush">
                            @foreach($event->attendees as $attendee)
                                <li class="list-group-item d-flex align-items-center justify-content-between px-0">
                                    <div>
                                        <div class="fw-semibold">{{ $attendee->name }}</div>
                                        <div class="text-muted small">{{ $attendee->email }}</div>
                                    </div>
                                    <form action="{{ route('admin.events.attendees.destroy', [$event, $attendee]) }}" method="POST"
                                          onsubmit="return confirm('Remove this attendee?');">
                                        @csrf
                                        @method('DELETE')
                                        <button class="btn btn-sm btn-outline-danger">
                                            <i class="bi bi-x-circle"></i> Remove
                                        </button>
                                    </form>
                                </li>
                            @endforeach
                        </ul>
                    @endif
                </div>
            </div>

            <div class="card border-0 shadow-sm mt-3">
                <div class="card-body">
                    <form action="{{ route('admin.events.destroy', $event) }}" method="POST"
                          onsubmit="return confirm('Delete this event?');">
                        @csrf
                        @method('DELETE')
                        <button class="btn btn-outline-danger w-100">
                            <i class="bi bi-trash"></i> Delete event
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>
@endsection
