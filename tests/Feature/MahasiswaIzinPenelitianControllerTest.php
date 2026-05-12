<?php
namespace Tests\Feature;

use App\Models\User;
use App\Models\IzinPenelitian;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class MahasiswaIzinPenelitianControllerTest extends TestCase
{
	use RefreshDatabase;

	public function test_mahasiswa_can_submit_izin_penelitian()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$this->actingAs($user);
		$response = $this->post(route('mahasiswa.izin-penelitian.store'), [
			'judul_penelitian' => 'Analisis Keamanan Jaringan Komputer',
			'tujuan'           => 'Menyelesaikan penelitian Tugas Akhir',
			'data_dibutuhkan'  => ['Router', 'Switch', 'PC'],
		]);
		$response->assertRedirect(route('mahasiswa.izin-penelitian.index'));
		$this->assertDatabaseHas('izin_penelitian', [
			'user_id'          => $user->id,
			'judul_penelitian' => 'Analisis Keamanan Jaringan Komputer',
			'status'           => 'menunggu',
		]);
	}

	public function test_mahasiswa_cannot_view_other_izin()
	{
		$user1 = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$user2 = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$izin  = IzinPenelitian::factory()->create(['user_id' => $user2->id]);
		$this->actingAs($user1);
		$response = $this->get(route('mahasiswa.izin-penelitian.show', $izin));
		$response->assertForbidden();
	}

	public function test_cetak_blocked_if_not_disetujui()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$izin = IzinPenelitian::factory()->create([
			'user_id' => $user->id,
			'status'  => 'menunggu',
		]);
		$this->actingAs($user);
		$response = $this->get(route('mahasiswa.izin-penelitian.cetak', $izin));
		$response->assertForbidden();
	}
}