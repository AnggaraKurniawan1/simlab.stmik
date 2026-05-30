<?php

namespace Tests\Unit\Controllers\Layanan;

use App\Models\JadwalSertifikasi;
use App\Models\PendaftaranSertifikasi;
use App\Models\SkemaSertifikasi;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Notification;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class SertifikasiControllerTest extends TestCase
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

    private function jadwal(): JadwalSertifikasi
    {
        Notification::fake();

        $skema = SkemaSertifikasi::factory()->create([
            'nama_skema' => 'Junior Web Developer',
        ]);

        return JadwalSertifikasi::factory()->create([
            'skema_id' => $skema->id,
            'tanggal' => now()->addMonth()->format('Y-m-d'),
            'kuota' => 20,
        ]);
    }

    public function test_it_can_list_jadwal_sertifikasi_for_mahasiswa(): void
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

    public function test_it_can_register_sertifikasi_with_document(): void
    {
        Storage::fake('public');

        $mahasiswa = $this->user('mahasiswa');
        $jadwal = $this->jadwal();

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.sertifikasi.daftar.store', $jadwal), [
                'dokumen_berkas' => UploadedFile::fake()->create('berkas-sertifikasi.pdf', 300, 'application/pdf'),
            ])
            ->assertRedirect(route('mahasiswa.sertifikasi.riwayat'));

        $pendaftaran = PendaftaranSertifikasi::where('user_id', $mahasiswa->id)->firstOrFail();

        $this->assertSame('menunggu', $pendaftaran->status);
        $this->assertNotNull($pendaftaran->dokumen_berkas);
        Storage::disk('public')->assertExists($pendaftaran->dokumen_berkas);
    }

    public function test_it_can_verify_sertifikasi_by_admin(): void
    {
        Notification::fake();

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

    public function test_it_can_mark_sertifikasi_as_lulus(): void
    {
        Notification::fake();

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

    public function test_it_can_print_sertifikasi_result_when_lulus(): void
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
}
