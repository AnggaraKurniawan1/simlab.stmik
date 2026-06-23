<?php

namespace App\Http\Controllers;

use App\Models\PendaftaranSertifikasi;

class SertifikatController extends Controller
{
    public function verifikasi($id)
    {
        $pendaftaran = PendaftaranSertifikasi::with(['user', 'jadwal.skema'])->findOrFail($id);

        return view('sertifikat.verifikasi', [
            'pendaftaran' => $pendaftaran,
        ]);
    }
}
