<?php

namespace App\Rules;

use Closure;
use App\Models\SiteSetting;
use Illuminate\Contracts\Validation\ValidationRule;

class DomainEmailRule implements ValidationRule
{
    protected $role;

    public function __construct(string $role = 'mahasiswa')
    {
        $this->role = $role;
    }

    public function validate(string $attribute, mixed $value, Closure $fail): void
    {
        if (!is_string($value) || !preg_match('/^[^@\s]+@[^@\s]+\.[^@\s]+$/', $value)) {
            $fail('Alamat email harus menggunakan domain lengkap, contoh nama@gmail.com.');

            return;
        }

        $setting = SiteSetting::first();
        if (!$setting) return;

        $domain = null;
        if ($this->role === 'mahasiswa') {
            $domain = $setting->domain_email_mahasiswa;
        } else {
            $domain = $setting->domain_email_pegawai;
        }

        if (empty($domain)) return;

        $domain = ltrim($domain, '@');

        if (!str_ends_with(strtolower($value), '@' . strtolower($domain))) {
            $fail("Domain email harus @{$domain}");
        }
    }
}
