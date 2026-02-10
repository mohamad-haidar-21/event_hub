@extends('admin.layout')

@section('content')
    <div class="d-flex align-items-center justify-content-between mb-4">
        <div>
            <h2 class="fw-bold mb-1">Dashboard</h2>
            <p class="text-muted mb-0">Quick overview of your application</p>
        </div>
    </div>

    {{-- Primary shortcuts --}}
    <div class="row g-3 mb-4">
        <div class="col-md-6">
            <a href="{{ route('admin.users.index') }}" class="text-decoration-none">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Go to</p>
                            <h4 class="fw-bold mb-0">Users</h4>
                            <small class="text-muted">Manage accounts and admin roles</small>
                        </div>
                        <div class="rounded-circle bg-primary bg-opacity-10 d-flex align-items-center justify-content-center"
                             style="width:64px;height:64px;">
                            <i class="bi bi-people-fill text-primary fs-3"></i>
                        </div>
                    </div>
                </div>
            </a>
        </div>
        <div class="col-md-6">
            <a href="{{ route('admin.events.index') }}" class="text-decoration-none">
                <div class="card border-0 shadow-sm h-100">
                    <div class="card-body d-flex align-items-center justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Go to</p>
                            <h4 class="fw-bold mb-0">Events</h4>
                            <small class="text-muted">Edit or delete events</small>
                        </div>
                        <div class="rounded-circle bg-success bg-opacity-10 d-flex align-items-center justify-content-center"
                             style="width:64px;height:64px;">
                            <i class="bi bi-calendar-event-fill text-success fs-3"></i>
                        </div>
                    </div>
                </div>
            </a>
        </div>
    </div>

    {{-- Stats --}}
    <div class="row g-4">
        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex align-items-center justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Users</p>
                            <h3 class="fw-bold mb-0">{{ $usersCount ?? '—' }}</h3>
                        </div>
                        <div class="rounded-circle bg-primary bg-opacity-10 d-flex align-items-center justify-content-center"
                            style="width:48px;height:48px;">
                            <i class="bi bi-people-fill text-primary fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex align-items-center justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Events</p>
                            <h3 class="fw-bold mb-0">{{ $eventsCount ?? '—' }}</h3>
                        </div>
                        <div class="rounded-circle bg-success bg-opacity-10 d-flex align-items-center justify-content-center"
                            style="width:48px;height:48px;">
                            <i class="bi bi-calendar-event-fill text-success fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card border-0 shadow-sm">
                <div class="card-body">
                    <div class="d-flex align-items-center justify-content-between">
                        <div>
                            <p class="text-muted mb-1">Attendees</p>
                            <h3 class="fw-bold mb-0">{{ $attendeesCount ?? '—' }}</h3>
                        </div>
                        <div class="rounded-circle bg-warning bg-opacity-10 d-flex align-items-center justify-content-center"
                            style="width:48px;height:48px;">
                            <i class="bi bi-person-check-fill text-warning fs-4"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
