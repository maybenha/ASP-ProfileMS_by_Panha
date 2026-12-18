<%@ Page Title="Create User" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CreateUser.aspx.cs" Inherits="BophaKhmer.CreateUser" %>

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
        
        /* Outer stroked frame */
        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }
        
        .user-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; align-items: center; justify-content: center;}
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; width: 100%; max-width: 700px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Form Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 30px; width: 100%; max-width: 700px; 
            border-color: #4f46e5; /* Indigo stroke */
        }

        /* Form Elements */
        .form-label {
            font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;
            color: var(--blue-700); margin-bottom: 6px;
        }
        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background: rgba(255, 255, 255, 0.8);
            color: var(--blue-800);
            transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            background: #fff;
        }

        /* Buttons */
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 700; font-size: 0.95rem; padding: 12px;
            border-radius: 12px; width: 100%; margin-top: 10px;
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4); transition: 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #1e3a8a, #0b1a4a);
            color: #fff; transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.5);
        }
        
        /* Icons inside inputs */
        .input-icon { position: absolute; right: 15px; top: 38px; color: #94a3b8; pointer-events: none; }

        /* Responsive */
        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .glass-card { padding: 20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="user-layout">
            
            <div class="page-header mb-3">
                <div>
                    <h4 class="page-title">Create User Account</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">បង្កើតគណនីអ្នកប្រើប្រាស់ថ្មី</p>
                </div>
                <a href="UserList.aspx" class="btn btn-outline-secondary rounded-pill btn-sm">
                    <i class="bi bi-arrow-left me-1"></i> Back to List
                </a>
            </div>

            <div class="glass-card">
                <div class="row g-3">
                    
                    <!-- Username -->
                    <div class="col-md-12 position-relative">
                        <label class="form-label">Username</label>
                        <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="e.g. john_doe"></asp:TextBox>
                        <i class="bi bi-person input-icon"></i>
                    </div>

                    <!-- Email -->
                    <div class="col-md-12 position-relative">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="john@bophakhmer.com"></asp:TextBox>
                        <i class="bi bi-envelope input-icon"></i>
                    </div>

                    <!-- Password -->
                    <div class="col-md-12 position-relative">
                        <label class="form-label">Password</label>
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Min 8 characters"></asp:TextBox>
                        <i class="bi bi-lock input-icon"></i>
                    </div>

                    <!-- Role -->
                    <div class="col-md-6">
                        <label class="form-label">Role</label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
                            <asp:ListItem>Employee</asp:ListItem>
                            <asp:ListItem>Admin</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Link Employee -->
                    <div class="col-md-6">
                        <label class="form-label">Link to Employee <span class="text-muted fw-normal text-lowercase" style="font-size:0.65rem;">(Optional)</span></label>
                        <asp:DropDownList ID="ddlEmployee" runat="server" CssClass="form-select">
                        </asp:DropDownList>
                    </div>

                </div>

                <div class="mt-4">
                    <asp:Button ID="btnSave" runat="server" Text="Create User Account" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                </div>
            </div>

        </div>
    </div>
</asp:Content>