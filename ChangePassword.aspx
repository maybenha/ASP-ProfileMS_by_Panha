<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="BophaKhmer.ChangePassword" %>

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
        
        .pwd-layout { display: flex; flex-direction: column; height: 100%; align-items: center; justify-content: center; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; width: 100%; max-width: 500px; margin-bottom: 18px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Form Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 30px; width: 100%; max-width: 500px; 
            border-color: #d97706; /* Amber stroke */
        }

        .card-icon {
            width: 60px; height: 60px; border-radius: 16px; 
            background: linear-gradient(135deg, #f59e0b, #b45309); color: #fff;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.8rem; margin: 0 auto 20px auto;
            box-shadow: 0 6px 20px rgba(217, 119, 6, 0.3);
        }

        /* Form Elements */
        .form-label {
            font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;
            color: var(--blue-700); margin-bottom: 6px;
        }
        .form-control {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background: rgba(255, 255, 255, 0.8);
            color: var(--blue-800);
            transition: 0.2s;
        }
        .form-control:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            background: #fff;
        }
        .input-group-text {
            background: rgba(255, 255, 255, 0.8);
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-left: none;
            border-radius: 0 12px 12px 0;
            cursor: pointer;
            color: var(--blue-600);
        }
        .input-group .form-control { border-right: none; border-radius: 12px 0 0 12px; }

        /* Buttons */
        .btn-primary {
            background: linear-gradient(135deg, #f59e0b, #b45309);
            border: none; color: #fff; font-weight: 700; font-size: 0.95rem; padding: 12px 24px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(217, 119, 6, 0.4); transition: 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #b45309, #92400e);
            color: #fff; transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(217, 119, 6, 0.5);
        }

        .error-msg { color: #dc3545; font-size: 0.8rem; font-weight: 600; margin-top: 6px; display: block; }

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
        <div class="pwd-layout">
            
            <div class="page-header">
                <div>
                    <h4 class="page-title">Change Password</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ផ្លាស់ប្តូរពាក្យសម្ងាត់របស់អ្នក</p>
                </div>
                <a href="MyProfile.aspx" class="btn btn-outline-secondary rounded-pill px-3 py-2" style="font-size:0.85rem;">
                    <i class="bi bi-arrow-left me-1"></i> Back
                </a>
            </div>

            <div class="glass-card">
                <div class="card-icon"><i class="bi bi-shield-lock-fill"></i></div>
                <h4 class="fw-bold mb-1 text-center" style="color:var(--blue-800);">Secure Your Account</h4>
                <p class="text-muted text-center mb-4" style="font-size:0.85rem;">Enter your current password to set a new one.</p>

                <!-- Current Password -->
                <div class="mb-3">
                    <label class="form-label">Current Password</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtCurrent" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter current password"></asp:TextBox>
                        <span class="input-group-text" onclick="togglePassword('<%= txtCurrent.ClientID %>', 'eyeCurrent')">
                            <i class="bi bi-eye-slash" id="eyeCurrent"></i>
                        </span>
                    </div>
                </div>

                <!-- New Password -->
                <div class="mb-3">
                    <label class="form-label">New Password</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtNew" runat="server" CssClass="form-control" TextMode="Password" placeholder="Min 8 characters"></asp:TextBox>
                        <span class="input-group-text" onclick="togglePassword('<%= txtNew.ClientID %>', 'eyeNew')">
                            <i class="bi bi-eye-slash" id="eyeNew"></i>
                        </span>
                    </div>
                </div>

                <!-- Confirm Password -->
                <div class="mb-4">
                    <label class="form-label">Confirm New Password</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtConfirm" runat="server" CssClass="form-control" TextMode="Password" placeholder="Re-type new password"></asp:TextBox>
                        <span class="input-group-text" onclick="togglePassword('<%= txtConfirm.ClientID %>', 'eyeConfirm')">
                            <i class="bi bi-eye-slash" id="eyeConfirm"></i>
                        </span>
                    </div>
                    <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew" 
                        ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic" />
                </div>
                
                <asp:Button ID="btnChange" runat="server" Text="Update Password" CssClass="btn btn-primary w-100" OnClick="btnChange_Click" />
            </div>

        </div>
    </div>

    <script>
// @ts-nocheck
function togglePassword(fieldId, iconId) {
    var field = document.getElementById(fieldId);
    var icon = document.getElementById(iconId);
    if (field.type === "password") {
        field.type = "text";
        icon.classList.remove('bi-eye-slash');
        icon.classList.add('bi-eye');
    } else {
        field.type = "password";
        icon.classList.remove('bi-eye');
        icon.classList.add('bi-eye-slash');
    }
}
</script>
</asp:Content>