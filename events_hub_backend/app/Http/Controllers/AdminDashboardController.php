<?php

namespace App\Http\Controllers;

use App\Models\Event;
use App\Models\User;
use Illuminate\Support\Facades\DB;

class AdminDashboardController extends Controller
{
    public function index()
    {
        $usersCount = User::count('id');
        $eventsCount = Event::count('id');
        $attendeesCount = DB::table('event_user')->count('user_id');

        return view('admin.dashboard', compact(
            'usersCount',
            'eventsCount',
            'attendeesCount'
        ));
    }
}
