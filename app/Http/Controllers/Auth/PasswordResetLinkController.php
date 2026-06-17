<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Password;
use Illuminate\Validation\ValidationException;
use Inertia\Inertia;
use Inertia\Response;
use Throwable;

class PasswordResetLinkController extends Controller
{
    /**
     * Display the password reset link request view.
     */
    public function create(): Response
    {
        return Inertia::render('Auth/ForgotPassword', [
            'status' => session('status'),
        ]);
    }

    /**
     * Handle an incoming password reset link request.
     *
     * @throws ValidationException
     */
    public function store(Request $request): RedirectResponse
    {
        $request->validate([
            'email' => ['required', 'email'],
        ]);

        if ($this->mailConfigurationIsIncomplete()) {
            return back()
                ->withInput($request->only('email'))
                ->withErrors([
                    'email' => 'Email pengirim belum dikonfigurasi. Hubungi administrator SIMLAB.',
                ]);
        }

        try {
            $status = Password::sendResetLink($request->only('email'));
        } catch (Throwable $exception) {
            Log::error('Gagal mengirim email reset password.', [
                'email' => $request->string('email')->toString(),
                'message' => $exception->getMessage(),
            ]);

            return back()
                ->withInput($request->only('email'))
                ->withErrors([
                    'email' => 'Link reset belum dapat dikirim. Periksa konfigurasi email server atau coba lagi.',
                ]);
        }

        if ($status === Password::RESET_LINK_SENT) {
            return back()->with(
                'status',
                'Link untuk membuat password baru sudah dikirim. Periksa kotak masuk dan folder spam Anda.'
            );
        }

        $message = $status === Password::RESET_THROTTLED
            ? 'Permintaan baru saja dikirim. Tunggu satu menit sebelum mencoba lagi.'
            : 'Email tersebut tidak terdaftar.';

        return back()
            ->withInput($request->only('email'))
            ->withErrors(['email' => $message]);
    }

    private function mailConfigurationIsIncomplete(): bool
    {
        if (config('mail.default') !== 'smtp') {
            return false;
        }

        $username = strtolower((string) config('mail.mailers.smtp.username'));
        $password = strtolower((string) config('mail.mailers.smtp.password'));

        return $username === ''
            || $password === ''
            || str_starts_with($username, 'your_')
            || str_starts_with($password, 'your_')
            || str_contains($username, 'alamat-pengirim')
            || str_contains($password, 'app-password');
    }
}
