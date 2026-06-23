<?php

return [

    'testing' => [
        'ensure_pages_exist' => env('INERTIA_TESTING_ENSURE_PAGES_EXIST', true),
        'page_paths'         => [
            base_path('resources/js'),
        ],
        'page_extensions' => [
            'js',
            'jsx',
            'svelte',
            'ts',
            'tsx',
            'vue',
        ],
    ],
];
