<?php

namespace App\Models;

use App\Models\Concerns\HasObfuscatedRouteKey;
use Illuminate\Database\Eloquent\Attributes\Fillable;
use Illuminate\Database\Eloquent\Attributes\Hidden;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Spatie\Permission\Traits\HasRoles;

#[Fillable(['name', 'email', 'phone', 'password', 'google_id', 'avatar', 'is_active'])]
#[Hidden(['password', 'remember_token'])]
class User extends Authenticatable
{
    use HasFactory, HasObfuscatedRouteKey, HasRoles, Notifiable;

    public const SUPER_ADMIN_ROLE = 'Super Admin';

    protected function casts(): array
    {
        return [
            'email_verified_at' => 'datetime',
            'last_login_at' => 'datetime',
            'is_active' => 'boolean',
            'password' => 'hashed',
        ];
    }

    public function auditLogs(): HasMany
    {
        return $this->hasMany(AuditLog::class);
    }

    public function clinician(): HasOne
    {
        return $this->hasOne(Clinician::class);
    }

    public function scopedClinicianId(): ?int
    {
        if ($this->isSuperAdmin() || $this->hasRole('Administrator')) {
            return null;
        }

        if ($this->hasRole('Doctor')) {
            if ($this->relationLoaded('clinician')) {
                return $this->clinician?->id ?? -1;
            }

            $id = Clinician::where('user_id', $this->id)->value('id');

            return $id !== null ? (int) $id : -1;
        }

        return null;
    }

    public function canAccessClinicianRecord(?int $clinicianId): bool
    {
        $scopedId = $this->scopedClinicianId();

        if ($scopedId === null) {
            return true;
        }

        return $clinicianId !== null && (int) $clinicianId === $scopedId;
    }

    public function scopeActive(Builder $query): void
    {
        $query->where('is_active', true);
    }

    public function isSuperAdmin(): bool
    {
        return $this->hasRole(self::SUPER_ADMIN_ROLE);
    }

    public function initials(): string
    {
        return collect(explode(' ', trim($this->name)))
            ->filter()
            ->take(2)
            ->map(fn (string $part): string => mb_strtoupper(mb_substr($part, 0, 1)))
            ->implode('');
    }
}
