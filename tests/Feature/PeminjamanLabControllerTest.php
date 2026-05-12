<?php
namespace Tests\Feature;

use App\Models\User;
use App\Models\PeminjamanLab;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class PeminjamanLabControllerTest extends TestCase
{
	use RefreshDatabase;

	public function test_mahasiswa_can_submit_peminjaman()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$this->actingAs($user);
		$response = $this->post(route('mahasiswa.peminjaman-lab.store'), [
			'ruangan'        => 'Lab Jaringan',
			'tanggal_pinjam' => now()->addDay()->format('Y-m-d'),
			'jam_mulai'      => '08:00',
			'jam_selesai'    => '10:00',
			'keperluan'      => 'Praktikum Jaringan Komputer',
		]);
		$response->assertRedirect(route('mahasiswa.peminjaman-lab.index'));
		$this->assertDatabaseHas('peminjaman_lab', [
			'user_id' => $user->id,
			'ruangan' => 'Lab Jaringan',
			'status'  => 'menunggu',
		]);
	}

	public function test_cek_jadwal_returns_booked_slots()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		PeminjamanLab::factory()->create([
			'ruangan'        => 'Lab Jaringan',
			'tanggal_pinjam' => '2025-06-01',
			'jam_mulai'      => '08:00',
			'jam_selesai'    => '10:00',
			'status'         => 'disetujui',
		]);
		$this->actingAs($user);
		$response = $this->getJson(route('api.peminjaman-lab.cek-jadwal', [
			'ruangan' => 'Lab Jaringan',
			'tanggal' => '2025-06-01',
		]));
		$response->assertStatus(200)->assertJsonCount(1);
	}

	public function test_mahasiswa_can_report_pengembalian()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$peminjaman = PeminjamanLab::factory()->create([
			'user_id' => $user->id,
			'status'  => 'disetujui',
		]);
		$this->actingAs($user);
		$response = $this->post(route('mahasiswa.peminjaman-lab.kembalikan', $peminjaman));
		$response->assertRedirect();
		$this->assertDatabaseHas('peminjaman_lab', [
			'id'     => $peminjaman->id,
			'status' => 'menunggu_kembali',
		]);
	}
}