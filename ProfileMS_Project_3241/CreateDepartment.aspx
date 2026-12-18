<%@ Page Title="Create Department" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CreateDepartment.aspx.cs" Inherits="BophaKhmer.CreateDepartment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-500: #2563eb;
        }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #f8fafc; display: flex; flex-direction: column; }

        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow-y: auto;
        }

        .form-layout {
            display: flex; flex-direction: column;
            min-height: 100%; align-items: center; justify-content: center;
            gap: 14px;
        }
        .page-header {
            display: flex; justify-content: space-between; align-items: center;
            flex-shrink: 0; width: 100%; max-width: 780px;
        }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Sample UI 2: Clean White Card with Blue Border */
        .directory-form-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 20px;
            box-shadow: 0 8px 28px rgba(37, 99, 235, 0.08);
            padding: 26px 28px;
            width: 100%;
            max-width: 780px;
        }
        .card-top-row {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 20px; padding-bottom: 14px; border-bottom: 1.5px solid #e2e8f0;
            flex-wrap: wrap; gap: 10px;
        }
        .directory-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 5px 14px; border-radius: 10px;
            border: 1.5px solid #3b82f6; color: #1d4ed8;
            font-weight: 700; font-size: 0.85rem; background: #fff;
        }
        .realtime-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 12px; border-radius: 999px;
            background: #ecfdf5; border: 1px solid #a7f3d0;
            color: #059669; font-weight: 700; font-size: 0.78rem;
        }
        .realtime-dot { width: 7px; height: 7px; border-radius: 50%; background: #10b981; display: inline-block; }

        .form-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.4px; margin-bottom: 6px;
        }
        .form-control {
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background: #ffffff;
            color: #0f172a;
            transition: 0.2s;
        }
        .form-control:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14);
            background: #fff;
        }
        .form-control.is-invalid {
            border-color: #ef4444 !important;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.14) !important;
        }
        .dup-error-msg {
            display: block;
            margin-top: 5px;
            font-size: 0.76rem;
            font-weight: 600;
            color: #ef4444;
        }

        /* Buttons */
        .btn-back-ui {
            display: inline-flex; align-items: center; gap: 6px;
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.85rem; padding: 8px 16px;
            border-radius: 10px; text-decoration: none; transition: 0.15s;
        }
        .btn-back-ui:hover { background: #f8fafc; border-color: #94a3b8; color: #0f172a; }

        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px;
            transition: 0.15s; text-decoration: none; display: inline-flex; align-items: center; justify-content: center;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; color: #0f172a; }

        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; color: #ffffff; transform: translateY(-1px); }

        /* Sample UI 1: Confirm Popup Modal */
        #uiConfirmModal {
            z-index: 1080 !important;
            background: rgba(15, 23, 42, 0.45);
            backdrop-filter: blur(2px);
        }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content {
            border-radius: 24px;
            border: 2px solid #3b82f6;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28);
            padding: 28px 24px 24px;
            text-align: center;
            background: #ffffff;
        }
        .confirm-icon-circle {
            width: 72px; height: 72px; border-radius: 50%;
            background: #dbeafe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center;
            margin: 0 auto 18px;
        }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .directory-form-card { padding: 20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="form-layout">

            <div class="page-header">
                <div>
                    <h4 class="page-title">Create New Department</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">បង្កើតដេប៉ាតឺម៉ង់ថ្មី</p>
                </div>
                <a href="DepartmentList.aspx" class="btn-back-ui">
                    <i class="bi bi-arrow-left"></i> Back
                </a>
            </div>

            <div class="directory-form-card">
                <div class="card-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-diagram-3-fill"></i> Department Information
                    </span>
                    <span class="realtime-pill">
                        <span class="realtime-dot"></span> Real-Time Duplicate Check
                    </span>
                </div>

                <div class="row g-3">
                    <!-- Department Code -->
                    <div class="col-md-4">
                        <span class="form-label-pill">Code <span class="text-danger">*</span></span>
                        <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" placeholder="e.g. HR" autocomplete="off"></asp:TextBox>
                        <small id="errDupCode" class="dup-error-msg d-none">
                            <i class="bi bi-exclamation-circle-fill me-1"></i>This department code already exists.
                        </small>
                    </div>

                    <!-- Department Name -->
                    <div class="col-md-8">
                        <span class="form-label-pill">Department Name <span class="text-danger">*</span></span>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Human Resources" autocomplete="off"></asp:TextBox>
                        <small id="errDupName" class="dup-error-msg d-none">
                            <i class="bi bi-exclamation-circle-fill me-1"></i>This department name already exists.
                        </small>
                    </div>

                    <!-- Description -->
                    <div class="col-md-12">
                        <span class="form-label-pill">Description <span class="text-muted fw-normal text-lowercase">(Optional)</span></span>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Brief description about this department..."></asp:TextBox>
                    </div>
                </div>

                <!-- Footer Buttons -->
                <div class="d-flex justify-content-between align-items-center mt-4 pt-2 border-top">
                    <a href="DepartmentList.aspx" class="btn-confirm-cancel">Cancel</a>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmDepartment()">
                        <i class="bi bi-check2-circle me-1"></i> Save Department
                    </button>
                    <asp:Button ID="btnSave" runat="server" Text="Save Department" CssClass="d-none" OnClick="btnSave_Click" />
                </div>
            </div>

        </div>
    </div>

    <!-- SAMPLE UI 1: CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/>
                    </svg>
                </div>
                <h5 class="confirm-title">Confirm Save Department</h5>
                <p class="confirm-desc" id="uiConfirmDesc">Are you sure you want to create this department?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Save</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
let dupState = { codeExists: false, nameExists: false };
let dupTimer = null;

function checkDepartmentDuplicates() {
    const codeEl = document.getElementById('<%= txtCode.ClientID %>');
    const nameEl = document.getElementById('<%= txtName.ClientID %>');
    const errCode = document.getElementById('errDupCode');
    const errName = document.getElementById('errDupName');

    const code = codeEl ? codeEl.value.trim() : '';
    const name = nameEl ? nameEl.value.trim() : '';

    if (!code && !name) {
        dupState = { codeExists: false, nameExists: false };
        if (codeEl) codeEl.classList.remove('is-invalid');
        if (nameEl) nameEl.classList.remove('is-invalid');
        if (errCode) errCode.classList.add('d-none');
        if (errName) errName.classList.add('d-none');
        return Promise.resolve(dupState);
    }

    return fetch('DepartmentList.aspx?checkDup=1&code=' + encodeURIComponent(code) + '&name=' + encodeURIComponent(name), {
        credentials: 'same-origin'
    })
    .then(r => r.json())
    .then(data => {
        dupState.codeExists = !!data.codeExists;
        dupState.nameExists = !!data.nameExists;

        if (codeEl && errCode) {
            codeEl.classList.toggle('is-invalid', dupState.codeExists);
            errCode.classList.toggle('d-none', !dupState.codeExists);
        }
        if (nameEl && errName) {
            nameEl.classList.toggle('is-invalid', dupState.nameExists);
            errName.classList.toggle('d-none', !dupState.nameExists);
        }
        return dupState;
    })
    .catch(() => dupState);
}

document.addEventListener('DOMContentLoaded', function () {
    const codeEl = document.getElementById('<%= txtCode.ClientID %>');
    const nameEl = document.getElementById('<%= txtName.ClientID %>');

    [codeEl, nameEl].forEach(el => {
        if (!el) return;
        el.addEventListener('input', function () {
            clearTimeout(dupTimer);
            dupTimer = setTimeout(checkDepartmentDuplicates, 220);
        });
        el.addEventListener('blur', checkDepartmentDuplicates);
    });

    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        document.getElementById('<%= btnSave.ClientID %>').click();
    });
});

async function validateAndConfirmDepartment() {
    const code = document.getElementById('<%= txtCode.ClientID %>').value.trim();
    const name = document.getElementById('<%= txtName.ClientID %>').value.trim();

    if (!code || !name) {
        Swal.fire({
            icon: 'warning',
            title: 'Required Fields',
            text: 'Department Code and Department Name are required.',
            heightAuto: false,
            scrollbarPadding: false
        });
        return;
    }

    const state = await checkDepartmentDuplicates();
    if (state.codeExists || state.nameExists) {
        const msg = (state.codeExists && state.nameExists)
            ? 'Both Department Code and Department Name already exist.'
            : (state.codeExists ? 'Department Code "' + code + '" already exists.' : 'Department Name "' + name + '" already exists.');

        Swal.fire({
            icon: 'warning',
            title: 'Duplicate Department',
            text: msg,
            heightAuto: false,
            scrollbarPadding: false
        });
        return;
    }

    document.getElementById('uiConfirmDesc').textContent =
        'Are you sure you want to create department "' + name + '" (' + code + ')?';
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}
</script>
</asp:Content>