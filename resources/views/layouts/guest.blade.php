@props(['title' => null, 'heading' => null, 'subheading' => null])
@php
    $systemName = config('app.name', 'ClinicAssist');
    $clinicUnitName = $appSettings['clinic_name'] ?? 'University Health Department';
    $universityName = $appSettings['university_name'] ?? 'NVC';

    $faviconUrl = ! empty($appSettings['logo_compact'])
        ? asset('storage/'.$appSettings['logo_compact'])
        : (! empty($appSettings['logo_primary'])
            ? asset('storage/'.$appSettings['logo_primary'])
            : asset('assets/images/logo.svg'));

    $sealLogoUrl = ! empty($appSettings['logo_seal'])
        ? asset('storage/'.$appSettings['logo_seal'])
        : (! empty($appSettings['logo_primary'])
            ? asset('storage/'.$appSettings['logo_primary'])
            : asset('assets/images/logo.svg'));
@endphp
<!DOCTYPE html>
<html lang="{{ str_replace('_', '-', app()->getLocale()) }}">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <meta name="csrf-token" content="{{ csrf_token() }}">
    <title>{{ $title ? "{$title} — {$systemName}" : "{$systemName} — {$universityName}" }}</title>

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
    @vite(['resources/css/app.css'])

    <style>
        body {
            background-color: var(--app-body-bg);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1.5rem 1rem;
            color: var(--app-body-color);
        }
        .login-container {
            width: 100%;
            max-width: 860px;
        }
        .login-shell {
            width: 100%;
            background: var(--app-card-bg);
            border: 1px solid var(--app-border-color);
            border-radius: 0.75rem;
            box-shadow: 0 10px 30px rgba(67, 89, 113, 0.1);
            overflow: hidden;
        }
        .login-aside {
            background: var(--app-primary-soft);
            border-right: 1px solid var(--app-border-color);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 2.25rem 2rem;
        }
        .login-illustration {
            width: 100%;
            max-width: 240px;
            height: auto;
            margin: 1.25rem auto;
            display: block;
        }
        .login-form-pane {
            padding: 2.5rem 2.5rem;
        }
        .login-brand {
            display: flex;
            align-items: center;
            gap: 0.65rem;
            margin-bottom: 1.5rem;
        }
        .login-brand img {
            width: 38px;
            height: 38px;
            object-fit: contain;
        }
        .login-brand-title {
            font-size: 1.15rem;
            font-weight: 700;
            color: var(--app-heading-color);
            letter-spacing: -0.02em;
            line-height: 1.15;
        }
        .login-brand-sub {
            font-size: 0.74rem;
            color: var(--app-muted-color);
        }
        .login-kiosk-link {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 0.75rem;
            padding: 0.7rem 0.95rem;
            border-radius: 0.5rem;
            background: var(--app-card-bg);
            border: 1px solid var(--app-border-color);
            color: var(--app-heading-color);
            text-decoration: none;
            font-size: 0.82rem;
            font-weight: 600;
            transition: border-color 0.15s ease, transform 0.15s ease;
        }
        .login-kiosk-link:hover {
            border-color: var(--app-primary);
            color: var(--app-primary);
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <main class="login-container">
        <div class="login-shell row g-0">
            <div class="col-md-5 login-aside d-none d-md-flex">
                <div>
                    <div class="d-flex align-items-center gap-2 mb-3">
                        <img src="{{ $sealLogoUrl }}" alt="{{ $universityName }}" width="36" height="36" class="flex-shrink-0" style="object-fit: contain;">
                        <div class="lh-sm min-w-0">
                            <div class="fw-bold small" style="color: var(--app-heading-color);">{{ $universityName }}</div>
                            <div style="font-size: 0.72rem; color: var(--app-muted-color);">{{ $clinicUnitName }}</div>
                        </div>
                    </div>
                    <img src="{{ asset('assets/images/welcome-doctor.svg') }}" alt="" class="login-illustration">
                </div>

                <a href="{{ route('logbook.kiosk') }}" class="login-kiosk-link">
                    <span class="text-nowrap"><i class="bi bi-journal-check text-primary me-2"></i>Clinic Visitor Logbook</span>
                    <i class="bi bi-arrow-right text-muted flex-shrink-0"></i>
                </a>
            </div>

            <div class="col-md-7 login-form-pane">
                <div class="login-brand d-md-none">
                    <img src="{{ $sealLogoUrl }}" alt="{{ $systemName }}">
                    <div>
                        <div class="login-brand-title">{{ $systemName }}</div>
                        <div class="login-brand-sub">{{ $clinicUnitName }}</div>
                    </div>
                </div>

                <div class="mb-4">
                    <h1 class="h4 fw-bold mb-1" style="color: var(--app-heading-color); letter-spacing: -0.02em;">
                        {{ $heading ?? $systemName }}
                    </h1>
                    @if ($subheading)
                        <p class="text-muted small mb-0">{{ $subheading }}</p>
                    @else
                        <p class="text-muted small mb-0">{{ __('Sign in to continue') }}</p>
                    @endif
                </div>

                <x-alert />
                {{ $slot }}
            </div>
        </div>
    </main>

    <script src="{{ asset('assets/plugins/bootstrap/js/bootstrap.bundle.min.js') }}"></script>
    @vite(['resources/js/app.js'])
</body>
</html>
