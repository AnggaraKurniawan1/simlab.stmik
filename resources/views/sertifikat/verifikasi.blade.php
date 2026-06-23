<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Verifikasi Sertifikat</title>
    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 32px 16px;
            background: #f8fafc;
            color: #0f172a;
            font-family: Arial, sans-serif;
        }

        .panel {
            width: 100%;
            max-width: 620px;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 8px;
            padding: 28px;
            box-shadow: 0 18px 45px rgba(15, 23, 42, .08);
        }

        .status {
            display: inline-block;
            margin-bottom: 18px;
            padding: 8px 14px;
            border-radius: 999px;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .04em;
        }

        .status-valid {
            background: #dcfce7;
            color: #166534;
        }

        .status-failed {
            background: #fee2e2;
            color: #991b1b;
        }

        .status-pending {
            background: #fef3c7;
            color: #92400e;
        }

        h1 {
            margin: 0 0 8px;
            font-size: 28px;
            line-height: 1.2;
        }

        .subtitle {
            margin: 0 0 24px;
            color: #64748b;
            line-height: 1.6;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }

        td {
            padding: 11px 0;
            border-bottom: 1px solid #e2e8f0;
            vertical-align: top;
        }

        td:first-child {
            width: 170px;
            color: #64748b;
            font-weight: 700;
        }

        td:last-child {
            color: #0f172a;
        }
    </style>
</head>
<body>
    @php
        $statusClass = match ($pendaftaran->status) {
            'lulus' => 'status-valid',
            'tidak_lulus' => 'status-failed',
            default => 'status-pending',
        };

        $statusLabel = match ($pendaftaran->status) {
            'lulus' => 'Sertifikat valid',
            'tidak_lulus' => 'Tidak lulus',
            default => 'Belum final',
        };
    @endphp

    <main class="panel">
        <div class="status {{ $statusClass }}">{{ $statusLabel }}</div>

        <h1>Verifikasi Sertifikat</h1>
        <p class="subtitle">
            Data ini berasal dari sistem layanan Laboratorium STMIK Samarinda.
        </p>

        <table>
            <tr>
                <td>Nomor Sertifikat</td>
                <td>CERT/LAB/{{ strtoupper(implode('', array_map(fn($word) => mb_substr($word, 0, 1), preg_split('/\s+/', trim($pendaftaran->jadwal->skema->nama_skema))))) }}/{{ str_pad($pendaftaran->id, 4, '0', STR_PAD_LEFT) }}/{{ $pendaftaran->updated_at->format('Y') }}</td>
            </tr>
            <tr>
                <td>Nama Peserta</td>
                <td>{{ $pendaftaran->user->name }}</td>
            </tr>
            <tr>
                <td>NIM</td>
                <td>{{ $pendaftaran->user->nim_nip ?? '-' }}</td>
            </tr>
            <tr>
                <td>Program Studi</td>
                <td>{{ $pendaftaran->user->jurusan ?? '-' }}</td>
            </tr>
            <tr>
                <td>Skema Sertifikasi</td>
                <td>{{ $pendaftaran->jadwal->skema->nama_skema }}</td>
            </tr>
            <tr>
                <td>Tanggal Ujian</td>
                <td>{{ $pendaftaran->jadwal->tanggal->isoFormat('D MMMM YYYY') }}</td>
            </tr>
            <tr>
                <td>Nilai</td>
                <td>{{ $pendaftaran->nilai ?? '-' }}</td>
            </tr>
            <tr>
                <td>Status</td>
                <td>{{ str_replace('_', ' ', ucfirst($pendaftaran->status)) }}</td>
            </tr>
        </table>
    </main>
</body>
</html>
