<?php

namespace Tests\Feature;

use App\Models\IzinPenelitian;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class AdminIzinPenelitianTest extends TestCase
{
    use RefreshDatabase;

    private function createAdmin(): User
    {
        return User::factory()->create(['role' => 'admin']);
    }

    private function createDosen(): User
    {
        return User::factory()->create([
            'role'              => 'dosen',
            'nim_nip'           => 'NIP-TEST',
            'profile_completed' => true,
        ]);
    }

    private function createIzin(User $dosen, string $status = 'menunggu'): IzinPenelitian
    {
        return IzinPenelitian::create([
            'user_id'          => $dosen->id,
            'judul_penelitian' => 'Judul Test',
            'tujuan'           => 'Tujuan Test',
            'status'           => $status,
            'data_dibutuhkan'  => [],
        ]);
    }

    // =========================================================
    //  INDEX
    // =========================================================

    public function test_admin_can_view_izin_penelitian_list(): void
    {
        $admin = $this->createAdmin();
        $this->actingAs($admin);

        $response = $this->get(route('admin.izin-penelitian.index'));

        $response->assertOk();
        $response->assertInertia(fn ($page) =>
            $page->component('Admin/IzinPenelitian/Index')
                 ->has('izins')
                 ->has('counts')
        );
    }

    public function test_admin_can_filter_izin_by_status(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $this->createIzin($dosen, 'menunggu');
        $this->createIzin($dosen, 'disetujui');

        $this->actingAs($admin);

        $response = $this->get(route('admin.izin-penelitian.index', ['status' => 'menunggu']));

        $response->assertOk();
        $response->assertInertia(fn ($page) =>
            $page->component('Admin/IzinPenelitian/Index')
                 ->where('filters.status', 'menunggu')
        );
    }

    public function test_guest_cannot_access_admin_izin_penelitian(): void
    {
        $response = $this->get(route('admin.izin-penelitian.index'));
        $response->assertRedirect(route('login'));
    }

    // =========================================================
    //  SHOW
    // =========================================================

    public function test_admin_can_view_detail_izin_penelitian(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $izin  = $this->createIzin($dosen);

        $this->actingAs($admin);
        $response = $this->get(route('admin.izin-penelitian.show', $izin));

        $response->assertOk();
    }

    // =========================================================
    //  VERIFIKASI
    // =========================================================

    public function test_admin_can_verifikasi_izin_penelitian(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $izin  = $this->createIzin($dosen, 'menunggu');

        $this->actingAs($admin);
        $response = $this->post(route('admin.izin-penelitian.verifikasi', $izin));

        $response->assertRedirect();
        $this->assertDatabaseHas('izin_penelitian', [
            'id'     => $izin->id,
            'status' => 'diverifikasi',
        ]);
    }

    // =========================================================
    //  TOLAK
    // =========================================================

    public function test_admin_can_tolak_izin_penelitian_with_catatan(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $izin  = $this->createIzin($dosen, 'menunggu');

        $this->actingAs($admin);
        $response = $this->post(route('admin.izin-penelitian.tolak', $izin), [
            'catatan_verifikasi' => 'Dokumen tidak lengkap.',
        ]);

        $response->assertRedirect();
        $this->assertDatabaseHas('izin_penelitian', [
            'id'                 => $izin->id,
            'status'             => 'ditolak',
            'catatan_verifikasi' => 'Dokumen tidak lengkap.',
        ]);
    }

    public function test_tolak_gagal_jika_catatan_kosong(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $izin  = $this->createIzin($dosen, 'menunggu');

        $this->actingAs($admin);
        $response = $this->post(route('admin.izin-penelitian.tolak', $izin), [
            'catatan_verifikasi' => '',
        ]);

        $response->assertSessionHasErrors(['catatan_verifikasi']);
        $this->assertDatabaseHas('izin_penelitian', [
            'id'     => $izin->id,
            'status' => 'menunggu', // status tidak berubah
        ]);
    }

    public function test_tolak_gagal_jika_catatan_melebihi_500_karakter(): void
    {
        $admin = $this->createAdmin();
        $dosen = $this->createDosen();
        $izin  = $this->createIzin($dosen, 'menunggu');

        $this->actingAs($admin);
        $response = $this->post(route('admin.izin-penelitian.tolak', $izin), [
            'catatan_verifikasi' => str_repeat('X', 501),
        ]);

        $response->assertSessionHasErrors(['catatan_verifikasi']);
    }
}
