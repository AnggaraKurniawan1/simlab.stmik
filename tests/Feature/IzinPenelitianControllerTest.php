<?php

namespace Tests\Unit\Controllers\Layanan;

use App\Models\IzinPenelitian;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

class IzinPenelitianControllerTest extends TestCase
{
    use RefreshDatabase;

    private function user(string $role, array $overrides = []): User
    {
        return User::factory()->create(array_merge([
            'role' => $role,
            'name' => ucfirst(str_replace('_', ' ', $role)) . ' SIMLAB',
            'nim_nip' => strtoupper($role) . '-001',
            'jurusan' => 'Teknik Informatika',
            'foto_profil' => 'foto_profil/default.jpg',
            'profile_completed' => true,
        ], $overrides));
    }

    public function test_it_can_list_izin_penelitian_for_mahasiswa(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        IzinPenelitian::factory()->create(['user_id' => $mahasiswa->id]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.izin-penelitian.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/IzinPenelitian/Index')
                ->has('izins')
            );
    }

    public function test_it_can_store_izin_penelitian(): void
    {
        $mahasiswa = $this->user('mahasiswa');

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.izin-penelitian.store'), [
                'judul_penelitian' => 'Analisis Keamanan Jaringan Kampus',
                'tujuan' => 'Melakukan penelitian tugas akhir',
                'data_dibutuhkan' => ['Router', 'Switch'],
            ])
            ->assertRedirect(route('mahasiswa.izin-penelitian.index'));

        $this->assertDatabaseHas('izin_penelitian', [
            'user_id' => $mahasiswa->id,
            'judul_penelitian' => 'Analisis Keamanan Jaringan Kampus',
            'status' => 'menunggu',
        ]);
    }

    public function test_it_can_verify_izin_penelitian_by_admin(): void
    {
        Notification::fake();

        $admin = $this->user('admin');
        $izin = IzinPenelitian::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.izin-penelitian.verifikasi', $izin))
            ->assertRedirect();

        $this->assertSame('diverifikasi', $izin->refresh()->status);
    }

    public function test_it_can_approve_izin_penelitian_by_kepala_lab(): void
    {
        Notification::fake();

        $kepalaLab = $this->user('kepala_lab');
        $izin = IzinPenelitian::factory()->create(['status' => 'diverifikasi']);

        $this->actingAs($kepalaLab)
            ->post(route('kepala_lab.izin-penelitian.setujui', $izin))
            ->assertRedirect();

        $izin->refresh();

        $this->assertSame('disetujui', $izin->status);
        $this->assertNotNull($izin->tanggal_disetujui);
    }

    public function test_it_can_reject_izin_penelitian_by_admin(): void
    {
        Notification::fake();

        $admin = $this->user('admin');
        $izin = IzinPenelitian::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.izin-penelitian.tolak', $izin), [
                'catatan_verifikasi' => 'Dokumen penelitian belum lengkap.',
            ])
            ->assertRedirect();

        $izin->refresh();

        $this->assertSame('ditolak', $izin->status);
        $this->assertSame('Dokumen penelitian belum lengkap.', $izin->catatan_verifikasi);
    }
}
