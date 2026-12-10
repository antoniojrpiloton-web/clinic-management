<?php

namespace App\Http\Controllers;

use App\Models\Clinician;
use App\Models\User;
use App\Services\AuditLogger;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Routing\Controllers\HasMiddleware;
use Illuminate\Routing\Controllers\Middleware;
use Illuminate\Support\Facades\DB;
use Illuminate\Validation\Rule;
use Illuminate\Validation\Rules\Password;
use Illuminate\View\View;
use Spatie\Permission\Models\Role;
use Yajra\DataTables\Facades\DataTables;

class ClinicianController extends Controller implements HasMiddleware
{
    public function __construct(protected AuditLogger $auditLogger) {}

    public static function middleware(): array
    {
        return [
            new Middleware('permission:clinicians.view', only: ['index', 'show']),
            new Middleware('permission:clinicians.create', only: ['create', 'store']),
            new Middleware('permission:clinicians.edit', only: ['edit', 'update']),
            new Middleware('permission:clinicians.delete', only: ['destroy']),
        ];
    }

    public function index(Request $request): View|JsonResponse
    {
        if ($request->ajax()) {
            $query = Clinician::query()
                ->with('user.roles')
                ->when($request->filled('type'), fn ($q) => $q->where('type', $request->type))
                ->when($request->filled('status'), fn ($q) => $q->where('is_active', $request->status === 'active'))
                ->when($request->filled('search.value'), function ($q) use ($request) {
                    $term = $request->input('search.value');
                    $q->search($term);
                })
                ->latest();

            return DataTables::eloquent($query)
                ->addColumn('provider_card', function (Clinician $c) {
                    $badgeClass = match ($c->type) {
                        'Doctor' => 'badge-blue',
                        'Nurse' => 'badge-green',
                        'Dentist' => 'badge-purple',
                        default => 'badge-gray',
                    };
                    $name = e($c->name);
                    $title = e($c->title);
                    $type = e($c->type);
                    $spec = $c->specialization ? ' &bull; '.e($c->specialization) : '';

                    $accessBadge = $c->user
                        ? '<span class="badge bg-success-subtle text-success border border-success-subtle py-0 px-2" style="font-size: 0.68rem;"><i class="bi bi-key-fill me-1"></i>Login: '.e($c->user->roles->first()?->name ?? 'User').'</span>'
                        : '<span class="badge bg-light text-muted border py-0 px-2" style="font-size: 0.68rem;">No Login</span>';

                    return "<div>
                        <div class=\"fw-bold text-dark d-flex align-items-center gap-2 flex-wrap\">{$name} {$accessBadge}</div>
                        <div class=\"small text-muted d-flex align-items-center gap-1 mt-1\">
                            <span class=\"badge {$badgeClass} py-0 px-2\" style=\"font-size: 0.7rem;\">{$type}</span>
                            <span>{$title}{$spec}</span>
                        </div>
                    </div>";
                })
                ->addColumn('license_badge', function (Clinician $c) {
                    $lic = $c->license_number
                        ? '<span class="font-monospace fw-bold text-primary">'.e($c->license_number).'</span>'
                        : '<span class="badge badge-soft-gray">N/A</span>';
                    $ptr = $c->ptr_number
                        ? '<div class="small text-muted">PTR: '.e($c->ptr_number).'</div>'
                        : '<div class="small text-muted">PTR: N/A</div>';

                    return "<div>{$lic}{$ptr}</div>";
                })
                ->addColumn('contact_info', function (Clinician $c) {
                    if (! $c->phone && ! $c->email) {
                        return '<span class="badge badge-soft-gray">N/A</span>';
                    }

                    $phone = $c->phone
                        ? '<div><i class="bi bi-telephone text-muted me-1"></i>'.e($c->phone).'</div>'
                        : '<div class="text-muted"><i class="bi bi-telephone text-muted me-1"></i>N/A</div>';
                    $email = $c->email
                        ? '<div><i class="bi bi-envelope text-muted me-1"></i>'.e($c->email).'</div>'
                        : '<div class="text-muted"><i class="bi bi-envelope text-muted me-1"></i>N/A</div>';

                    return "<div class=\"small\">{$phone}{$email}</div>";
                })
                ->addColumn('status_badge', function (Clinician $c) {
                    return $c->is_active
                        ? '<span class="badge badge-pill badge-soft-green"><i class="bi bi-check-circle me-1"></i>Active</span>'
                        : '<span class="badge badge-pill badge-soft-gray"><i class="bi bi-pause-circle me-1"></i>Inactive</span>';
                })
                ->addColumn('actions', function (Clinician $c) {
                    $editUrl = route('clinicians.edit', $c);
                    $deleteUrl = route('clinicians.destroy', $c);
                    $csrf = csrf_token();

                    return "<div class=\"dropdown\">
                        <button class=\"btn btn-sm btn-outline-secondary dropdown-toggle py-1 px-2\" type=\"button\" data-bs-toggle=\"dropdown\" aria-expanded=\"false\">
                            <i class=\"bi bi-gear-fill me-1\"></i> Action
                        </button>
                        <ul class=\"dropdown-menu shadow-sm\">
                            <li><a class=\"dropdown-item\" href=\"{$editUrl}\"><i class=\"bi bi-pencil me-2\"></i>Edit Provider</a></li>
                            <li><hr class=\"dropdown-divider\"></li>
                            <li>
                                <form action=\"{$deleteUrl}\" method=\"POST\" onsubmit=\"return confirm('Are you sure you want to remove or deactivate this healthcare provider?');\">
                                    <input type=\"hidden\" name=\"_token\" value=\"{$csrf}\">
                                    <input type=\"hidden\" name=\"_method\" value=\"DELETE\">
                                    <button type=\"submit\" class=\"dropdown-item text-danger\"><i class=\"bi bi-trash me-2\"></i>Remove Provider</button>
                                </form>
                            </li>
                        </ul>
                    </div>";
                })
                ->rawColumns(['provider_card', 'license_badge', 'contact_info', 'status_badge', 'actions'])
                ->make(true);
        }

        $agg = Clinician::query()
            ->selectRaw('COUNT(*) as total')
            ->selectRaw("SUM(CASE WHEN type = 'Doctor' THEN 1 ELSE 0 END) as doctors")
            ->selectRaw("SUM(CASE WHEN type = 'Nurse' THEN 1 ELSE 0 END) as nurses")
            ->selectRaw("SUM(CASE WHEN type = 'Dentist' THEN 1 ELSE 0 END) as dentists")
            ->first();

        $totalCount = (int) ($agg?->total ?? 0);
        $doctorsCount = (int) ($agg?->doctors ?? 0);
        $nursesCount = (int) ($agg?->nurses ?? 0);
        $dentistsCount = (int) ($agg?->dentists ?? 0);

        return view('clinicians.index', compact('totalCount', 'doctorsCount', 'nursesCount', 'dentistsCount'));
    }

    public function create(): View
    {
        $users = User::orderBy('name')->get();
        $roles = Role::where('name', '!=', User::SUPER_ADMIN_ROLE)->orderBy('name')->get();

        return view('clinicians.create', [
            'clinician' => new Clinician,
            'users' => $users,
            'roles' => $roles,
        ]);
    }

    public function store(Request $request): RedirectResponse
    {
        $accountMode = $request->input('account_mode', $request->filled('user_id') ? 'existing' : 'none');

        $rules = [
            'name' => ['required', 'string', 'max:120'],
            'type' => ['required', 'string', 'in:Doctor,Nurse,Dentist,Other'],
            'title' => ['required', 'string', 'max:100'],
            'license_number' => ['required', 'string', 'max:60', 'unique:clinicians,license_number'],
            'ptr_number' => ['nullable', 'string', 'max:60'],
            'specialization' => ['nullable', 'string', 'max:120'],
            'phone' => ['nullable', 'string', 'max:35'],
            'email' => ['nullable', 'email', 'max:120'],
            'account_mode' => ['nullable', 'in:none,existing,create'],
            'user_id' => ['nullable', 'exists:users,id'],
            'is_active' => ['nullable', 'boolean'],
        ];

        if ($accountMode === 'create') {
            abort_unless($request->user()?->can('users.create'), 403);
            $rules['login_email'] = ['required', 'email', 'max:191', 'unique:users,email'];
            $rules['login_password'] = ['required', 'confirmed', Password::min(8)];
            $rules['login_role'] = ['required', 'string', Rule::exists('roles', 'name')->whereNot('name', User::SUPER_ADMIN_ROLE)];
        }

        $validated = $request->validate($rules);
        $isActive = $request->boolean('is_active', true);

        $clinician = DB::transaction(function () use ($validated, $accountMode, $isActive) {
            $userId = $accountMode === 'existing' ? ($validated['user_id'] ?? null) : null;

            if ($accountMode === 'create') {
                $user = User::create([
                    'name' => $validated['name'],
                    'email' => $validated['login_email'],
                    'phone' => $validated['phone'] ?? null,
                    'password' => $validated['login_password'],
                    'is_active' => $isActive,
                    'email_verified_at' => now(),
                ]);
                $user->assignRole($validated['login_role']);
                $userId = $user->id;

                $this->auditLogger->log('created', "Created system login account for provider {$user->name} ({$validated['login_role']})", $user);
            }

            $clinicianData = [
                'name' => $validated['name'],
                'type' => $validated['type'],
                'title' => $validated['title'],
                'license_number' => $validated['license_number'],
                'ptr_number' => $validated['ptr_number'] ?? null,
                'specialization' => $validated['specialization'] ?? null,
                'phone' => $validated['phone'] ?? null,
                'email' => $validated['email'] ?? ($accountMode === 'create' ? $validated['login_email'] : null),
                'user_id' => $userId,
                'is_active' => $isActive,
            ];

            return Clinician::create($clinicianData);
        });

        $this->auditLogger->log('created', "Added healthcare provider {$clinician->name} ({$clinician->type})", $clinician);

        $msg = $accountMode === 'create'
            ? "Healthcare Provider {$clinician->name} and system login credentials created successfully."
            : "Healthcare Provider {$clinician->name} added successfully.";

        return redirect()->route('clinicians.index')
            ->with('success', $msg);
    }

    public function edit(Clinician $clinician): View
    {
        $clinician->load('user.roles');
        $users = User::orderBy('name')->get();
        $roles = Role::where('name', '!=', User::SUPER_ADMIN_ROLE)->orderBy('name')->get();

        return view('clinicians.edit', [
            'clinician' => $clinician,
            'users' => $users,
            'roles' => $roles,
        ]);
    }

    public function update(Request $request, Clinician $clinician): RedirectResponse
    {
        $defaultMode = $clinician->user_id ? 'existing' : 'none';
        $accountMode = $request->input('account_mode', $request->filled('user_id') ? 'existing' : $defaultMode);

        $rules = [
            'name' => ['required', 'string', 'max:120'],
            'type' => ['required', 'string', 'in:Doctor,Nurse,Dentist,Other'],
            'title' => ['required', 'string', 'max:100'],
            'license_number' => ['required', 'string', 'max:60', Rule::unique('clinicians')->ignore($clinician->id)],
            'ptr_number' => ['nullable', 'string', 'max:60'],
            'specialization' => ['nullable', 'string', 'max:120'],
            'phone' => ['nullable', 'string', 'max:35'],
            'email' => ['nullable', 'email', 'max:120'],
            'account_mode' => ['nullable', 'in:none,existing,create'],
            'user_id' => ['nullable', 'exists:users,id'],
            'is_active' => ['nullable', 'boolean'],
        ];

        if ($accountMode === 'create') {
            abort_unless($request->user()?->can('users.create'), 403);
            $rules['login_email'] = ['required', 'email', 'max:191', 'unique:users,email'];
            $rules['login_password'] = ['required', 'confirmed', Password::min(8)];
            $rules['login_role'] = ['required', 'string', Rule::exists('roles', 'name')->whereNot('name', User::SUPER_ADMIN_ROLE)];
        } elseif ($request->filled('reset_password') && $clinician->user_id) {
            abort_unless($request->user()?->can('users.edit'), 403);
            $rules['reset_password'] = ['required', 'confirmed', Password::min(8)];
        }

        $validated = $request->validate($rules);
        $isActive = $request->boolean('is_active');

        DB::transaction(function () use ($request, $validated, $accountMode, $isActive, $clinician) {
            $userId = $accountMode === 'none' ? null : ($validated['user_id'] ?? $clinician->user_id);

            if ($accountMode === 'create') {
                $user = User::create([
                    'name' => $validated['name'],
                    'email' => $validated['login_email'],
                    'phone' => $validated['phone'] ?? null,
                    'password' => $validated['login_password'],
                    'is_active' => $isActive,
                    'email_verified_at' => now(),
                ]);
                $user->assignRole($validated['login_role']);
                $userId = $user->id;

                $this->auditLogger->log('created', "Created system login account for provider {$user->name} ({$validated['login_role']})", $user);
            } elseif ($request->filled('reset_password') && $clinician->user) {
                $clinician->user->update(['password' => $validated['reset_password']]);
                $this->auditLogger->log('updated', "Reset login password for provider {$clinician->name}", $clinician->user);
            }

            $clinician->update([
                'name' => $validated['name'],
                'type' => $validated['type'],
                'title' => $validated['title'],
                'license_number' => $validated['license_number'],
                'ptr_number' => $validated['ptr_number'] ?? null,
                'specialization' => $validated['specialization'] ?? null,
                'phone' => $validated['phone'] ?? null,
                'email' => $validated['email'] ?? ($accountMode === 'create' ? $validated['login_email'] : $clinician->email),
                'user_id' => $userId,
                'is_active' => $isActive,
            ]);
        });

        $this->auditLogger->log('updated', "Updated healthcare provider {$clinician->name}", $clinician);

        return redirect()->route('clinicians.index')
            ->with('success', "Healthcare Provider {$clinician->name} updated successfully.");
    }

    public function destroy(Clinician $clinician): RedirectResponse
    {
        $name = $clinician->name;

        if ($clinician->physicalExaminations()->exists()) {
            $clinician->update(['is_active' => false]);
            $this->auditLogger->log('deactivated', "Deactivated healthcare provider {$name} (has linked examination records)", $clinician);

            return redirect()->route('clinicians.index')
                ->with('info', "Healthcare Provider {$name} has linked examination records and was set to Inactive instead of deletion.");
        }

        $clinician->delete();
        $this->auditLogger->log('deleted', "Deleted healthcare provider {$name}", $clinician);

        return redirect()->route('clinicians.index')
            ->with('success', "Healthcare Provider {$name} removed successfully.");
    }
}
