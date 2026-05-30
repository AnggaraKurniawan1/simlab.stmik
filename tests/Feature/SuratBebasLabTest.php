<?php

namespace Tests\Feature;

use App\Models\PeminjamanLab;
use App\Models\SuratBebasLab;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

class SuratBebasLabTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        Notification::fake();
    }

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

    public function test_mahasiswa_bisa_lihat_halaman_surat_bebas_lab(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        SuratBebasLab::factory()->create(['user_id' => $mahasiswa->id]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/SuratBebasLab/Index')
                ->has('surats')
            );
    }

    public function test_mahasiswa_profil_belum_lengkap_diredirect(): void
    {
        $mahasiswa = $this->user('mahasiswa', [
            'profile_completed' => false,
            'nim_nip' => null,
            'jurusan' => null,
            'foto_profil' => null,
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.index'))
            ->assertRedirect(route('profile.edit'));
    }

    public function test_tamu_diredirect_ke_login(): void
    {
        $this->get(route('mahasiswa.surat-bebas-lab.index'))
            ->assertRedirect(route('login'));
    }

    public function test_mahasiswa_berhasil_ajukan_surat_bebas_lab(): void
    {
        $mahasiswa = $this->user('mahasiswa');

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.surat-bebas-lab.store'))
            ->assertRedirect(route('mahasiswa.surat-bebas-lab.index'));

        $this->assertDatabaseHas('surat_bebas_lab', [
            'user_id' => $mahasiswa->id,
            'status' => 'menunggu',
        ]);
    }

    public function test_mahasiswa_gagal_ajukan_jika_masih_punya_tanggungan_peminjaman(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        PeminjamanLab::factory()->create([
            'user_id' => $mahasiswa->id,
            'status' => 'disetujui',
        ]);

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.surat-bebas-lab.store'))
            ->assertRedirect(route('mahasiswa.surat-bebas-lab.index'))
            ->assertSessionHasErrors(['error']);

        $this->assertDatabaseMissing('surat_bebas_lab', [
            'user_id' => $mahasiswa->id,
        ]);
    }

    public function test_mahasiswa_bisa_lihat_detail_surat_sendiri(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $surat = SuratBebasLab::factory()->create(['user_id' => $mahasiswa->id]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.show', $surat))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/SuratBebasLab/Show')
                ->has('surat')
            );
    }

    public function test_mahasiswa_tidak_bisa_lihat_surat_orang_lain(): void
    {
        $mahasiswa = $this->user('mahasiswa', ['email' => 'm1@stmik.ac.id']);
        $pemilik = $this->user('mahasiswa', ['email' => 'm2@stmik.ac.id', 'nim_nip' => 'M-002']);
        $surat = SuratBebasLab::factory()->create(['user_id' => $pemilik->id]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.show', $surat))
            ->assertForbidden();
    }

    public function test_cetak_diizinkan_jika_status_disetujui(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $this->user('kepala_lab');
        $surat = SuratBebasLab::factory()->create([
            'user_id' => $mahasiswa->id,
            'status' => 'disetujui',
            'tanggal_disetujui' => today(),
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.cetak', $surat))
            ->assertOk();
    }

    public function test_cetak_diblokir_jika_status_menunggu(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $surat = SuratBebasLab::factory()->create([
            'user_id' => $mahasiswa->id,
            'status' => 'menunggu',
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.cetak', $surat))
            ->assertForbidden();
    }

    public function test_mahasiswa_tidak_bisa_cetak_surat_orang_lain(): void
    {
        $mahasiswa = $this->user('mahasiswa', ['email' => 'm1@stmik.ac.id']);
        $pemilik = $this->user('mahasiswa', ['email' => 'm2@stmik.ac.id', 'nim_nip' => 'M-002']);
        $surat = SuratBebasLab::factory()->create([
            'user_id' => $pemilik->id,
            'status' => 'disetujui',
            'tanggal_disetujui' => today(),
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.surat-bebas-lab.cetak', $surat))
            ->assertForbidden();
    }

    public function test_admin_bisa_lihat_daftar_surat_bebas_lab(): void
    {
        $admin = $this->user('admin');
        SuratBebasLab::factory()->create();

        $this->actingAs($admin)
            ->get(route('admin.surat-bebas-lab.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Admin/SuratBebas/Index')
                ->has('surats')
            );
    }

    public function test_non_admin_diblokir_dari_halaman_admin(): void
    {
        $mahasiswa = $this->user('mahasiswa');

        $this->actingAs($mahasiswa)
            ->get(route('admin.surat-bebas-lab.index'))
            ->assertForbidden();
    }

    public function test_admin_bisa_lihat_detail_surat_bebas_lab(): void
    {
        $admin = $this->user('admin');
        $surat = SuratBebasLab::factory()->create();

        $this->actingAs($admin)
            ->get(route('admin.surat-bebas-lab.show', $surat))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Admin/SuratBebas/Show')
                ->has('surat')
            );
    }

    public function test_admin_berhasil_verifikasi_surat_bebas_lab(): void
    {
        $admin = $this->user('admin');
        $surat = SuratBebasLab::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.surat-bebas-lab.verifikasi', $surat))
            ->assertRedirect();

        $this->assertDatabaseHas('surat_bebas_lab', [
            'id' => $surat->id,
            'status' => 'diverifikasi',
        ]);
    }

    public function test_admin_berhasil_tandai_masih_tanggungan(): void
    {
        $admin = $this->user('admin');
        $surat = SuratBebasLab::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.surat-bebas-lab.tanggungan', $surat), [
                'catatan' => 'Masih ada alat lab yang belum dikembalikan.',
            ])
            ->assertRedirect();

        $this->assertDatabaseHas('surat_bebas_lab', [
            'id' => $surat->id,
            'status' => 'masih_tanggungan',
            'catatan' => 'Masih ada alat lab yang belum dikembalikan.',
        ]);
    }

    public function test_kepala_lab_bisa_lihat_daftar_surat_bebas_lab_terverifikasi(): void
    {
        $kepala = $this->user('kepala_lab');
        SuratBebasLab::factory()->create(['status' => 'diverifikasi']);

        $this->actingAs($kepala)
            ->get(route('kepala_lab.surat-bebas-lab.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('KepalaLab/SuratBebasLab/Index')
                ->has('surats')
            );
    }

    public function test_admin_diblokir_dari_route_kepala_lab_surat_bebas_lab(): void
    {
        $admin = $this->user('admin');

        $this->actingAs($admin)
            ->get(route('kepala_lab.surat-bebas-lab.index'))
            ->assertForbidden();
    }

    public function test_kepala_lab_berhasil_setujui_surat_bebas_lab(): void
    {
        $kepala = $this->user('kepala_lab');
        $surat = SuratBebasLab::factory()->create(['status' => 'diverifikasi']);

        $this->actingAs($kepala)
            ->post(route('kepala_lab.surat-bebas-lab.setujui', $surat))
            ->assertRedirect();

        $this->assertDatabaseHas('surat_bebas_lab', [
            'id' => $surat->id,
            'status' => 'disetujui',
        ]);
        $this->assertNotNull($surat->refresh()->tanggal_disetujui);
    }

    public function test_kepala_lab_tidak_bisa_setujui_surat_masih_menunggu(): void
    {
        $kepala = $this->user('kepala_lab');
        $surat = SuratBebasLab::factory()->create(['status' => 'menunggu']);

        $this->actingAs($kepala)
            ->post(route('kepala_lab.surat-bebas-lab.setujui', $surat))
            ->assertRedirect();

        $this->assertDatabaseHas('surat_bebas_lab', [
            'id' => $surat->id,
            'status' => 'menunggu',
        ]);
    }

    public function test_kepala_lab_bisa_cetak_surat_bebas_lab(): void
    {
        $kepala = $this->user('kepala_lab');
        $surat = SuratBebasLab::factory()->create([
            'status' => 'disetujui',
            'tanggal_disetujui' => today(),
        ]);

        $this->actingAs($kepala)
            ->get(route('kepala_lab.surat-bebas-lab.cetak', $surat))
            ->assertOk();
    }
}
