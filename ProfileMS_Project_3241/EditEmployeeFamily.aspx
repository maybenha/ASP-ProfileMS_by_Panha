<%@ Page Title="Edit Family" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeeFamily.aspx.cs" Inherits="BophaKhmer.EditEmployeeFamily" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root { --glass-bg: rgba(219, 234, 254, 0.40); --glass-border: rgba(147, 197, 253, 0.60); --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15); --glass-blur: blur(14px); --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb; }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #ffffff; display: flex; flex-direction: column; }
        .page-frame { flex: 1; min-height: 0; display: flex; flex-direction: column; background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500); outline-offset: -6px; border-radius: 28px; box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35); padding: 20px; overflow: hidden; }
        .form-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; flex-wrap: wrap; gap: 12px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }
        .glass-card { background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur); border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow); padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column; border-color: #e11d48; overflow-y: auto; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); display: flex; justify-content: space-between; align-items: center; }
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background-color: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background-color: #fff; }
        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-primary { background: linear-gradient(135deg, #e11d48, #be123c); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(225, 29, 72, 0.3); transition: 0.2s; }
        .btn-primary:hover:not(:disabled) { background: linear-gradient(135deg, #be123c, #9f1239); transform: translateY(-1px); }
        .btn-primary:disabled, .btn-primary[disabled] { opacity: 0.5; cursor: not-allowed; box-shadow: none; transform: none; }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }

        .nav-pills .nav-link { border: 1.5px solid rgba(147, 197, 253, 0.5); color: var(--blue-600); font-weight: 600; font-size: 0.85rem; padding: 8px 16px; border-radius: 999px; background: rgba(255,255,255,0.6); margin-right: 4px; margin-bottom: 4px; }
        .nav-pills .nav-link.active { background: linear-gradient(135deg, #e11d48, #be123c); color: #fff; border-color: transparent; box-shadow: 0 4px 12px rgba(225, 29, 72, 0.3); }
        .nav-pills .nav-link:hover { background: #fff; color: var(--blue-800); }

        .btn-add { border: 1.5px dashed var(--blue-500); color: var(--blue-600); border-radius: 999px; font-size: 0.8rem; font-weight: 600; padding: 6px 14px; background: transparent; transition: 0.2s; }
        .btn-add:hover { background: #dbeafe; color: var(--blue-800); }

        .dynamic-row { background: #fff; border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 12px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }

        .emerg-wrap { display: flex; align-items: center; height: 100%; padding-top: 24px; }
        .emerg-wrap input[type="checkbox"] { width: 20px; height: 20px; accent-color: #e11d48; cursor: pointer; }
        .emerg-wrap label { font-size: 0.8rem; font-weight: 600; color: var(--blue-700); margin-left: 8px; cursor: pointer; }

        #uiConfirmModal { z-index: 1080 !important; background: rgba(15, 23, 42, 0.45); backdrop-filter: blur(2px); }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content { border-radius: 24px; border: 2px solid #3b82f6; box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28); padding: 28px 24px 24px; text-align: center; background: #ffffff; }
        .confirm-icon-circle { width: 72px; height: 72px; border-radius: 50%; background: #dbeafe; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; margin: 0 auto 18px; }
        .confirm-icon-circle.is-danger { background: #fee2e2; color: #ef4444; }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel { background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a; font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px; transition: 0.15s; min-width: 115px; }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok { background: #2563eb; border: none; color: #ffffff; font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px; box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px; }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }
        .btn-confirm-ok.is-danger { background: #ef4444; box-shadow: 0 8px 20px rgba(239, 68, 68, 0.35); }
        .btn-confirm-ok.is-danger:hover { background: #dc2626; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="form-layout">
            <div class="page-header">
                <div>
                    <h4 class="page-title">Edit Employee</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">កែប្រែព័ត៌មានបុគ្គលិក</p>
                </div>
                <a href="EmployeeList.aspx" class="btn btn-light rounded-pill px-3 py-2"><i class="bi bi-arrow-left me-1"></i> Back to List</a>
            </div>

            <ul class="nav nav-pills flex-wrap">
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeePersonal.aspx?id=" + Request.QueryString["id"] %>'>Personal</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEmployment.aspx?id=" + Request.QueryString["id"] %>'>Employment</a></li>
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <div class="glass-card">
                <h5 class="section-title">
                    <span>Family Members</span>
                    <button type="button" class="btn-add" onclick="confirmAddFamilyRow()"><i class="bi bi-plus-lg"></i> Add Member</button>
                </h5>

                <div id="existingFamilyContainer">
                    <asp:Repeater ID="rptFamily" runat="server">
                        <ItemTemplate>
                            <div class="dynamic-row" id="fam_<%# Eval("family_id") %>">
                                <button type="button" class="btn-remove" onclick="confirmRemoveFamilyRow('fam_<%# Eval("family_id") %>')"><i class="bi bi-x"></i></button>
                                <input type="hidden" name="fam_id_<%# Eval("family_id") %>" value="<%# Eval("family_id") %>" />
                                <div class="row g-2">
                                    <div class="col-md-3">
                                        <label class="form-label">Relationship <span class="text-danger">*</span></label>
                                        <input type="text" name="fam_rel_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("relationship") %>" />
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                                        <input type="text" name="fam_name_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("full_name") %>" />
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label">DOB <span class="text-danger">*</span></label>
                                        <input type="date" name="fam_dob_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("date_of_birth") != DBNull.Value ? Convert.ToDateTime(Eval("date_of_birth")).ToString("yyyy-MM-dd") : "" %>" />
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label">Status <span class="text-danger">*</span></label>
                                        <select name="fam_status_<%# Eval("family_id") %>" class="form-select">
                                            <option value="Alive" <%# Eval("life_status").ToString() == "Alive" ? "selected" : "" %>>Alive</option>
                                            <option value="Deceased" <%# Eval("life_status").ToString() == "Deceased" ? "selected" : "" %>>Deceased</option>
                                        </select>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="emerg-wrap">
                                            <input type="checkbox" id="fam_emerg_chk_<%# Eval("family_id") %>" name="fam_emerg_<%# Eval("family_id") %>" value="true" <%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "checked" : "" %> />
                                            <label for="fam_emerg_chk_<%# Eval("family_id") %>">Emergency</label>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Phone <span class="text-danger">*</span></label>
                                        <input type="text" name="fam_phone_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("phone_number") != DBNull.Value ? Eval("phone_number") : "" %>" placeholder="e.g. 012 345 678" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Social Contact <span class="text-danger">*</span></label>
                                        <input type="text" name="fam_social_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("social_contact") != DBNull.Value ? Eval("social_contact") : "" %>" placeholder="e.g. @telegram / @facebook" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Address <span class="text-danger">*</span></label>
                                        <input type="text" name="fam_addr_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("current_address") != DBNull.Value ? Eval("current_address") : "" %>" />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div id="newFamilyContainer"></div>

                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Update Family" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return handleUpdateFamily();" />
                </div>
            </div>
        </div>
    </div>

    <!-- REUSABLE CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle" id="uiConfirmIconWrap"></div>
                <h5 class="confirm-title" id="uiConfirmTitle">Confirm Action</h5>
                <p class="confirm-desc" id="uiConfirmDesc">Are you sure you want to proceed?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Confirm</button>
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
let newIndex = 1000;
var initialFormSnapshot = '';
var isUpdateConfirmed = false;
var confirmCallback = null;

var CONFIRM_ICONS = {
    add: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm5 11h-4v4h-2v-4H7v-2h4V7h2v4h4v2z"/></svg>',
    update: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04a1.003 1.003 0 0 0 0-1.42l-2.34-2.34a1.003 1.003 0 0 0-1.42 0l-1.83 1.83 3.75 3.75 1.84-1.82z"/></svg>',
    delete: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>'
};

function showUiConfirm(opts) {
    var iconWrap = document.getElementById('uiConfirmIconWrap');
    var titleEl = document.getElementById('uiConfirmTitle');
    var descEl = document.getElementById('uiConfirmDesc');
    var yesBtn = document.getElementById('uiConfirmYesBtn');

    titleEl.textContent = opts.title || 'Confirm Action';
    descEl.textContent = opts.message || 'Are you sure you want to continue?';
    yesBtn.textContent = opts.confirmText || 'Yes, Confirm';
    iconWrap.innerHTML = CONFIRM_ICONS[opts.iconType] || CONFIRM_ICONS.update;

    iconWrap.classList.toggle('is-danger', !!opts.danger);
    yesBtn.classList.toggle('is-danger', !!opts.danger);

    confirmCallback = typeof opts.onConfirm === 'function' ? opts.onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

function getFormSnapshot() {
    var card = document.querySelector('.glass-card');
    if (!card) return '';
    var parts = [];
    card.querySelectorAll('input, select, textarea').forEach(function (el) {
        if (el.type === 'submit' || el.type === 'button') return;
        var key = el.name || el.id || '';
        if (el.type === 'checkbox' || el.type === 'radio') {
            parts.push(key + '=' + (el.checked ? '1' : '0'));
        } else {
            parts.push(key + '=' + el.value);
        }
    });
    return parts.join('|');
}

function updateSaveButtonState() {
    var btn = document.getElementById('<%= btnSave.ClientID %>');
    if (!btn) return;
    btn.disabled = (getFormSnapshot() === initialFormSnapshot);
}

document.addEventListener('DOMContentLoaded', function () {
    initialFormSnapshot = getFormSnapshot();
    updateSaveButtonState();

    var card = document.querySelector('.glass-card');
    if (card) {
        card.addEventListener('input', updateSaveButtonState);
        card.addEventListener('change', updateSaveButtonState);
    }

    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (confirmCallback) {
            var cb = confirmCallback;
            confirmCallback = null;
            cb();
        }
    });
});

function confirmAddFamilyRow() {
    showUiConfirm({
        title: 'Confirm Add Family Member',
        message: 'Are you sure you want to add a new family member entry?',
        confirmText: 'Yes, Add',
        iconType: 'add',
        danger: false,
        onConfirm: addFamilyRow
    });
}

function addFamilyRow() {
    const i = newIndex++;
    let html = `
        <div class="dynamic-row" id="fam_${i}">
            <button type="button" class="btn-remove" onclick="confirmRemoveFamilyRow('fam_${i}')"><i class="bi bi-x"></i></button>
            <input type="hidden" name="fam_id_${i}" value="${i}" />
            <div class="row g-2">
                <div class="col-md-3"><label class="form-label">Relationship <span class="text-danger">*</span></label><input type="text" name="fam_rel_${i}" class="form-control" placeholder="e.g. Father" /></div>
                <div class="col-md-3"><label class="form-label">Full Name <span class="text-danger">*</span></label><input type="text" name="fam_name_${i}" class="form-control" placeholder="Full Name" /></div>
                <div class="col-md-2"><label class="form-label">DOB <span class="text-danger">*</span></label><input type="date" name="fam_dob_${i}" class="form-control" /></div>
                <div class="col-md-2"><label class="form-label">Status <span class="text-danger">*</span></label><select name="fam_status_${i}" class="form-select"><option value="Alive">Alive</option><option value="Deceased">Deceased</option></select></div>
                <div class="col-md-2">
                    <div class="emerg-wrap">
                        <input type="checkbox" id="fam_emerg_chk_${i}" name="fam_emerg_${i}" value="true" />
                        <label for="fam_emerg_chk_${i}">Emergency</label>
                    </div>
                </div>
                <div class="col-md-4"><label class="form-label">Phone <span class="text-danger">*</span></label><input type="text" name="fam_phone_${i}" class="form-control" placeholder="e.g. 012 345 678" /></div>
                <div class="col-md-4"><label class="form-label">Social Contact <span class="text-danger">*</span></label><input type="text" name="fam_social_${i}" class="form-control" placeholder="e.g. @telegram / @facebook" /></div>
                <div class="col-md-4"><label class="form-label">Address <span class="text-danger">*</span></label><input type="text" name="fam_addr_${i}" class="form-control" placeholder="Current Address" /></div>
            </div>
        </div>`;
    document.getElementById('newFamilyContainer').insertAdjacentHTML('beforeend', html);
    updateSaveButtonState();
}

function confirmRemoveFamilyRow(id) {
    showUiConfirm({
        title: 'Confirm Delete Family Member',
        message: 'Are you sure you want to delete this family member entry?',
        confirmText: 'Yes, Delete',
        iconType: 'delete',
        danger: true,
        onConfirm: function () {
            const el = document.getElementById(id);
            if (el) el.remove();
            updateSaveButtonState();
        }
    });
}

function validateFamilyForm() {
    var rows = document.querySelectorAll('.glass-card .dynamic-row');
    var today = new Date();
    today.setHours(23, 59, 59, 999);

    for (var i = 0; i < rows.length; i++) {
        var row = rows[i];
        var idInput = row.querySelector('input[type="hidden"][name^="fam_id_"]');
        if (!idInput) continue;
        var id = idInput.value;

        var rel = (row.querySelector('[name="fam_rel_' + id + '"]')?.value || '').trim();
        var name = (row.querySelector('[name="fam_name_' + id + '"]')?.value || '').trim();
        var dob = (row.querySelector('[name="fam_dob_' + id + '"]')?.value || '').trim();
        var status = (row.querySelector('[name="fam_status_' + id + '"]')?.value || '').trim();
        var phone = (row.querySelector('[name="fam_phone_' + id + '"]')?.value || '').trim();
        var social = (row.querySelector('[name="fam_social_' + id + '"]')?.value || '').trim();
        var addr = (row.querySelector('[name="fam_addr_' + id + '"]')?.value || '').trim();

        if (!rel || !name || !dob || !status || !phone || !social || !addr) {
            Swal.fire({ icon: 'warning', title: 'All Fields Required', text: 'Please fill in all fields for Family Member #' + (i + 1) + '.', heightAuto: false, scrollbarPadding: false });
            return false;
        }
        if (new Date(dob) > today) {
            Swal.fire({ icon: 'error', title: 'Invalid Date of Birth', text: 'DOB cannot be in the future for Family Member #' + (i + 1) + '.', heightAuto: false, scrollbarPadding: false });
            return false;
        }
    }
    return true;
}

function handleUpdateFamily() {
    if (isUpdateConfirmed) {
        isUpdateConfirmed = false;
        return true;
    }
    if (!validateFamilyForm()) return false;

    showUiConfirm({
        title: 'Confirm Update Family',
        message: "Are you sure you want to update this employee's family records?",
        confirmText: 'Yes, Update',
        iconType: 'update',
        danger: false,
        onConfirm: function () {
            isUpdateConfirmed = true;
            document.getElementById('<%= btnSave.ClientID %>').click();
        }
    });
    return false;
}
</script>
</asp:Content>