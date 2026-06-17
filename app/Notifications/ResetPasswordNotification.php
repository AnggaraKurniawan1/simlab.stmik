<?php

namespace App\Notifications;

use Illuminate\Auth\Notifications\ResetPassword;
use Illuminate\Notifications\Messages\MailMessage;

class ResetPasswordNotification extends ResetPassword
{
    public function toMail($notifiable): MailMessage
    {
        $resetUrl = route('password.reset', [
            'token' => $this->token,
            'email' => $notifiable->getEmailForPasswordReset(),
        ]);

        $broker = config('auth.defaults.passwords');
        $expire = config("auth.passwords.{$broker}.expire");

        return (new MailMessage)
            ->subject('Buat Password Baru SIMLAB')
            ->greeting("Halo {$notifiable->name},")
            ->line('Kami menerima permintaan untuk membuat password baru pada akun SIMLAB Anda.')
            ->action('Buat Password Baru', $resetUrl)
            ->line("Link ini berlaku selama {$expire} menit.")
            ->line('Jika Anda tidak meminta perubahan password, abaikan email ini.')
            ->salutation('Salam, Tim SIMLAB');
    }
}
