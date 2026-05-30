<?php

namespace Tests\Unit\Controllers\Layanan;

use App\Models\PeminjamanLab;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Notification;
use Tests\TestCase;

class PeminjamanLabControllerTest extends TestCase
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

    public function test_it_can_list_peminjaman_lab_for_mahasiswa(): void
    {
        $mahasiswa = $this->user('mahasiswa');
        PeminjamanLab::factory()->create(['user_id' => $mahasiswa->id]);

        $this->actingAs($mahasiswa)
            ->get(route('mahasiswa.peminjaman-lab.index'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page
                ->component('Mahasiswa/PeminjamanLab/Index')
                ->has('peminjamans')
            );
    }

    public function test_it_can_store_peminjaman_lab(): void
    {
        $mahasiswa = $this->user('mahasiswa');

        $this->actingAs($mahasiswa)
            ->post(route('mahasiswa.peminjaman-lab.store'), [
                'ruangan' => 'Lab Jaringan',
                'tanggal_pinjam' => now()->addDays(3)->format('Y-m-d'),
                'jam_mulai' => '08:00',
                'jam_selesai' => '10:00',
                'keperluan' => 'Praktikum jaringan komputer',
            ])
            ->assertRedirect(route('mahasiswa.peminjaman-lab.index'));

        $this->assertDatabaseHas('peminjaman_lab', [
            'user_id' => $mahasiswa->id,
            'ruangan' => 'Lab Jaringan',
            'status' => 'menunggu',
        ]);
    }

    public function test_it_can_verify_peminjaman_lab_by_admin(): void
    {
        Notification::fake();

        $admin = $this->user('admin');
        $peminjaman = PeminjamanLab::factory()->create(['status' => 'menunggu']);

        $this->actingAs($admin)
            ->post(route('admin.peminjaman-lab.verifikasi', $peminjaman))
            ->assertRedirect();

        $this->assertSame('diverifikasi', $peminjaman->refresh()->status);
    }

    public function test_it_can_approve_peminjaman_lab_by_kepala_lab(): void
    {
        Notification::fake();

        $kepalaLab = $this->user('kepala_lab');
        $peminjaman = PeminjamanLab::factory()->create(['status' => 'diverifikasi']);

        $this->actingAs($kepalaLab)
            ->post(route('kepala_lab.peminjaman-lab.setujui', $peminjaman))
            ->assertRedirect();

        $this->assertSame('disetujui', $peminjaman->refresh()->status);
    }

    public function test_it_can_verify_returned_peminjaman_lab_by_admin(): void
    {
        Notification::fake();

        $admin = $this->user('admin');
        $peminjaman = PeminjamanLab::factory()->create(['status' => 'menunggu_kembali']);

        $this->actingAs($admin)
            ->post(route('admin.peminjaman-lab.verifikasi-kembali', $peminjaman))
            ->assertRedirect();

        $peminjaman->refresh();

        $this->assertSame('dikembalikan', $peminjaman->status);
        $this->assertNotNull($peminjaman->waktu_diterima_admin);
    }
}
