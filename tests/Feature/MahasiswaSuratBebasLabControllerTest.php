<?php
namespace Tests\Feature;

use App\Models\User;
use App\Models\SuratBebasLab;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

class MahasiswaSuratBebasLabControllerTest extends TestCase
{
	use RefreshDatabase;

	public function test_mahasiswa_can_view_surat_bebas_list()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$this->actingAs($user);
		$response = $this->get(route('mahasiswa.surat-bebas-lab.index'));
		$response->assertStatus(200);
	}

	public function test_mahasiswa_can_submit_surat_bebas_lab()
	{
		$user = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$this->actingAs($user);
		$response = $this->post(route('mahasiswa.surat-bebas-lab.store'));
		$response->assertRedirect(route('mahasiswa.surat-bebas-lab.index'));
	}

	public function test_cetak_blocked_if_status_not_disetujui()
	{
		$user  = User::factory()->create(['role' => 'mahasiswa', 'profile_completed' => true]);
		$surat = SuratBebasLab::factory()->create([
			'user_id' => $user->id,
			'status'  => 'menunggu',
		]);
		$this->actingAs($user);
		$response = $this->get(route('mahasiswa.surat-bebas-lab.cetak', $surat));
		$response->assertForbidden();
	}
}