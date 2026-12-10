@php
    $fallbackMode = $clinician->user_id
        ? 'existing'
        : (! $clinician->exists && auth()->user()?->can('users.create') ? 'create' : 'none');
    $defaultMode = old('account_mode', $fallbackMode);
@endphp

<div class="col-12 mt-4">
    <div class="p-3 border rounded-3 bg-light-subtle">
        <div class="d-flex flex-wrap justify-content-between align-items-center gap-2 mb-3">
            <div>
                <h6 class="fw-bold text-dark mb-0"><i class="bi bi-shield-lock text-primary me-2"></i>System Login Credentials</h6>
                <small class="text-muted">Allow this doctor, nurse, or dentist to sign in and encode clinical records.</small>
            </div>
            @if ($clinician->user)
                <span class="badge bg-success-subtle text-success border border-success-subtle px-2 py-1">
                    <i class="bi bi-check-circle me-1"></i>Linked: {{ $clinician->user->email }} ({{ $clinician->user->roles->first()?->name ?? 'User' }})
                </span>
            @endif
        </div>

        <div class="d-flex flex-wrap gap-2 mb-3" role="group" aria-label="Account Mode">
            <input type="radio" class="btn-check" name="account_mode" id="accModeNone" value="none" @checked($defaultMode === 'none')>
            <label class="btn btn-outline-secondary btn-sm fw-semibold" for="accModeNone">
                <i class="bi bi-person-slash me-1"></i> No System Login
            </label>

            <input type="radio" class="btn-check" name="account_mode" id="accModeExisting" value="existing" @checked($defaultMode === 'existing')>
            <label class="btn btn-outline-primary btn-sm fw-semibold" for="accModeExisting">
                <i class="bi bi-link-45deg me-1"></i> Link Existing User
            </label>

            @can('users.create')
                <input type="radio" class="btn-check" name="account_mode" id="accModeCreate" value="create" @checked($defaultMode === 'create')>
                <label class="btn btn-outline-success btn-sm fw-semibold" for="accModeCreate">
                    <i class="bi bi-key-fill me-1"></i> Create New Credentials
                </label>
            @endcan
        </div>

        <div id="clinicianExistingAccountBox" class="{{ $defaultMode === 'existing' ? '' : 'd-none' }}">
            <div class="row g-3">
                <div class="col-md-6">
                    <label class="form-label small fw-semibold">Select System User Account</label>
                    <select name="user_id" class="form-select">
                        <option value="">-- Choose User Account --</option>
                        @foreach ($users as $u)
                            <option value="{{ $u->id }}" @selected(old('user_id', $clinician->user_id) == $u->id)>{{ $u->name }} ({{ $u->email }})</option>
                        @endforeach
                    </select>
                    @error('user_id')
                        <div class="text-danger small mt-1">{{ $message }}</div>
                    @enderror
                </div>

                @if ($clinician->user)
                    @can('users.edit')
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Reset Password (Optional)</label>
                            <input type="password" name="reset_password" class="form-control" placeholder="Leave blank to keep">
                            @error('reset_password')
                                <div class="text-danger small mt-1">{{ $message }}</div>
                            @enderror
                        </div>
                        <div class="col-md-3">
                            <label class="form-label small fw-semibold">Confirm New Password</label>
                            <input type="password" name="reset_password_confirmation" class="form-control" placeholder="Confirm password">
                        </div>
                    @endcan
                @endif
            </div>
        </div>

        @can('users.create')
            <div id="clinicianCreateAccountBox" class="{{ $defaultMode === 'create' ? '' : 'd-none' }}">
                <div class="alert alert-soft-blue py-2 px-3 small mb-3">
                    <i class="bi bi-info-circle me-1"></i>
                    Creates a new account in <strong>User Management</strong> and automatically links it to this provider. They can sign in using Email + Password or Google Sign-In.
                </div>
                <div class="row g-3">
                    <div class="col-md-4">
                        <label class="form-label small fw-semibold required">Login Email</label>
                        <input type="email" name="login_email" id="clinician_login_email" value="{{ old('login_email', $clinician->email) }}" class="form-control" placeholder="provider@snsu.edu.ph">
                        @error('login_email')
                            <div class="text-danger small mt-1">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-3">
                        <label class="form-label small fw-semibold required">System Role</label>
                        <select name="login_role" id="clinician_login_role" class="form-select">
                            @foreach ($roles as $role)
                                <option value="{{ $role->name }}" @selected(old('login_role', 'Doctor') === $role->name)>{{ $role->name }}</option>
                            @endforeach
                        </select>
                        @error('login_role')
                            <div class="text-danger small mt-1">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-5">
                        <div class="d-flex justify-content-between align-items-center mb-1">
                            <label class="form-label small fw-semibold mb-0 required">Password</label>
                            <button type="button" class="btn btn-link btn-sm p-0 text-decoration-none fw-semibold" id="btn-generate-clinician-pass">
                                <i class="bi bi-magic me-1"></i>Generate
                            </button>
                        </div>
                        <div class="input-group">
                            <input type="password" name="login_password" id="clinician_login_password" class="form-control" placeholder="Min. 8 characters">
                            <button type="button" class="btn btn-outline-secondary" id="btn-toggle-clinician-pass" title="Show / Hide Password">
                                <i class="bi bi-eye"></i>
                            </button>
                        </div>
                        @error('login_password')
                            <div class="text-danger small mt-1">{{ $message }}</div>
                        @enderror
                    </div>

                    <div class="col-md-5 offset-md-7">
                        <label class="form-label small fw-semibold required">Confirm Password</label>
                        <input type="password" name="login_password_confirmation" id="clinician_login_password_confirmation" class="form-control" placeholder="Re-enter password">
                    </div>
                </div>
            </div>
        @endcan
    </div>
</div>

@push('scripts')
    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const radios = document.querySelectorAll('input[name="account_mode"]');
            const existingBox = document.getElementById('clinicianExistingAccountBox');
            const createBox = document.getElementById('clinicianCreateAccountBox');
            const providerEmail = document.querySelector('input[name="email"]');
            const loginEmail = document.getElementById('clinician_login_email');
            const providerType = document.querySelector('select[name="type"]');
            const loginRole = document.getElementById('clinician_login_role');
            const passInput = document.getElementById('clinician_login_password');
            const passConfirm = document.getElementById('clinician_login_password_confirmation');
            const genBtn = document.getElementById('btn-generate-clinician-pass');
            const toggleBtn = document.getElementById('btn-toggle-clinician-pass');

            function syncAccountMode() {
                const selected = document.querySelector('input[name="account_mode"]:checked')?.value || 'none';
                existingBox?.classList.toggle('d-none', selected !== 'existing');
                createBox?.classList.toggle('d-none', selected !== 'create');
                if (selected === 'create' && providerEmail && loginEmail && !loginEmail.value) {
                    loginEmail.value = providerEmail.value;
                }
            }

            radios.forEach(r => r.addEventListener('change', syncAccountMode));
            syncAccountMode();

            providerEmail?.addEventListener('blur', () => {
                if (loginEmail && !loginEmail.value) {
                    loginEmail.value = providerEmail.value;
                }
            });

            providerType?.addEventListener('change', () => {
                if (!loginRole) return;
                const targetRole = providerType.value === 'Nurse' ? 'Nurse' : 'Doctor';
                const opt = Array.from(loginRole.options).find(o => o.value === targetRole);
                if (opt) loginRole.value = targetRole;
            });

            genBtn?.addEventListener('click', () => {
                const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz23456789!@#$';
                let pwd = '';
                for (let i = 0; i < 12; i++) {
                    pwd += chars.charAt(Math.floor(Math.random() * chars.length));
                }
                if (passInput) {
                    passInput.type = 'text';
                    passInput.value = pwd;
                }
                if (passConfirm) {
                    passConfirm.type = 'text';
                    passConfirm.value = pwd;
                }
            });

            toggleBtn?.addEventListener('click', () => {
                if (!passInput) return;
                const nextType = passInput.type === 'password' ? 'text' : 'password';
                passInput.type = nextType;
                if (passConfirm) passConfirm.type = nextType;
            });
        });
    </script>
@endpush
