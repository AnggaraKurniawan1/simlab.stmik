<?php

namespace Tests\Unit\Controllers\Layanan;

use App\Models\SuratBebasLab;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

class SuratBebasLabControllerTest extends TestCase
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

    public function test_it_can_list_surat_bebas_lab_for_mahasiswa(): void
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

    public function test_it_can_submit_surat_bebas_lab(): void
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

    public function test_it_can_verify_surat_bebas_lab_by_admin(): void
    {
        Notification::fake();

        $admin = $this->user('admin');
        $surat = SuratBebasLab::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.surat-bebas-lab.verifikasi', $surat))
            ->assertRedirect();

        $this->assertSame('diverifikasi', $surat->refresh()->status);
    }

    public function test_it_can_approve_surat_bebas_lab_by_kepala_lab(): void
    {
        Notification::fake();

        $kepalaLab = $this->user('kepala_lab');
        $surat = SuratBebasLab::factory()->create(['status' => 'diverifikasi']);

        $this->actingAs($kepalaLab)
            ->post(route('kepala_lab.surat-bebas-lab.setujui', $surat))
            ->assertRedirect();

        $surat->refresh();

        $this->assertSame('disetujui', $surat->status);
        $this->assertNotNull($surat->tanggal_disetujui);
    }

    public function test_it_can_print_surat_bebas_lab_when_approved(): void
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
}
