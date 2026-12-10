@props(['title' => null])
@php
    $systemName = config('app.name', 'ClinicAssist');
    $flashMessages = collect(['success', 'error', 'warning', 'info'])
        ->filter(fn (string $type): bool => session()->has($type))
        ->map(fn (string $type): array => ['type' => $type, 'message' => (string) session($type)])
        ->values();
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <meta name="app-default-page-length" content="{{ $appSettings['table_page_length'] ?? 25 }}">
    <meta name="app-date-format" content="{{ $appSettings['date_format'] ?? 'M d, Y' }}">
    <title>{{ $title ? "{$title} — {$systemName}" : $systemName }}</title>

    @php
        $faviconUrl = ! empty($appSettings['logo_compact'])
            ? asset('storage/'.$appSettings['logo_compact'])
            : (! empty($appSettings['logo_primary'])
                ? asset('storage/'.$appSettings['logo_primary'])
                : asset('assets/images/logo.svg'));
    @endphp
    <link rel="icon" href="{{ $faviconUrl }}">
    <script>
        (function () {
            const saved = localStorage.getItem('clinic_theme');
            const theme = saved || (window.matchMedia('(prefers-color-scheme: dark)').matches ? 'dark' : 'light');
            document.documentElement.setAttribute('data-bs-theme', theme);
            document.documentElement.setAttribute('data-theme', theme);
        })();
    </script>
    <link rel="stylesheet" href="{{ asset('assets/fonts/inter/inter.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/plugins/bootstrap/css/bootstrap.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/plugins/bootstrap-icons/bootstrap-icons.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/plugins/sweetalert2/sweetalert2.min.css') }}">
    <link rel="stylesheet" href="{{ asset('assets/plugins/toastr/toastr.min.css') }}">
    @stack('styles')
    @vite(['resources/css/app.css'])
</head>
<body>
    <div class="app-wrapper">
        <x-sidebar :clinic-name="$systemName" />
        <div class="sidebar-backdrop" data-toggle="sidebar"></div>

        <div class="app-main">
            <x-topbar />

            <main class="app-content">
                <x-alert />
                @if (isset($slot))
                    {{ $slot }}
                @endif
                @yield('content')
            </main>

            <footer class="app-footer d-flex justify-content-between align-items-center border-top">
                <span>&copy; {{ now()->year }} {{ $systemName }}. All rights reserved.</span>
                <span>Laravel v{{ Illuminate\Foundation\Application::VERSION }}</span>
            </footer>
        </div>
    </div>

    @stack('modals')

    @if ($flashMessages->isNotEmpty())
        <script id="flash-messages" type="application/json">@json($flashMessages)</script>
    @endif

    <script src="{{ asset('assets/plugins/bootstrap/js/bootstrap.bundle.min.js') }}"></script>
    <script src="{{ asset('assets/plugins/jquery/jquery.min.js') }}"></script>
    <script src="{{ asset('assets/plugins/sweetalert2/sweetalert2.min.js') }}"></script>
    <script src="{{ asset('assets/plugins/toastr/toastr.min.js') }}"></script>
    @vite(['resources/js/app.js'])
    @stack('scripts')
</body>
</html>
