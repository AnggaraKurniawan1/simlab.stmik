<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class LoginTest extends TestCase
{
    use RefreshDatabase;

    private function createUserWithRole(string $role, array $overrides = []): User
    {
        return User::factory()->create(array_merge([
            'role' => $role,
            'email' => "{$role}@stmik.ac.id",
            'password' => Hash::make('password123'),
            'nim_nip' => strtoupper($role) . '-001',
            'jurusan' => 'Teknik Informatika',
            'foto_profil' => 'foto_profil/default.jpg',
            'profile_completed' => true,
        ], $overrides));
    }

    public function test_menampilkan_halaman_login(): void
    {
        $this->get(route('login'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page->component('Auth/Login'));
    }

    public function test_login_gagal_jika_email_dan_password_kosong(): void
    {
        $this->from(route('login'))
            ->post(route('login'), [
                'email' => '',
                'password' => '',
            ])
            ->assertRedirect(route('login'))
            ->assertSessionHasErrors(['email', 'password']);

        $this->assertGuest();
    }

    public function test_login_gagal_jika_kredensial_salah(): void
    {
        $this->createUserWithRole('admin', ['email' => 'admin@stmik.ac.id']);

        $this->from(route('login'))
            ->post(route('login'), [
                'email' => 'admin@stmik.ac.id',
                'password' => 'password-salah',
            ])
            ->assertRedirect(route('login'))
            ->assertSessionHasErrors(['email']);

        $this->assertGuest();
    }

    public function test_admin_berhasil_login_dan_diarahkan_ke_dashboard_admin(): void
    {
        $admin = $this->createUserWithRole('admin', ['email' => 'admin@stmik.ac.id']);

        $this->post(route('login'), [
                'email' => 'admin@stmik.ac.id',
                'password' => 'password123',
            ])
            ->assertRedirect('/dashboard');

        $this->assertAuthenticatedAs($admin);

        $this->get('/dashboard')->assertRedirect(route('admin.dashboard'));
    }

    public function test_mahasiswa_berhasil_login_dan_diarahkan_ke_dashboard_mahasiswa(): void
    {
        $mahasiswa = $this->createUserWithRole('mahasiswa', ['email' => 'mahasiswa@stmik.ac.id']);

        $this->post(route('login'), [
                'email' => 'mahasiswa@stmik.ac.id',
                'password' => 'password123',
            ])
            ->assertRedirect('/dashboard');

        $this->assertAuthenticatedAs($mahasiswa);

        $this->get('/dashboard')->assertRedirect(route('mahasiswa.dashboard'));
    }

    public function test_dosen_berhasil_login_dan_diarahkan_ke_dashboard_dosen(): void
    {
        $dosen = $this->createUserWithRole('dosen', ['email' => 'dosen@stmik.ac.id']);

        $this->post(route('login'), [
                'email' => 'dosen@stmik.ac.id',
                'password' => 'password123',
            ])
            ->assertRedirect('/dashboard');

        $this->assertAuthenticatedAs($dosen);

        $this->get('/dashboard')->assertRedirect(route('dosen.dashboard'));
    }

    public function test_kepala_lab_berhasil_login_dan_diarahkan_ke_dashboard_kepala_lab(): void
    {
        $kepalaLab = $this->createUserWithRole('kepala_lab', ['email' => 'kepala_lab@stmik.ac.id']);

        $this->post(route('login'), [
                'email' => 'kepala_lab@stmik.ac.id',
                'password' => 'password123',
            ])
            ->assertRedirect('/dashboard');

        $this->assertAuthenticatedAs($kepalaLab);

        $this->get('/dashboard')->assertRedirect(route('kepala_lab.dashboard'));
    }

    public function test_user_berhasil_logout_dan_diarahkan_ke_halaman_utama(): void
    {
        $user = $this->createUserWithRole('admin');

        $this->actingAs($user)
            ->post(route('logout'))
            ->assertRedirect('/');

        $this->assertGuest();
    }

    public function test_user_yang_sudah_login_diarahkan_berdasarkan_role(): void
    {
        $admin = $this->createUserWithRole('admin');

        $this->actingAs($admin)
            ->get('/dashboard')
            ->assertRedirect(route('admin.dashboard'));
    }
}
