<?php

namespace App\Services;

use App\Models\User;

class ProfileValidationService
{
    public function validateProfileCompletion(User $user): array
    {
        $missing_fields = [];

        if (empty($user->name)) {
            $missing_fields[] = 'Nama Lengkap';
        }

        if (empty($user->nim_nip)) {
            $missing_fields[] = 'NIM (Nomor Induk Mahasiswa)';
        }

        if (empty($user->jurusan)) {
            $missing_fields[] = 'Program Studi / Jurusan';
        }

        if (empty($user->email)) {
            $missing_fields[] = 'Email';
        }

        if (empty($user->foto_profil)) {
            $missing_fields[] = 'Foto Profil';
        }

        $is_complete = empty($missing_fields);

        return [
            'is_complete' => $is_complete,
            'missing_fields' => $missing_fields,
        ];
    }

    public function checkAndUpdateProfileCompletion(User $user): bool
    {
        $validation = $this->validateProfileCompletion($user);

        if ($validation['is_complete']) {
            $user->update(['profile_completed' => true]);
            return true;
        }

        $user->update(['profile_completed' => false]);
        return false;
    }

    public function canAccessFeatures(User $user): array
    {
        if (!$user->isMahasiswa()) {
            return [
                'can_access' => true,
                'message' => '',
                'missing_fields' => [],
            ];
        }

        if ($user->profile_completed) {
            return [
                'can_access' => true,
                'message' => '',
                'missing_fields' => [],
            ];
        }

        $validation = $this->validateProfileCompletion($user);

        return [
            'can_access' => false,
            'message' => 'Anda harus melengkapi profil terlebih dahulu. Data yang masih kosong: ' . implode(', ', $validation['missing_fields']),
            'missing_fields' => $validation['missing_fields'],
        ];
    }
}
