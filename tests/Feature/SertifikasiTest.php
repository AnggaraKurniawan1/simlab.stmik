<?php

namespace Tests\Feature;

use App\Models\JadwalSertifikasi;
use App\Models\PendaftaranSertifikasi;
use App\Models\SkemaSertifikasi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class SertifikasiTest extends TestCase
{
    use RefreshDatabase;

    protected function setUp(): void
    {
        parent::setUp();

        Notification::fake();
        Storage::fake('public');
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

    private function jadwal(array $overrides = []): JadwalSertifikasi
    {
        $skema = SkemaSertifikasi::factory()->create([
            'nama_skema' => 'Junior Web Developer',
            'deskripsi' => 'Sertifikasi kompetensi web developer.',
        ]);

        return JadwalSertifikasi::factory()->create(array_merge([
            'skema_id' => $skema->id,
            'tanggal' => now()->addMonth()->format('Y-m-d'),
            'kuota' => 20,
        ], $overrides));
    }

    public function test_mahasiswa_bisa_lihat_jadwal_sertifikasi(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $this->jadwal();

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/Sertifikasi/Index')
                ->has('jadwals')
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
            ->get(route('mahasiswa.sertifikasi.index'))
            ->assertRedirect(route('profile.edit'));
    }

    public function test_mahasiswa_bisa_lihat_form_daftar_sertifikasi(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $jadwal = $this->jadwal();

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.daftar', $jadwal))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/Sertifikasi/Daftar')
                ->has('jadwal')
            );
    }

    public function test_mahasiswa_berhasil_daftar_sertifikasi(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $jadwal = $this->jadwal();

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.sertifikasi.daftar.store', $jadwal), [
                'dokumen_berkas' => UploadedFile::fake()->create('berkas.pdf', 300, 'application/pdf'),
            ])
            ->assertRedirect(route('mahasiswa.sertifikasi.riwayat'));

        $pendaftaran = PendaftaranSertifikasi::where('user_id', $mahasiswa->id)->firstOrFail();

        $this->assertSame('menunggu', $pendaftaran->status);
        $this->assertSame($jadwal->id, $pendaftaran->jadwal_id);
        Storage::disk('public')->assertExists($pendaftaran->dokumen_berkas);
    }

    public function test_daftar_sertifikasi_gagal_tanpa_dokumen(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $jadwal = $this->jadwal();

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.sertifikasi.daftar.store', $jadwal), [])
            ->assertSessionHasErrors(['dokumen_berkas']);
    }

    public function test_daftar_sertifikasi_gagal_jika_dokumen_bukan_pdf_atau_gambar(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $jadwal = $this->jadwal();

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.sertifikasi.daftar.store', $jadwal), [
                'dokumen_berkas' => UploadedFile::fake()->create('script.exe', 100, 'application/octet-stream'),
            ])
            ->assertSessionHasErrors(['dokumen_berkas']);
    }

    public function test_mahasiswa_bisa_lihat_riwayat_sertifikasi(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        PendaftaranSertifikasi::factory()->create([
            'user_id' => $mahasiswa->id,
            'jadwal_id' => $this->jadwal()->id,
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.riwayat'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/Sertifikasi/Riwayat')
                ->has('pendaftarans')
            );
    }

    public function test_cetak_diizinkan_jika_status_lulus(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $this->user('kepala_lab');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'user_id' => $mahasiswa->id,
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'lulus',
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.cetak', $pendaftaran))
            ->assertOk();
    }

    public function test_cetak_diizinkan_jika_status_tidak_lulus(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $this->user('kepala_lab');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'user_id' => $mahasiswa->id,
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'tidak_lulus',
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.cetak', $pendaftaran))
            ->assertOk();
    }

    public function test_cetak_diblokir_jika_status_menunggu(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'user_id' => $mahasiswa->id,
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'menunggu',
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.cetak', $pendaftaran))
            ->assertForbidden();
    }

    public function test_mahasiswa_tidak_bisa_cetak_sertifikasi_orang_lain(): void
    {
        $mahasiswa = $this->user('mahasiswa', ['email' => 'm1@stmik.ac.id']);
        $pemilik = $this->user('mahasiswa', ['email' => 'm2@stmik.ac.id', 'nim_nip' => 'M-002']);
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'user_id' => $pemilik->id,
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'lulus',
        ]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.sertifikasi.cetak', $pendaftaran))
            ->assertForbidden();
    }

    public function test_admin_bisa_lihat_daftar_sertifikasi(): void
    {
        $admin = $this->user('admin');
        PendaftaranSertifikasi::factory()->create(['jadwal_id' => $this->jadwal()->id]);

        $this->actingAs($admin)
            ->get(route('admin.sertifikasi.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Admin/Sertifikasi/Index')
                ->has('pendaftarans')
                ->has('stats')
            );
    }

    public function test_non_admin_diblokir_dari_halaman_admin(): void
    {
        $mahasiswa = $this->user('mahasiswa');

        $this->actingAs($mahasiswa)
            ->get(route('admin.sertifikasi.index'))
            ->assertForbidden();
    }

    public function test_admin_berhasil_verifikasi_pendaftaran(): void
    {
        $admin = $this->user('admin');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'menunggu',
        ]);

        $this->actingAs($admin)
            ->post(route('admin.sertifikasi.verifikasi', $pendaftaran))
            ->assertRedirect();

        $pendaftaran->refresh();

        $this->assertSame('diverifikasi', $pendaftaran->status);
        $this->assertNotNull($pendaftaran->token_ujian);
    }

    public function test_admin_berhasil_menyatakan_lulus(): void
    {
        $admin = $this->user('admin');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'diverifikasi',
        ]);

        $this->actingAs($admin)
            ->post(route('admin.sertifikasi.lulus', $pendaftaran))
            ->assertRedirect();

        $this->assertSame('lulus', $pendaftaran->refresh()->status);
    }

    public function test_admin_berhasil_menyatakan_tidak_lulus(): void
    {
        $admin = $this->user('admin');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'diverifikasi',
        ]);

        $this->actingAs($admin)
            ->post(route('admin.sertifikasi.tidak-lulus', $pendaftaran))
            ->assertRedirect();

        $this->assertSame('tidak_lulus', $pendaftaran->refresh()->status);
    }

    public function test_kepala_lab_bisa_lihat_daftar_sertifikasi_terverifikasi(): void
    {
        $kepala = $this->user('kepala_lab');
        PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'diverifikasi',
        ]);

        $this->actingAs($kepala)
            ->get(route('kepala_lab.sertifikasi.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('KepalaLab/Sertifikasi/Index')
                ->has('pendaftarans')
            );
    }

    public function test_admin_diblokir_dari_route_kepala_lab_sertifikasi(): void
    {
        $admin = $this->user('admin');

        $this->actingAs($admin)
            ->get(route('kepala_lab.sertifikasi.index'))
            ->assertForbidden();
    }

    public function test_kepala_lab_berhasil_memberi_nilai_lulus(): void
    {
        $kepala = $this->user('kepala_lab');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'diverifikasi',
        ]);

        $this->actingAs($kepala)
            ->post(route('kepala_lab.sertifikasi.nilai', $pendaftaran), [
                'status' => 'lulus',
                'nilai' => 90,
                'hasil_validasi' => 'Kompeten',
            ])
            ->assertRedirect(route('kepala_lab.sertifikasi.index'));

        $this->assertDatabaseHas('pendaftaran_sertifikasi', [
            'id' => $pendaftaran->id,
            'status' => 'lulus',
            'nilai' => 90,
            'hasil_validasi' => 'Kompeten',
        ]);
    }

    public function test_kepala_lab_nilai_gagal_tanpa_nilai(): void
    {
        $kepala = $this->user('kepala_lab');
        $pendaftaran = PendaftaranSertifikasi::factory()->create([
            'jadwal_id' => $this->jadwal()->id,
            'status' => 'diverifikasi',
        ]);

        $this->actingAs($kepala)
            ->post(route('kepala_lab.sertifikasi.nilai', $pendaftaran), [
                'status' => 'lulus',
            ])
            ->assertSessionHasErrors(['nilai']);
    }
}
