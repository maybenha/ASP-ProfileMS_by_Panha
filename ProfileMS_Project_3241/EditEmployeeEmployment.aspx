<%@ Page Title="Edit Employment" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeeEmployment.aspx.cs" Inherits="BophaKhmer.EditEmployeeEmployment" %>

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
        .glass-card { background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur); border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow); padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column; border-color: #0d9488; overflow-y: auto; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); }
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background-color: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background-color: #fff; }
        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-primary { background: linear-gradient(135deg, #0d9488, #0f766e); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(13, 148, 136, 0.3); transition: 0.2s; }
        .btn-primary:hover:not(:disabled) { background: linear-gradient(135deg, #0f766e, #115e59); transform: translateY(-1px); }
        .btn-primary:disabled, .btn-primary[disabled] { opacity: 0.5; cursor: not-allowed; box-shadow: none; transform: none; }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }

        .nav-pills .nav-link { border: 1.5px solid rgba(147, 197, 253, 0.5); color: var(--blue-600); font-weight: 600; font-size: 0.85rem; padding: 8px 16px; border-radius: 999px; background: rgba(255,255,255,0.6); margin-right: 4px; margin-bottom: 4px; }
        .nav-pills .nav-link.active { background: linear-gradient(135deg, #0d9488, #0f766e); color: #fff; border-color: transparent; box-shadow: 0 4px 12px rgba(13, 148, 136, 0.3); }
        .nav-pills .nav-link:hover { background: #fff; color: var(--blue-800); }

        #uiConfirmModal { z-index: 1080 !important; background: rgba(15, 23, 42, 0.45); backdrop-filter: blur(2px); }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content { border-radius: 24px; border: 2px solid #3b82f6; box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28); padding: 28px 24px 24px; text-align: center; background: #ffffff; }
        .confirm-icon-circle { width: 72px; height: 72px; border-radius: 50%; background: #dbeafe; color: #2563eb; display: inline-flex; align-items: center; justify-content: center; margin: 0 auto 18px; }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel { background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a; font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px; transition: 0.15s; min-width: 115px; }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok { background: #2563eb; border: none; color: #ffffff; font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px; box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px; }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }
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
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeeEmployment.aspx?id=" + Request.QueryString["id"] %>'>Employment</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <div class="glass-card">
                <h5 class="section-title">Employment Details</h5>
                <div class="row g-3">
                    <div class="col-md-6"><label class="form-label">Position <span class="text-danger">*</span></label><asp:TextBox ID="txtPosition" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-6"><label class="form-label">Department <span class="text-danger">*</span></label><asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"></asp:DropDownList></div>
                    <div class="col-md-4"><label class="form-label">Employment Type <span class="text-danger">*</span></label><asp:DropDownList ID="ddlEmpType" runat="server" CssClass="form-select"><asp:ListItem>Full-Time</asp:ListItem><asp:ListItem>Part-Time</asp:ListItem><asp:ListItem>Contract</asp:ListItem><asp:ListItem>Internship</asp:ListItem><asp:ListItem>Temporary</asp:ListItem></asp:DropDownList></div>
                    <div class="col-md-4"><label class="form-label">Status <span class="text-danger">*</span></label><asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="form-select"><asp:ListItem>Active</asp:ListItem><asp:ListItem>Inactive</asp:ListItem><asp:ListItem>On Leave</asp:ListItem><asp:ListItem>Resigned</asp:ListItem><asp:ListItem>Terminated</asp:ListItem></asp:DropDownList></div>
                    <div class="col-md-4"><label class="form-label">Start Date <span class="text-danger">*</span></label><asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">End Date <span class="text-danger">*</span></label><asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Contract End Date <span class="text-danger">*</span></label><asp:TextBox ID="txtContractEnd" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Team <span class="text-danger">*</span></label><asp:TextBox ID="txtTeam" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-12"><label class="form-label">Work Location <span class="text-danger">*</span></label><asp:TextBox ID="txtWorkLocation" runat="server" CssClass="form-control"></asp:TextBox></div>
                </div>
                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Update Employment" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return handleUpdateEmployment();" />
                </div>
            </div>
        </div>
    </div>

    <!-- CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04a1.003 1.003 0 0 0 0-1.42l-2.34-2.34a1.003 1.003 0 0 0-1.42 0l-1.83 1.83 3.75 3.75 1.84-1.82z"/>
                    </svg>
                </div>
                <h5 class="confirm-title">Confirm Update Employment</h5>
                <p class="confirm-desc">Are you sure you want to update this employee's employment details?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Update</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
var initialFormSnapshot = '';
var isUpdateConfirmed = false;

function getFormSnapshot() {
    var card = document.querySelector('.glass-card');
    if (!card) return '';
    var parts = [];
    card.querySelectorAll('input, select, textarea').forEach(function (el) {
        if (el.type === 'submit' || el.type === 'button') return;
        var key = el.name || el.id || '';
        parts.push(key + '=' + el.value);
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
        isUpdateConfirmed = true;
        document.getElementById('<%= btnSave.ClientID %>').click();
    });
});

function validateEmploymentForm() {
    var pos = document.getElementById('<%= txtPosition.ClientID %>').value.trim();
    var dept = document.getElementById('<%= ddlDept.ClientID %>').value;
    var empType = document.getElementById('<%= ddlEmpType.ClientID %>').value;
    var status = document.getElementById('<%= ddlEmpStatus.ClientID %>').value;
    var start = document.getElementById('<%= txtStartDate.ClientID %>').value;
    var end = document.getElementById('<%= txtEndDate.ClientID %>').value;
    var contractEnd = document.getElementById('<%= txtContractEnd.ClientID %>').value;
    var team = document.getElementById('<%= txtTeam.ClientID %>').value.trim();
    var loc = document.getElementById('<%= txtWorkLocation.ClientID %>').value.trim();

    if (!pos || !dept || !empType || !status || !start || !end || !contractEnd || !team || !loc) {
        Swal.fire({ icon: 'warning', title: 'All Fields Required', text: 'Please fill in all employment fields.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    if (new Date(start) > new Date(end)) {
        Swal.fire({ icon: 'error', title: 'Invalid Dates', text: 'End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    if (new Date(start) > new Date(contractEnd)) {
        Swal.fire({ icon: 'error', title: 'Invalid Contract End Date', text: 'Contract End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    return true;
}

function handleUpdateEmployment() {
    if (isUpdateConfirmed) {
        isUpdateConfirmed = false;
        return true;
    }
    if (!validateEmploymentForm()) return false;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
    return false;
}
</script>
</asp:Content>