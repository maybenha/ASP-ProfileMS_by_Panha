<%@ Page Title="Edit Skills" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeeSkills.aspx.cs" Inherits="BophaKhmer.EditEmployeeSkills" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb; --blue-100: #dbeafe;
        }
        .page-frame { flex: 1; min-height: 0; display: flex; flex-direction: column; background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500); outline-offset: -6px; border-radius: 28px; box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35); padding: 20px; overflow: hidden; }
        .form-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 18px; }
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
        .btn-add:hover { background: var(--blue-100); color: var(--blue-800); }

        .dynamic-row { background: #fff; border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 14px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }

        .cert-divider { border-top: 1px dashed rgba(147, 197, 253, 0.6); margin: 12px 0 10px; padding-top: 10px; }
        .cert-preview { display: inline-flex; align-items: center; gap: 8px; margin-top: 6px; font-size: 0.78rem; }
        .cert-thumb { width: 34px; height: 34px; object-fit: cover; border-radius: 6px; border: 1px solid #cbd5e1; cursor: pointer; transition: 0.2s; }
        .cert-thumb:hover { transform: scale(1.08); border-color: var(--blue-500); }
        .btn-view-cert { background: #eff6ff; color: #1d4ed8; border: 1px solid #bfdbfe; border-radius: 999px; font-size: 0.75rem; font-weight: 600; padding: 3px 10px; cursor: pointer; transition: 0.2s; }
        .btn-view-cert:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        .cert-modal .modal-content { border-radius: 20px; border: 2px solid #93c5fd; overflow: hidden; }
        .cert-modal .modal-header { background: linear-gradient(135deg, #1e3a8a, #2563eb); color: #fff; display: flex; align-items: center; justify-content: space-between; }
        .cert-modal-body { background: #0f172a; display: flex; align-items: center; justify-content: center; padding: 16px; min-height: 360px; }
        .cert-modal-img { max-width: 100%; max-height: 70vh; object-fit: contain; border-radius: 10px; box-shadow: 0 8px 30px rgba(0,0,0,0.45); }
        .btn-fullscreen-toggle { background: rgba(255,255,255,0.16); color: #fff; border: 1px solid rgba(255,255,255,0.35); border-radius: 8px; font-size: 0.8rem; font-weight: 600; padding: 5px 12px; transition: 0.2s; }
        .btn-fullscreen-toggle:hover { background: rgba(255,255,255,0.28); color: #fff; }

        #certModalBox:fullscreen { width: 100vw; height: 100vh; border-radius: 0; border: none; display: flex; flex-direction: column; background: #0b1120; }
        #certModalBox:fullscreen .cert-modal-body { flex: 1; height: 100%; padding: 20px; }
        #certModalBox:fullscreen .cert-modal-img { max-height: calc(100vh - 100px); max-width: 96vw; }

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
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <div class="glass-card">
                <h5 class="section-title">
                    <span>Skills &amp; Certificates</span>
                    <button type="button" class="btn-add" onclick="confirmAddSkillRow()"><i class="bi bi-plus-lg"></i> Add Skill</button>
                </h5>

                <div id="existingSkillContainer">
                    <asp:Repeater ID="rptSkill" runat="server">
                        <ItemTemplate>
                            <div class="dynamic-row" id="skill_<%# Eval("skill_id") %>">
                                <button type="button" class="btn-remove" onclick="confirmRemoveSkillRow('skill_<%# Eval("skill_id") %>')"><i class="bi bi-x"></i></button>
                                <input type="hidden" name="skill_id_<%# Eval("skill_id") %>" value="<%# Eval("skill_id") %>" />
                                <input type="hidden" name="skill_cert_existing_<%# Eval("skill_id") %>" value='<%# HttpUtility.HtmlAttributeEncode(Eval("certificate_image_path")?.ToString() ?? "") %>' />

                                <div class="row g-2">
                                    <div class="col-md-5">
                                        <label class="form-label">Skill Name <span class="text-danger">*</span></label>
                                        <input type="text" name="skill_name_<%# Eval("skill_id") %>" class="form-control" value='<%# HttpUtility.HtmlAttributeEncode(Eval("skill_name")?.ToString() ?? "") %>' />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Proficiency <span class="text-danger">*</span></label>
                                        <select name="skill_level_<%# Eval("skill_id") %>" class="form-select">
                                            <option value="">Proficiency</option>
                                            <option value="Beginner" <%# Eval("proficiency_level")?.ToString() == "Beginner" ? "selected" : "" %>>Beginner</option>
                                            <option value="Intermediate" <%# Eval("proficiency_level")?.ToString() == "Intermediate" ? "selected" : "" %>>Intermediate</option>
                                            <option value="Advanced" <%# Eval("proficiency_level")?.ToString() == "Advanced" ? "selected" : "" %>>Advanced</option>
                                            <option value="Expert" <%# Eval("proficiency_level")?.ToString() == "Expert" ? "selected" : "" %>>Expert</option>
                                        </select>
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label">Years Exp. <span class="text-danger">*</span></label>
                                        <input type="number" min="0" name="skill_years_<%# Eval("skill_id") %>" class="form-control" value="<%# Eval("years_of_experience") %>" />
                                    </div>
                                </div>

                                <div class="row g-2 cert-divider">
                                    <div class="col-md-5">
                                        <label class="form-label">Certificate Name <span class="text-danger">*</span></label>
                                        <input type="text" name="skill_cert_name_<%# Eval("skill_id") %>" class="form-control" placeholder="e.g. AWS Certified Developer" value='<%# HttpUtility.HtmlAttributeEncode(Eval("certificate_name")?.ToString() ?? "") %>' />
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label">Issued Date <span class="text-danger">*</span></label>
                                        <input type="date" name="skill_cert_date_<%# Eval("skill_id") %>" class="form-control" value='<%# FormatDate(Eval("certificate_issued_date")) %>' />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Certificate Image <span class="text-danger">*</span></label>
                                        <input type="file" name="skill_cert_img_<%# Eval("skill_id") %>" class="form-control" accept=".jpg,.jpeg,.png,.gif,.webp" />
                                        <asp:PlaceHolder ID="phCertPreview" runat="server" Visible='<%# !string.IsNullOrEmpty(Eval("certificate_image_path")?.ToString()) %>'>
                                            <div class="cert-preview">
                                                <img src='<%# GetCertUrl(Eval("certificate_image_path")) %>'
                                                     class="cert-thumb"
                                                     alt="Certificate"
                                                     data-cert-url='<%# HttpUtility.HtmlAttributeEncode(GetCertUrl(Eval("certificate_image_path"))) %>'
                                                     data-cert-title='<%# HttpUtility.HtmlAttributeEncode(!string.IsNullOrEmpty(Eval("certificate_name")?.ToString()) ? Eval("certificate_name").ToString() : Eval("skill_name")?.ToString() ?? "Certificate") %>'
                                                     onclick="openCertModal(this)"
                                                     onerror="this.style.display='none';" />
                                                <button type="button"
                                                        class="btn-view-cert"
                                                        data-cert-url='<%# HttpUtility.HtmlAttributeEncode(GetCertUrl(Eval("certificate_image_path"))) %>'
                                                        data-cert-title='<%# HttpUtility.HtmlAttributeEncode(!string.IsNullOrEmpty(Eval("certificate_name")?.ToString()) ? Eval("certificate_name").ToString() : Eval("skill_name")?.ToString() ?? "Certificate") %>'
                                                        onclick="openCertModal(this)">
                                                    <i class="bi bi-eye me-1"></i>View Certificate
                                                </button>
                                            </div>
                                        </asp:PlaceHolder>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div id="newSkillContainer"></div>

                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Update Skills" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return handleUpdateSkills();" />
                </div>
            </div>
        </div>
    </div>

    <!-- CERTIFICATE POPUP MODAL -->
    <div class="modal fade cert-modal" id="certViewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content" id="certModalBox">
                <div class="modal-header">
                    <h5 class="modal-title mb-0" id="certModalTitle">
                        <i class="bi bi-award-fill me-2"></i>Certificate Preview
                    </h5>
                    <div class="d-flex align-items-center gap-2">
                        <button type="button" class="btn-fullscreen-toggle" id="btnCertFullscreen" onclick="toggleCertFullscreen()">
                            <i class="bi bi-arrows-fullscreen me-1"></i>Full Screen
                        </button>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                </div>
                <div class="modal-body cert-modal-body">
                    <img id="certModalImg" src="" alt="Certificate Preview" class="cert-modal-img" />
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
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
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
        if (el.type === 'file') {
            parts.push(key + '=' + (el.files && el.files.length > 0 ? el.files[0].name + ':' + el.files[0].size : ''));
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

function confirmAddSkillRow() {
    showUiConfirm({
        title: 'Confirm Add Skill',
        message: 'Are you sure you want to add a new skill entry?',
        confirmText: 'Yes, Add',
        iconType: 'add',
        danger: false,
        onConfirm: addSkillRow
    });
}

function addSkillRow() {
    let html = `
        <div class="dynamic-row" id="skill_${newIndex}">
            <button type="button" class="btn-remove" onclick="confirmRemoveSkillRow('skill_${newIndex}')"><i class="bi bi-x"></i></button>
            <input type="hidden" name="skill_id_${newIndex}" value="${newIndex}" />
            <input type="hidden" name="skill_cert_existing_${newIndex}" value="" />
            <div class="row g-2">
                <div class="col-md-5"><label class="form-label">Skill Name <span class="text-danger">*</span></label><input type="text" name="skill_name_${newIndex}" class="form-control" placeholder="Skill Name" /></div>
                <div class="col-md-4"><label class="form-label">Proficiency <span class="text-danger">*</span></label><select name="skill_level_${newIndex}" class="form-select"><option value="">Proficiency</option><option value="Beginner">Beginner</option><option value="Intermediate">Intermediate</option><option value="Advanced">Advanced</option><option value="Expert">Expert</option></select></div>
                <div class="col-md-3"><label class="form-label">Years Exp. <span class="text-danger">*</span></label><input type="number" min="0" name="skill_years_${newIndex}" class="form-control" placeholder="Years" /></div>
            </div>
            <div class="row g-2 cert-divider">
                <div class="col-md-5"><label class="form-label">Certificate Name <span class="text-danger">*</span></label><input type="text" name="skill_cert_name_${newIndex}" class="form-control" placeholder="e.g. AWS Certified Developer" /></div>
                <div class="col-md-3"><label class="form-label">Issued Date <span class="text-danger">*</span></label><input type="date" name="skill_cert_date_${newIndex}" class="form-control" /></div>
                <div class="col-md-4"><label class="form-label">Certificate Image <span class="text-danger">*</span></label><input type="file" name="skill_cert_img_${newIndex}" class="form-control" accept=".jpg,.jpeg,.png,.gif,.webp" /></div>
            </div>
        </div>`;
    document.getElementById('newSkillContainer').insertAdjacentHTML('beforeend', html);
    newIndex++;
    updateSaveButtonState();
}

function confirmRemoveSkillRow(id) {
    showUiConfirm({
        title: 'Confirm Delete Skill',
        message: 'Are you sure you want to delete this skill entry?',
        confirmText: 'Yes, Delete',
        iconType: 'delete',
        danger: true,
        onConfirm: function () {
            var el = document.getElementById(id);
            if (el) el.remove();
            updateSaveButtonState();
        }
    });
}

function isValidCertImageFile(fileInput) {
    if (!fileInput || !fileInput.files || fileInput.files.length === 0) return true;
    var file = fileInput.files[0];
    var name = file.name.toLowerCase();
    var allowed = ['.jpg', '.jpeg', '.png', '.gif', '.webp'];
    var ok = allowed.some(function (ext) { return name.endsWith(ext); });
    if (!ok || (file.type && (file.type.startsWith('audio/') || file.type.startsWith('video/')))) {
        fileInput.value = '';
        updateSaveButtonState();
        Swal.fire({ icon: 'error', title: 'Invalid File Type', text: 'Only image files (JPG, JPEG, PNG, GIF, WEBP) are allowed for certificates.', heightAuto: false, scrollbarPadding: false });
        return false;
    }
    return true;
}

function validateSkillsForm() {
    var rows = document.querySelectorAll('.glass-card .dynamic-row');
    for (var i = 0; i < rows.length; i++) {
        var row = rows[i];
        var idInput = row.querySelector('input[type="hidden"][name^="skill_id_"]');
        if (!idInput) continue;
        var id = idInput.value;

        var name = (row.querySelector('[name="skill_name_' + id + '"]')?.value || '').trim();
        var level = (row.querySelector('[name="skill_level_' + id + '"]')?.value || '').trim();
        var years = (row.querySelector('[name="skill_years_' + id + '"]')?.value || '').trim();
        var certName = (row.querySelector('[name="skill_cert_name_' + id + '"]')?.value || '').trim();
        var certDate = (row.querySelector('[name="skill_cert_date_' + id + '"]')?.value || '').trim();
        var certExisting = (row.querySelector('[name="skill_cert_existing_' + id + '"]')?.value || '').trim();
        var certFileEl = row.querySelector('[name="skill_cert_img_' + id + '"]');

        if (!isValidCertImageFile(certFileEl)) return false;
        var hasNewImg = certFileEl && certFileEl.files && certFileEl.files.length > 0;

        if (!name || !level || years === '' || !certName || !certDate) {
            Swal.fire({ icon: 'warning', title: 'All Fields Required', text: 'Please fill in all fields for Skill #' + (i + 1) + '.', heightAuto: false, scrollbarPadding: false });
            return false;
        }
        if (parseInt(years, 10) < 0) {
            Swal.fire({ icon: 'error', title: 'Invalid Years', text: 'Years of experience cannot be negative in Skill #' + (i + 1) + '.', heightAuto: false, scrollbarPadding: false });
            return false;
        }
        if (!certExisting && !hasNewImg) {
            Swal.fire({ icon: 'warning', title: 'Certificate Image Required', text: 'Please upload a certificate image for Skill #' + (i + 1) + '.', heightAuto: false, scrollbarPadding: false });
            return false;
        }
    }
    return true;
}

function handleUpdateSkills() {
    if (isUpdateConfirmed) {
        isUpdateConfirmed = false;
        return true;
    }
    if (!validateSkillsForm()) return false;

    showUiConfirm({
        title: 'Confirm Update Skills',
        message: "Are you sure you want to update this employee's skills & certificates?",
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

function openCertModal(triggerEl) {
    var url = triggerEl.getAttribute('data-cert-url');
    var title = triggerEl.getAttribute('data-cert-title') || 'Certificate Preview';
    if (!url) return;

    document.getElementById('certModalImg').src = url;
    document.getElementById('certModalTitle').innerHTML = '<i class="bi bi-award-fill me-2"></i>' + escapeHtml(title);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('certViewModal')).show();
}

function toggleCertFullscreen() {
    var box = document.getElementById('certModalBox');
    if (!document.fullscreenElement) {
        if (box.requestFullscreen) box.requestFullscreen();
        else if (box.webkitRequestFullscreen) box.webkitRequestFullscreen();
    } else {
        if (document.exitFullscreen) document.exitFullscreen();
        else if (document.webkitExitFullscreen) document.webkitExitFullscreen();
    }
}

document.addEventListener('fullscreenchange', updateFullscreenButton);
document.addEventListener('webkitfullscreenchange', updateFullscreenButton);

function updateFullscreenButton() {
    var btn = document.getElementById('btnCertFullscreen');
    if (!btn) return;
    if (document.fullscreenElement || document.webkitFullscreenElement) {
        btn.innerHTML = '<i class="bi bi-fullscreen-exit me-1"></i>Exit Full Screen';
    } else {
        btn.innerHTML = '<i class="bi bi-arrows-fullscreen me-1"></i>Full Screen';
    }
}

document.addEventListener('DOMContentLoaded', function () {
    initialFormSnapshot = getFormSnapshot();
    updateSaveButtonState();

    var card = document.querySelector('.glass-card');
    if (card) {
        card.addEventListener('input', updateSaveButtonState);
        card.addEventListener('change', function (e) {
            if (e.target && e.target.type === 'file') {
                isValidCertImageFile(e.target);
            }
            updateSaveButtonState();
        });
    }

    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (confirmCallback) {
            var cb = confirmCallback;
            confirmCallback = null;
            cb();
        }
    });

    var certModalEl = document.getElementById('certViewModal');
    if (certModalEl) {
        certModalEl.addEventListener('hidden.bs.modal', function () {
            if (document.fullscreenElement && document.exitFullscreen) {
                document.exitFullscreen();
            }
            document.getElementById('certModalImg').src = '';
        });
    }
});

function escapeHtml(text) {
    var div = document.createElement('div');
    div.textContent = text;
    return div.innerHTML;
}
</script>
</asp:Content>