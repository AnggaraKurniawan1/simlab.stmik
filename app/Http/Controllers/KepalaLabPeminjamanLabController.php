<?php

namespace App\Http\Controllers;

use Inertia\Inertia;
use App\Models\PeminjamanLab;

class KepalaLabPeminjamanLabController extends Controller
{
    public function index(\Illuminate\Http\Request $request)
    {
        $peminjamans = PeminjamanLab::with('user')->where('status', 'diverifikasi')->latest()->paginate(15);
        return Inertia::render('KepalaLab/PeminjamanLab/Index', [
            'peminjamans' => $peminjamans
        ]);
    }

    public function show(\Illuminate\Http\Request $request, PeminjamanLab $peminjaman)
    {
        $peminjaman->load('user');
        return Inertia::render('KepalaLab/PeminjamanLab/Show', [
            'peminjaman' => $peminjaman
        ]);
    }

    public function setujui(\Illuminate\Http\Request $request, PeminjamanLab $peminjaman)
    {
        if ($peminjaman->status !== 'diverifikasi') {
            return back()->withErrors([
                'status' => 'Peminjaman lab harus diverifikasi admin terlebih dahulu.',
            ]);
        }

        $peminjaman->update(['status' => 'disetujui']);
        
        return back()->with('success', 'Peminjaman disetujui.');
    }

    public function tolak(\Illuminate\Http\Request $request, PeminjamanLab $peminjaman)
    {
        $validated = $request->validate([
            'catatan_penolakan' => 'required|string|max:500',
        ]);

        $peminjaman->update([
            'status' => 'ditolak',
            'catatan_penolakan' => $validated['catatan_penolakan'],
        ]);
        
        return back()->with('success', 'Peminjaman ditolak.');
    }
}
