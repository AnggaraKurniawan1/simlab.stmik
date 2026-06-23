<?php

namespace App\Http\Middleware;

use App\Services\ProfileValidationService;
use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class ProfileCompletionMiddleware
{
    public function __construct(
        private ProfileValidationService $validationService
    ) {}

    public function handle(Request $request, Closure $next): Response
    {
        $user = $request->user();

        if (!$user || !$user->isMahasiswa()) {
            return $next($request);
        }

        $check = $this->validationService->canAccessFeatures($user);

        if (!$check['can_access']) {
            if ($request->expectsJson()) {
                return response()->json([
                    'message' => 'Profile belum lengkap',
                    'missing_fields' => $check['missing_fields'] ?? [],
                ], 403);
            }

            return redirect()
                ->route('profile.edit')
                ->with('warning', $check['message'])
                ->with('incomplete_profile', true);
        }

        return $next($request);
    }
}
