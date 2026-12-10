@can('patients.create')
    <div class="modal fade" id="quickAddPatientModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold">
                        <i class="bi bi-person-plus-fill text-primary me-2"></i>Quick Add Patient
                    </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <form id="quickAddPatientForm" action="{{ route('patients.store') }}" method="POST">
                    @csrf
                    <input type="hidden" name="registration_mode" value="quick">
                    <div class="modal-body">
                        <div class="alert alert-danger py-2 px-3 small d-none mb-3" id="quick-patient-errors"></div>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label small fw-semibold required">Classification</label>
                                <select name="type" class="form-select form-select-sm" required>
                                    <option value="student" selected>Student</option>
                                    <option value="employee">Employee / Staff</option>
                                </select>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold">ID Number (Optional)</label>
                                <input type="text" name="school_id_number" class="form-control form-control-sm" placeholder="e.g. 2026-00123">
                            </div>

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold required">First Name</label>
                                <input type="text" name="first_name" class="form-control form-control-sm" placeholder="First Name" required>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label small fw-semibold required">Last Name</label>
                                <input type="text" name="last_name" class="form-control form-control-sm" placeholder="Last Name" required>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small fw-semibold">Middle Name</label>
                                <input type="text" name="middle_name" class="form-control form-control-sm" placeholder="Optional">
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small fw-semibold required">Gender</label>
                                <select name="gender" class="form-select form-select-sm" required>
                                    <option value="Male">Male</option>
                                    <option value="Female">Female</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label small fw-semibold required">Date of Birth</label>
                                <input type="date" name="date_of_birth" class="form-control form-control-sm" required>
                            </div>

                            <div class="col-12">
                                <label class="form-label small fw-semibold">Phone / Mobile (Optional)</label>
                                <input type="text" name="phone" class="form-control form-control-sm" placeholder="09XX-XXX-XXXX">
                            </div>
                        </div>

                        <div class="small text-muted mt-3">
                            <i class="bi bi-info-circle me-1"></i>Basic info only — you can update full academic, address, and medical history later in Patient Masterlist.
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-light border btn-sm px-3" data-bs-dismiss="modal">Cancel</button>
                        <button type="submit" class="btn btn-primary btn-sm px-3 fw-semibold" id="btn-save-quick-patient">
                            <i class="bi bi-check-lg me-1"></i> Save &amp; Select Patient
                        </button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    @pushOnce('scripts', 'quick-patient-modal-script')
        <script>
            document.addEventListener('DOMContentLoaded', () => {
                const modalEl = document.getElementById('quickAddPatientModal');
                const form = document.getElementById('quickAddPatientForm');
                const errorBox = document.getElementById('quick-patient-errors');
                const submitBtn = document.getElementById('btn-save-quick-patient');
                let targetSelector = '#patient_id';

                if (!modalEl || !form) return;

                modalEl.addEventListener('show.bs.modal', (event) => {
                    const trigger = event.relatedTarget;
                    if (trigger && trigger.dataset.targetSelect) {
                        targetSelector = trigger.dataset.targetSelect;
                    }
                    errorBox?.classList.add('d-none');
                    if (errorBox) errorBox.innerHTML = '';
                });

                form.addEventListener('submit', async (e) => {
                    e.preventDefault();
                    errorBox?.classList.add('d-none');
                    if (submitBtn) {
                        submitBtn.disabled = true;
                        submitBtn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span> Saving...';
                    }

                    try {
                        const res = await fetch(form.action, {
                            method: 'POST',
                            headers: {
                                'Accept': 'application/json',
                                'X-Requested-With': 'XMLHttpRequest',
                            },
                            body: new FormData(form),
                        });

                        const data = await res.json();

                        if (!res.ok) {
                            const msgs = data.errors
                                ? Object.values(data.errors).flat().join('<br>')
                                : (data.message || 'Unable to save patient.');
                            if (errorBox) {
                                errorBox.innerHTML = msgs;
                                errorBox.classList.remove('d-none');
                            }
                            return;
                        }

                        const selectEl = document.querySelector(targetSelector);
                        if (selectEl) {
                            const option = new Option(data.text, data.id, true, true);
                            selectEl.appendChild(option);
                            if (window.jQuery && window.jQuery(selectEl).data('select2')) {
                                window.jQuery(selectEl).val(data.id).trigger('change');
                            } else {
                                selectEl.value = data.id;
                                selectEl.dispatchEvent(new Event('change', { bubbles: true }));
                            }
                        }

                        form.reset();
                        const modalInstance = bootstrap.Modal.getInstance(modalEl);
                        modalInstance?.hide();

                        if (window.toastr) {
                            window.toastr.success(`Patient ${data.full_name} added and selected.`);
                        }
                    } catch (err) {
                        if (errorBox) {
                            errorBox.innerText = 'Network error while saving patient. Please try again.';
                            errorBox.classList.remove('d-none');
                        }
                    } finally {
                        if (submitBtn) {
                            submitBtn.disabled = false;
                            submitBtn.innerHTML = '<i class="bi bi-check-lg me-1"></i> Save &amp; Select Patient';
                        }
                    }
                });
            });
        </script>
    @endPushOnce
@endcan
