<?php

namespace Tests\Feature;

use App\Models\IzinPenelitian;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Tests\TestCase;

class DosenIzinPenelitianTest extends TestCase
{
    use RefreshDatabase;

    // =========================================================
    //  Helper: buat user dosen yang sudah lengkap profilnya
    // =========================================================
    private function createDosen(array $overrides = []): User
    {
        return User::factory()->create(array_merge([
            'role'              => 'dosen',
            'nim_nip'           => 'NIP-001',
            'jurusan'           => 'Teknik Informatika',
            'profile_completed' => true,
        ], $overrides));
    }

    // =========================================================
    //  INDEX  – GET /dosen/izin-penelitian
    // =========================================================

    public function test_dosen_can_view_index_page(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $response = $this->get(route('dosen.izin-penelitian.index'));

        $response->assertOk();
        $response->assertInertia(fn ($page) =>
            $page->component('Dosen/IzinPenelitian/Index')
                 ->has('izins')
        );
    }

    public function test_guest_cannot_access_dosen_index(): void
    {
        $response = $this->get(route('dosen.izin-penelitian.index'));
        $response->assertRedirect(route('login'));
    }

    public function test_non_dosen_cannot_access_dosen_index(): void
    {
        $mahasiswa = User::factory()->create(['role' => 'mahasiswa']);
        $this->actingAs($mahasiswa);

        $response = $this->get(route('dosen.izin-penelitian.index'));

        // Middleware role harus menolak (403)
        $response->assertStatus(403);
    }

    // =========================================================
    //  CREATE  – GET /dosen/izin-penelitian/create
    // =========================================================

    public function test_dosen_can_view_create_page(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $response = $this->get(route('dosen.izin-penelitian.create'));

        $response->assertOk();
    }

    // =========================================================
    //  STORE  – POST /dosen/izin-penelitian
    // =========================================================

    public function test_dosen_can_submit_izin_penelitian_without_file(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $response = $this->post(route('dosen.izin-penelitian.store'), [
            'judul_penelitian' => 'Pengaruh AI terhadap Pendidikan',
            'tujuan'           => 'Meneliti dampak AI di kampus',
            'data_dibutuhkan'  => ['Data mahasiswa', 'Jadwal kuliah'],
        ]);

        $response->assertRedirect(route('dosen.izin-penelitian.index'));
        $this->assertDatabaseHas('izin_penelitian', [
            'user_id'          => $dosen->id,
            'judul_penelitian' => 'Pengaruh AI terhadap Pendidikan',
            'status'           => 'menunggu',
        ]);
    }

    public function test_dosen_can_submit_izin_penelitian_with_pdf_file(): void
    {
        Storage::fake('public');

        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $file = UploadedFile::fake()->create('proposal.pdf', 500, 'application/pdf');

        $response = $this->post(route('dosen.izin-penelitian.store'), [
            'judul_penelitian' => 'Penelitian dengan Berkas',
            'tujuan'           => 'Tujuan penelitian lengkap dengan dokumen',
            'dokumen_berkas'   => $file,
        ]);

        $response->assertRedirect(route('dosen.izin-penelitian.index'));

        $izin = IzinPenelitian::where('user_id', $dosen->id)->first();
        $this->assertNotNull($izin->dokumen_berkas);
        Storage::disk('public')->assertExists($izin->dokumen_berkas);
    }

    public function test_store_fails_validation_without_required_fields(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $response = $this->post(route('dosen.izin-penelitian.store'), []);

        $response->assertSessionHasErrors(['judul_penelitian', 'tujuan']);
    }

    public function test_store_fails_if_file_is_not_pdf_or_image(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $file = UploadedFile::fake()->create('script.exe', 100, 'application/octet-stream');

        $response = $this->post(route('dosen.izin-penelitian.store'), [
            'judul_penelitian' => 'Test Upload',
            'tujuan'           => 'Cek validasi tipe file',
            'dokumen_berkas'   => $file,
        ]);

        $response->assertSessionHasErrors(['dokumen_berkas']);
    }

    public function test_store_fails_if_judul_exceeds_255_characters(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $response = $this->post(route('dosen.izin-penelitian.store'), [
            'judul_penelitian' => str_repeat('A', 256),
            'tujuan'           => 'Tujuan valid',
        ]);

        $response->assertSessionHasErrors(['judul_penelitian']);
    }

    // =========================================================
    //  SHOW  – GET /dosen/izin-penelitian/{id}
    // =========================================================

    public function test_dosen_can_view_own_izin_penelitian(): void
    {
        $dosen = $this->createDosen();
        $this->actingAs($dosen);

        $izin = IzinPenelitian::create([
            'user_id'          => $dosen->id,
            'judul_penelitian' => 'Penelitian Saya',
            'tujuan'           => 'Tujuan saya',
            'status'           => 'menunggu',
            'data_dibutuhkan'  => [],
        ]);

        $response = $this->get(route('dosen.izin-penelitian.show', $izin));

        $response->assertOk();
    }

    public function test_dosen_cannot_view_other_dosen_izin_penelitian(): void
    {
        $dosen1 = $this->createDosen(['email' => 'dosen1@test.com']);
        $dosen2 = $this->createDosen(['email' => 'dosen2@test.com', 'nim_nip' => 'NIP-002']);

        $izin = IzinPenelitian::create([
            'user_id'          => $dosen2->id,
            'judul_penelitian' => 'Penelitian Dosen Lain',
            'tujuan'           => 'Rahasia',
            'status'           => 'menunggu',
            'data_dibutuhkan'  => [],
        ]);

        $this->actingAs($dosen1);
        $response = $this->get(route('dosen.izin-penelitian.show', $izin));

        $response->assertForbidden();
    }

    // =========================================================
    //  CETAK  – GET /dosen/izin-penelitian/{id}/cetak
    // =========================================================

    public function test_dosen_can_cetak_if_status_disetujui(): void
    {
        // Buat kepala lab agar query di controller tidak null
        User::factory()->create(['role' => 'kepala_lab']);

        $dosen = $this->createDosen();
        $izin  = IzinPenelitian::create([
            'user_id'          => $dosen->id,
            'judul_penelitian' => 'Penelitian Disetujui',
            'tujuan'           => 'Tujuan lengkap',
            'status'           => 'disetujui',
            'data_dibutuhkan'  => [],
        ]);

        $this->actingAs($dosen);
        $response = $this->get(route('dosen.izin-penelitian.cetak', $izin));

        $response->assertOk();
        $response->assertViewIs('dosen.izin-penelitian.cetak');
    }

    public function test_dosen_cannot_cetak_if_status_menunggu(): void
    {
        $dosen = $this->createDosen();

        $izin = IzinPenelitian::create([
            'user_id'          => $dosen->id,
            'judul_penelitian' => 'Belum Disetujui',
            'tujuan'           => 'Belum boleh cetak',
            'status'           => 'menunggu',
            'data_dibutuhkan'  => [],
        ]);

        $this->actingAs($dosen);
        $response = $this->get(route('dosen.izin-penelitian.cetak', $izin));

        $response->assertForbidden();
    }

    public function test_dosen_cannot_cetak_other_dosen_izin(): void
    {
        $dosen1 = $this->createDosen(['email' => 'd1@test.com']);
        $dosen2 = $this->createDosen(['email' => 'd2@test.com', 'nim_nip' => 'NIP-999']);

        $izin = IzinPenelitian::create([
            'user_id'          => $dosen2->id,
            'judul_penelitian' => 'Milik Dosen Lain',
            'tujuan'           => '-',
            'status'           => 'disetujui',
            'data_dibutuhkan'  => [],
        ]);

        $this->actingAs($dosen1);
        $response = $this->get(route('dosen.izin-penelitian.cetak', $izin));

        $response->assertForbidden();
    }

    // =========================================================
    //  ROUTE INTEGRITY
    // =========================================================

    public function test_required_dosen_izin_penelitian_routes_exist(): void
    {
        $this->assertTrue(\Illuminate\Support\Facades\Route::has('dosen.izin-penelitian.index'));
        $this->assertTrue(\Illuminate\Support\Facades\Route::has('dosen.izin-penelitian.create'));
        $this->assertTrue(\Illuminate\Support\Facades\Route::has('dosen.izin-penelitian.store'));
        $this->assertTrue(\Illuminate\Support\Facades\Route::has('dosen.izin-penelitian.show'));
        $this->assertTrue(\Illuminate\Support\Facades\Route::has('dosen.izin-penelitian.cetak'));
    }
}
