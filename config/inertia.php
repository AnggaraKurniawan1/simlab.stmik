<?php

return [
    /*
    |--------------------------------------------------------------------------
    | Testing
    |--------------------------------------------------------------------------
    |
    | The values described here are used to locate Inertia components on the
    | filesystem. For the majority of applications, the default configuration
    | values should work correctly. If your application is not using the
    | conventional directory structure, you may need to customize these values.
    |
    */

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
