<%@ Page Title="My Employment" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyEmployment.aspx.cs" Inherits="BophaKhmer.MyEmployment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb;
        }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #ffffff; display: flex; flex-direction: column; }
        
        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }
        
        .employment-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #0d9488; /* Teal stroke */
            overflow-y: auto;
        }
        .glass-card::-webkit-scrollbar { width: 6px; }
        .glass-card::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        .section-title {
            font-size: 1rem; font-weight: 800; color: #0d9488;
            margin-bottom: 20px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3);
            display: flex; align-items: center; gap: 8px;
        }

        /* Grid Layout */
        .info-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px;
        }
        .info-box {
            background: rgba(255,255,255,0.6); border: 1px solid rgba(147, 197, 253, 0.4);
            border-radius: 14px; padding: 16px; display: flex; flex-direction: column; justify-content: center;
            transition: 0.2s;
        }
        .info-box:hover { background: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        
        .info-label { font-size: 0.7rem; color: #64748b; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 6px; }
        .info-value { font-weight: 800; color: var(--blue-800); font-size: 1rem; word-break: break-word; }

        /* Badge Styling */
        .badge { font-weight: 700; padding: 6px 14px; border-radius: 999px; font-size: 0.8rem; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-warning { background-color: #f59e0b !important; color: #fff; }
        .badge-danger { background-color: #ef4444 !important; color: #fff; }
        .badge-secondary { background-color: #64748b !important; color: #fff; }
        .badge-info { background-color: #0ea5e9 !important; color: #fff; }

        /* Form Styles */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }

        @media (max-width: 992px) {
            .info-grid { grid-template-columns: 1fr 1fr; }
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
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
                <div>
                    <a href="MyProfile.aspx" class="btn btn-outline-secondary rounded-pill px-3 py-2 me-2" style="font-size:0.85rem;">
                        <i class="bi bi-person me-1"></i> View Profile
                    </a>
                    <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#editEmploymentModal">
                        <i class="bi bi-pencil-square me-1"></i> Edit Employment
                    </button>
                </div>
            </div>

            <!-- Employment Info Card -->
            <div class="glass-card">
                <h5 class="section-title"><i class="bi bi-briefcase-fill"></i> Employment Details</h5>
                
                <div class="info-grid">
                    <div class="info-box">
                        <div class="info-label">Position</div>
                        <div class="info-value"><asp:Label ID="lblPosition" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Department</div>
                        <div class="info-value"><asp:Label ID="lblDepartment" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Employment Type</div>
                        <div class="info-value"><asp:Label ID="lblEmpType" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Employment Status</div>
                        <div class="info-value">
                            <span id="badgeStatus" runat="server" class="badge badge-secondary">
                                <asp:Label ID="lblStatus" runat="server" Text="N/A"></asp:Label>
                            </span>
                        </div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Start Date</div>
                        <div class="info-value"><asp:Label ID="lblStartDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">End Date</div>
                        <div class="info-value"><asp:Label ID="lblEndDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Team</div>
                        <div class="info-value"><asp:Label ID="lblTeam" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Work Location</div>
                        <div class="info-value"><asp:Label ID="lblWorkLocation" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <div class="info-label">Contract End Date</div>
                        <div class="info-value"><asp:Label ID="lblContractEndDate" runat="server" Text="N/A"></asp:Label></div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- EDIT EMPLOYMENT MODAL -->
    <div class="modal fade" id="editEmploymentModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, #0d9488, #0f766e); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-briefcase-fill me-2"></i>Edit Employment Details</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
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
                            <label class="form-label">Start Date</label>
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
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" CssClass="btn btn-primary" OnClick="btnUpdate_Click" OnClientClick="return validateDates();" />
                </div>
            </div>
        </div>
    </div>

    <!-- Date Validation Script -->
    <script>
        // @ts-nocheck
        function validateDates() {
            var start = document.getElementById('<%= txtStartDate.ClientID %>').value;
    var end = document.getElementById('<%= txtEndDate.ClientID %>').value;

    if (start && end && new Date(start) > new Date(end)) {
        Swal.fire('Invalid Dates', 'End Date cannot be earlier than Start Date.', 'error');
        return false;
    }
    return true;
}
</script>
</asp:Content>