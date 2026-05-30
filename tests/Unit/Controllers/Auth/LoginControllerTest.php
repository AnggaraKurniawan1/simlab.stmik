<?php

namespace Tests\Unit\Controllers\Auth;

use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Support\Facades\Hash;
use Tests\TestCase;

class LoginControllerTest extends TestCase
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

    public function test_it_shows_the_login_page(): void
    {
        $this->get(route('login'))
            ->assertOk()
            ->assertInertia(fn ($page) => $page->component('Auth/Login'));
    }

    public function test_it_fails_login_due_to_validation_errors(): void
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

    public function test_it_fails_login_with_wrong_credentials(): void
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

    public function test_it_logs_in_as_admin_and_redirects_to_admin_dashboard(): void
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

    public function test_it_logs_in_as_mahasiswa_and_redirects_to_dashboard(): void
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

    public function test_it_logs_in_as_dosen_and_redirects_to_dashboard(): void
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

    public function test_it_logs_in_as_kepala_lab_and_redirects_to_dashboard(): void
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

    public function test_it_logs_out_and_redirects_to_home_page(): void
    {
        $user = $this->createUserWithRole('admin');

        $this->actingAs($user)
            ->post(route('logout'))
            ->assertRedirect('/');

        $this->assertGuest();
    }

    public function test_login_fails_and_redirects_back_to_login_page(): void
    {
        $this->from(route('login'))
            ->post(route('login'), [
                'email' => 'tidak_ada@stmik.ac.id',
                'password' => 'password123',
            ])
            ->assertRedirect(route('login'))
            ->assertSessionHasErrors(['email']);

        $this->assertGuest();
    }

    public function test_authenticated_user_is_redirected_based_on_role(): void
    {
        $admin = $this->createUserWithRole('admin');

        $this->actingAs($admin)
            ->get('/dashboard')
            ->assertRedirect(route('admin.dashboard'));
    }

    public function test_mahasiswa_user_is_redirected_to_dashboard(): void
    {
        $mahasiswa = $this->createUserWithRole('mahasiswa');

        $this->actingAs($mahasiswa)
            ->get('/dashboard')
            ->assertRedirect(route('mahasiswa.dashboard'));
    }
}
