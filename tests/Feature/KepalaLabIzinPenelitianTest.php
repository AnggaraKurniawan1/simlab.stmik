<?php

namespace Tests\Feature;

use App\Models\IzinPenelitian;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class KepalaLabIzinPenelitianTest extends TestCase
{
    use RefreshDatabase;

    private function createKepalaLab(): User
    {
        return User::factory()->create(['role' => 'kepala_lab', 'profile_completed' => true]);
    }

    private function createMahasiswa(): User
    {
        return User::factory()->create([
            'role'              => 'mahasiswa',
            'nim_nip'           => 'NIM-TEST',
            'profile_completed' => true,
        ]);
    }

    private function createIzin(User $user, string $status = 'diverifikasi'): IzinPenelitian
    {
        return IzinPenelitian::create([
            'user_id'          => $user->id,
            'judul_penelitian' => 'Judul Test',
            'tujuan'           => 'Tujuan Test',
            'status'           => $status,
            'data_dibutuhkan'  => [],
        ]);
    }

    // =========================================================
    //  INDEX
    // =========================================================

    public function test_kepala_lab_can_view_izin_penelitian_list(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $this->actingAs($kepalaLab);

        $response = $this->get(route('kepala_lab.izin-penelitian.index'));

        $response->assertOk();
    }

    public function test_kepala_lab_can_filter_izin_by_status(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $mhs = $this->createMahasiswa();
        $this->createIzin($mhs, 'diverifikasi');
        $this->createIzin($mhs, 'disetujui');

        $this->actingAs($kepalaLab);

        $response = $this->get(route('kepala_lab.izin-penelitian.index', ['status' => 'diverifikasi']));

        $response->assertOk();
    }

    public function test_guest_cannot_access_kepala_lab_izin_penelitian(): void
    {
        $response = $this->get(route('kepala_lab.izin-penelitian.index'));
        $response->assertRedirect(route('login'));
    }

    // =========================================================
    //  SHOW
    // =========================================================

    public function test_kepala_lab_can_view_detail_izin_penelitian(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $mhs = $this->createMahasiswa();
        $izin  = $this->createIzin($mhs);

        $this->actingAs($kepalaLab);
        $response = $this->get(route('kepala_lab.izin-penelitian.show', $izin));

        $response->assertOk();
    }

    // =========================================================
    //  SETUJUI
    // =========================================================

    public function test_kepala_lab_can_setujui_izin_penelitian(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $mhs = $this->createMahasiswa();
        $izin  = $this->createIzin($mhs, 'diverifikasi');

        $this->actingAs($kepalaLab);
        $response = $this->post(route('kepala_lab.izin-penelitian.setujui', $izin));

        $response->assertRedirect();
        $this->assertDatabaseHas('izin_penelitian', [
            'id'     => $izin->id,
            'status' => 'disetujui',
        ]);
        
        $izin->refresh();
        $this->assertNotNull($izin->tanggal_disetujui);
    }

    // =========================================================
    //  TOLAK
    // =========================================================

    public function test_kepala_lab_can_tolak_izin_penelitian_with_catatan(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $mhs = $this->createMahasiswa();
        $izin  = $this->createIzin($mhs, 'diverifikasi');

        $this->actingAs($kepalaLab);
        $response = $this->post(route('kepala_lab.izin-penelitian.tolak', $izin), [
            'catatan_verifikasi' => 'Topik tidak sesuai.',
        ]);

        $response->assertRedirect();
        $this->assertDatabaseHas('izin_penelitian', [
            'id'                 => $izin->id,
            'status'             => 'ditolak',
            'catatan_verifikasi' => 'Topik tidak sesuai.',
        ]);
    }

    public function test_tolak_gagal_jika_catatan_kosong(): void
    {
        $kepalaLab = $this->createKepalaLab();
        $mhs = $this->createMahasiswa();
        $izin  = $this->createIzin($mhs, 'diverifikasi');

        $this->actingAs($kepalaLab);
        $response = $this->post(route('kepala_lab.izin-penelitian.tolak', $izin), [
            'catatan_verifikasi' => '',
        ]);

        $response->assertSessionHasErrors(['catatan_verifikasi']);
        $this->assertDatabaseHas('izin_penelitian', [
            'id'     => $izin->id,
            'status' => 'diverifikasi',
        ]);
    }
}
