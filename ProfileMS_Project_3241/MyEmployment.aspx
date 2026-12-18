<%@ Page Title="My Employment" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyEmployment.aspx.cs" Inherits="BophaKhmer.MyEmployment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-500: #2563eb;
            --blue-200: #93c5fd;
        }

        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }

        .employment-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 14px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; flex-wrap: wrap; gap: 10px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Sample UI 2: Overview Header Card */
        .directory-header-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 14px 20px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
            flex-shrink: 0;
        }
        .directory-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 5px 14px; border-radius: 10px;
            border: 1.5px solid #3b82f6; color: #1d4ed8;
            font-weight: 700; font-size: 0.85rem; background: #fff;
        }
        .verified-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 12px; border-radius: 999px;
            background: #ecfdf5; border: 1px solid #a7f3d0;
            color: #059669; font-weight: 700; font-size: 0.78rem;
        }
        .verified-dot { width: 7px; height: 7px; border-radius: 50%; background: #10b981; display: inline-block; }

        /* Main Directory Card */
        .directory-body-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            padding: 22px;
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow-y: auto;
        }
        .directory-body-card::-webkit-scrollbar { width: 6px; }
        .directory-body-card::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        /* Grid Layout */
        .info-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px;
        }
        .info-box {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 16px;
            padding: 18px;
            display: flex; flex-direction: column; justify-content: center;
            transition: 0.2s;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.02);
        }
        .info-box:hover {
            border-color: #3b82f6;
            box-shadow: 0 6px 18px rgba(37, 99, 235, 0.09);
            transform: translateY(-2px);
        }

        .info-label-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.4px;
            width: fit-content; margin-bottom: 10px;
        }
        .info-value {
            font-weight: 800; color: #0f172a; font-size: 1.04rem; word-break: break-word;
        }

        /* Badge Styling */
        .badge { font-weight: 700; padding: 6px 14px; border-radius: 999px; font-size: 0.8rem; }
        .badge-active { background-color: #dcfce7 !important; color: #15803d !important; border: 1px solid #86efac; }
        .badge-warning { background-color: #fef3c7 !important; color: #b45309 !important; border: 1px solid #fcd34d; }
        .badge-danger { background-color: #fee2e2 !important; color: #dc2626 !important; border: 1px solid #fecaca; }
        .badge-secondary { background-color: #f1f5f9 !important; color: #475569 !important; border: 1px solid #cbd5e1; }
        .badge-info { background-color: #dbeafe !important; color: #1d4ed8 !important; border: 1px solid #93c5fd; }

        /* Buttons */
        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        /* Form Styles */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid #bfdbfe; border-radius: 10px; font-size: 0.85rem; padding: 9px 12px; color: #0f172a; background: #fff; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); }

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
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px;
            transition: 0.15s; min-width: 115px;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }

        @media (max-width: 992px) {
            .info-grid { grid-template-columns: 1fr 1fr; }
        }
        @media (max-width: 576px) {
            .info-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="employment-layout">

            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Employment</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ព័ត៌មានការងាររបស់អ្នក</p>
                </div>
                <asp:PlaceHolder ID="phEditButton" runat="server" Visible="false">
                    <div>
                        <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#editEmploymentModal">
                            <i class="bi bi-pencil-square me-1"></i> Edit Employment
                        </button>
                    </div>
                </asp:PlaceHolder>
            </div>

            <!-- Sample UI 2: Overview Bar -->
            <div class="directory-header-card">
                <span class="directory-pill">
                    <i class="bi bi-briefcase-fill"></i> Employment Details
                </span>
                <span class="verified-pill">
                    <span class="verified-dot"></span> HR Official Record
                </span>
            </div>

            <!-- Employment Info Grid Card -->
            <div class="directory-body-card">
                <div class="info-grid">
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-person-badge"></i> Position</span>
                        <div class="info-value"><asp:Label ID="lblPosition" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-building"></i> Department</span>
                        <div class="info-value"><asp:Label ID="lblDepartment" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-card-checklist"></i> Employment Type</span>
                        <div class="info-value"><asp:Label ID="lblEmpType" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-activity"></i> Employment Status</span>
                        <div class="info-value">
                            <span id="badgeStatus" runat="server" class="badge badge-secondary">
                                <asp:Label ID="lblStatus" runat="server" Text="N/A"></asp:Label>
                            </span>
                        </div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-calendar-check"></i> Start Date</span>
                        <div class="info-value"><asp:Label ID="lblStartDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-calendar-x"></i> End Date</span>
                        <div class="info-value"><asp:Label ID="lblEndDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-people"></i> Team</span>
                        <div class="info-value"><asp:Label ID="lblTeam" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-geo-alt"></i> Work Location</span>
                        <div class="info-value"><asp:Label ID="lblWorkLocation" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-file-earmark-text"></i> Contract End Date</span>
                        <div class="info-value"><asp:Label ID="lblContractEndDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- EDIT EMPLOYMENT MODAL (Admin Only) -->
    <asp:PlaceHolder ID="phEditModal" runat="server" Visible="false">
        <div class="modal fade" id="editEmploymentModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                    <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                        <h5 class="modal-title"><i class="bi bi-briefcase-fill me-2"></i>Edit Employment Details</h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body p-4">
                        <div class="row g-3">
                            <div class="col-md-12">
                                <label class="form-label">Position <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" placeholder="e.g. Software Engineer"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label">Department <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Employment Type</label>
                                <asp:DropDownList ID="ddlEmpType" runat="server" CssClass="form-select">
                                    <asp:ListItem>Full-Time</asp:ListItem>
                                    <asp:ListItem>Part-Time</asp:ListItem>
                                    <asp:ListItem>Contract</asp:ListItem>
                                    <asp:ListItem>Internship</asp:ListItem>
                                    <asp:ListItem>Temporary</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Status</label>
                                <asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="form-select">
                                    <asp:ListItem>Active</asp:ListItem>
                                    <asp:ListItem>Inactive</asp:ListItem>
                                    <asp:ListItem>On Leave</asp:ListItem>
                                    <asp:ListItem>Resigned</asp:ListItem>
                                    <asp:ListItem>Terminated</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Start Date <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">End Date</label>
                                <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Contract End Date</label>
                                <asp:TextBox ID="txtContractEnd" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Team</label>
                                <asp:TextBox ID="txtTeam" runat="server" CssClass="form-control" placeholder="e.g. Alpha Team"></asp:TextBox>
                            </div>
                            <div class="col-md-12">
                                <label class="form-label">Work Location</label>
                                <asp:TextBox ID="txtWorkLocation" runat="server" CssClass="form-control" placeholder="e.g. Phnom Penh"></asp:TextBox>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer px-4 pb-3 border-0">
                        <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmEmploymentUpdate()">
                            <i class="bi bi-check2-circle me-1"></i> Save Changes
                        </button>
                        <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" CssClass="d-none" OnClick="btnUpdate_Click" />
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
                    <h5 class="confirm-title">Confirm Update Employment</h5>
                    <p class="confirm-desc">Are you sure you want to update this employee's employment details?</p>
                    <div class="confirm-actions">
                        <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Update</button>
                    </div>
                </div>
            </div>
        </div>
    </asp:PlaceHolder>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <asp:PlaceHolder ID="phEditScript" runat="server" Visible="false">
        <script>
// @ts-nocheck
function validateDates() {
    var pos = document.getElementById('<%= txtPosition.ClientID %>').value.trim();
    var dept = document.getElementById('<%= ddlDept.ClientID %>').value;
    var start = document.getElementById('<%= txtStartDate.ClientID %>').value;
    var end = document.getElementById('<%= txtEndDate.ClientID %>').value;
    var contractEnd = document.getElementById('<%= txtContractEnd.ClientID %>').value;

    if (!pos || !dept) {
        Swal.fire({ icon: 'error', title: 'Required Fields', text: 'Position and Department are required.', heightAuto: false, scrollbarPadding: false });
        return false;
    }
    if (!start) {
        Swal.fire({ icon: 'error', title: 'Required Field', text: 'Start Date is required.', heightAuto: false, scrollbarPadding: false });
        return false;
    }
    if (start && end && new Date(start) > new Date(end)) {
        Swal.fire({ icon: 'error', title: 'Invalid Dates', text: 'End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
        return false;
    }
    if (start && contractEnd && new Date(start) > new Date(contractEnd)) {
        Swal.fire({ icon: 'error', title: 'Invalid Dates', text: 'Contract End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
        return false;
    }
    return true;
}

function validateAndConfirmEmploymentUpdate() {
    if (!validateDates()) return;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

document.addEventListener('DOMContentLoaded', function () {
    var yesBtn = document.getElementById('uiConfirmYesBtn');
    if (yesBtn) {
        yesBtn.addEventListener('click', function () {
            bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
            document.getElementById('<%= btnUpdate.ClientID %>').click();
        });
    }
});
</script>
    </asp:PlaceHolder>
</asp:Content>