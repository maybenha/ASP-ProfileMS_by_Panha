<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="BophaKhmer.MyProfile" %>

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
        
        .profile-layout { display: flex; flex-direction: column; height: 100%; gap: 16px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Cards */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; display: flex; flex-direction: column; min-height: 0;
        }
        
        /* Profile Header (Top Card) */
        .profile-header-card {
            border-color: #4f46e5; padding: 16px 20px; flex-shrink: 0;
        }
        .profile-header {
            display: flex; align-items: center; gap: 20px;
        }
        .profile-pic {
            width: 90px; height: 90px; border-radius: 50%; object-fit: cover;
            border: 3px solid #fff; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2);
        }

        /* View Mode Grid */
        .info-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px;
        }
        .info-box {
            background: rgba(255,255,255,0.6); border: 1px solid rgba(147, 197, 253, 0.4);
            border-radius: 12px; padding: 14px; display: flex; flex-direction: column; justify-content: center;
        }
        .info-label { font-size: 0.7rem; color: #64748b; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .info-value { font-weight: 700; color: var(--blue-800); font-size: 0.95rem; word-break: break-word; }

        /* Form Elements (Inside Modal) */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; }
        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px;
            font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8);
            color: var(--blue-800); transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff;
        }

        /* Buttons */
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.85rem; padding: 8px 20px;
            border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.85rem; padding: 8px 20px; border-radius: 10px; color: #475569; }
        .btn-light:hover { background: #f8fafc; }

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
        <div class="profile-layout">
            
            <!-- Top Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Profile</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ព័ត៌មានផ្ទាល់ខ្លួនរបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#editProfileModal">
                    <i class="bi bi-pencil-square me-1"></i> Edit Profile
                </button>
            </div>

            <!-- Profile Header Card -->
            <div class="glass-card profile-header-card">
                <div class="profile-header">
                    <img id="imgProfile" runat="server" class="profile-pic" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" />
                    <div>
                        <h4 class="fw-bold mb-1" style="color:var(--blue-800);"><asp:Label ID="lblName" runat="server"></asp:Label></h4>
                        <p class="text-muted mb-0" style="font-size:0.85rem;"><i class="bi bi-person-badge me-1"></i><asp:Label ID="lblEmpId" runat="server"></asp:Label></p>
                    </div>
                </div>
            </div>

            <!-- View Mode Panel -->
            <div class="glass-card" style="flex:1; border-color: #0d9488; padding: 16px; overflow-y:auto;">
                <div class="info-grid">
                    <div class="info-box"><div class="info-label">Gender</div><div class="info-value"><asp:Label ID="lblGender" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Date of Birth</div><div class="info-value"><asp:Label ID="lblDOB" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Nationality</div><div class="info-value"><asp:Label ID="lblNationality" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Personal Email</div><div class="info-value"><asp:Label ID="lblPEmail" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Work Email</div><div class="info-value"><asp:Label ID="lblWEmail" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Personal Phone</div><div class="info-value"><asp:Label ID="lblPhone" runat="server"></asp:Label></div></div>
                    <div class="info-box"><div class="info-label">Marital Status</div><div class="info-value"><asp:Label ID="lblMarital" runat="server"></asp:Label></div></div>
                    <div class="info-box" style="grid-column: span 2;"><div class="info-label">Current Address</div><div class="info-value"><asp:Label ID="lblAddress" runat="server"></asp:Label></div></div>
                </div>
            </div>

        </div>
    </div>

    <!-- EDIT PROFILE MODAL -->
    <div class="modal fade" id="editProfileModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-person-fill me-2"></i>Edit Profile</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <label class="form-label">Gender</label>
                            <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                                <asp:ListItem>Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Date of Birth</label>
                            <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <label class="form-label">Nationality</label>
                            <asp:TextBox ID="txtNationality" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Personal Email</label>
                            <asp:TextBox ID="txtPEmail" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label">Personal Phone</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">Marital Status</label>
                            <asp:DropDownList ID="ddlMarital" runat="server" CssClass="form-select">
                                <asp:ListItem>Single</asp:ListItem>
                                <asp:ListItem>Married</asp:ListItem>
                                <asp:ListItem>Divorced</asp:ListItem>
                                <asp:ListItem>Widowed</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">Current Address</label>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        </div>
                        <div class="col-md-12">
                            <label class="form-label">Profile Picture (Upload or URL)</label>
                            <div class="input-group">
                                <asp:TextBox ID="txtPicUrl" runat="server" CssClass="form-control" placeholder="Paste URL here..."></asp:TextBox>
                                <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control" style="max-width: 200px;" />
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" CssClass="btn btn-primary" OnClick="btnUpdate_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>