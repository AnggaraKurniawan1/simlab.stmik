<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class AutoJsonResponse
{
    public function handle(Request $request, Closure $next)
    {
        $response = $next($request);

        $isJsonRequest = $request->wantsJson() || $request->expectsJson() || $request->is('api/*');

        if ($isJsonRequest && isset($response->original) && $response->original instanceof \Illuminate\View\View) {
            return response()->json($response->original->getData(), method_exists($response, 'status') ? $response->status() : 200);
        }

        return $response;
    }
}
