<%@ Page Title="Change Password" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="ChangePassword.aspx.cs" Inherits="BophaKhmer.ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-900: #0b1a4a;
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
            --blue-200: #93c5fd;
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

        .pwd-wrapper {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            gap: 14px;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-shrink: 0;
            width: 100%;
            max-width: 960px;
        }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Split Card (Matches Sample Login UI) */
        .split-card {
            display: flex;
            width: 100%;
            max-width: 960px;
            flex: 1;
            min-height: 0;
            max-height: 540px;
            border-radius: 24px;
            overflow: hidden;
            border: 2px solid rgba(147, 197, 253, 0.75);
            box-shadow: 0 16px 40px rgba(16, 42, 113, 0.14);
            background: #ffffff;
        }

        /* Left Visual Panel */
        .left-panel {
            flex: 1;
            position: relative;
            background:
                linear-gradient(160deg, rgba(16, 42, 113, 0.62) 0%, rgba(30, 58, 138, 0.72) 55%, rgba(11, 26, 74, 0.88) 100%),
                url('https://officebanao.com/wp-content/uploads/2023/08/3-corporate-office-design-1024x723.png') center/cover no-repeat;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            padding: 32px;
            color: #ffffff;
        }

        .left-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            align-self: flex-start;
            padding: 7px 14px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            border: 1px solid rgba(255, 255, 255, 0.32);
            font-size: 0.78rem;
            font-weight: 600;
            letter-spacing: 0.3px;
        }

        .left-bottom h3 {
            font-weight: 800;
            font-size: 1.75rem;
            margin-bottom: 6px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.25);
        }

        .left-bottom p {
            font-size: 0.9rem;
            color: rgba(255, 255, 255, 0.9);
            margin-bottom: 14px;
        }

        .security-tips {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
        }
        .security-tip {
            font-size: 0.74rem;
            padding: 5px 11px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.25);
            color: #f8fafc;
        }

        /* Right Form Panel */
        .right-panel {
            flex: 1.05;
            background: linear-gradient(180deg, #f8fbff 0%, #eef5ff 100%);
            padding: 32px 38px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            overflow-y: auto;
        }

        .brand-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 18px;
        }
        .brand-icon {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            background: linear-gradient(135deg, var(--blue-500), var(--blue-800));
            color: #fff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28);
        }
        .brand-title {
            font-size: 1.15rem;
            font-weight: 800;
            color: var(--blue-800);
            line-height: 1.1;
        }
        .brand-sub {
            font-size: 0.74rem;
            color: #64748b;
            font-weight: 600;
        }

        .form-heading {
            font-weight: 800;
            font-size: 1.45rem;
            color: var(--blue-800);
            margin-bottom: 2px;
        }
        .form-sub {
            font-size: 0.82rem;
            color: #64748b;
            margin-bottom: 20px;
        }

        .form-label {
            font-size: 0.75rem;
            font-weight: 700;
            color: var(--blue-700);
            margin-bottom: 6px;
        }
        .input-group .form-control {
            border: 1.5px solid rgba(147, 197, 253, 0.7);
            border-right: none;
            border-radius: 12px 0 0 12px;
            font-size: 0.88rem;
            padding: 10px 14px;
            background-color: #ffffff;
            color: var(--blue-800);
            transition: 0.2s;
        }
        .input-group-text {
            background-color: #ffffff;
            border: 1.5px solid rgba(147, 197, 253, 0.7);
            border-left: none;
            border-radius: 0 12px 12px 0;
            cursor: pointer;
            color: #64748b;
            transition: 0.2s;
        }
        .input-group:focus-within .form-control,
        .input-group:focus-within .input-group-text {
            border-color: var(--blue-500);
        }
        .input-group .form-control:focus {
            box-shadow: none;
        }

        .btn-primary {
            background: linear-gradient(90deg, #2563eb 0%, #102a71 100%);
            border: none;
            color: #fff;
            font-weight: 700;
            font-size: 0.92rem;
            padding: 12px 24px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.35);
            transition: 0.25s;
        }
        .btn-primary:hover:not(:disabled) {
            background: linear-gradient(90deg, #1d4ed8 0%, #0b1a4a 100%);
            color: #fff;
            transform: translateY(-1px);
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.45);
        }
        .btn-primary:disabled,
        .btn-primary.disabled {
            background: #94a3b8 !important;
            box-shadow: none !important;
            cursor: not-allowed !important;
            transform: none !important;
            opacity: 0.7;
        }

        .error-msg { color: #dc3545; font-size: 0.78rem; font-weight: 600; margin-top: 5px; display: block; }

        /* Responsive */
        @media (max-width: 992px) {
            html, body { overflow: auto; }
            .main-content { height: auto !important; overflow: auto !important; padding-right: 0 !important; }
            .content-area { height: auto; overflow: visible !important; }
            .page-frame { height: auto; overflow: visible; }
            .split-card { flex-direction: column; max-height: none; }
            .left-panel { min-height: 210px; padding: 24px; }
            .right-panel { padding: 26px 22px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="pwd-wrapper">

            <div class="page-header">
                <div>
                    <h4 class="page-title">Change Password</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ផ្លាស់ប្តូរពាក្យសម្ងាត់របស់អ្នក</p>
                </div>
                <a href="MyProfile.aspx" class="btn btn-outline-secondary rounded-pill px-3 py-2" style="font-size:0.85rem;">
                    <i class="bi bi-arrow-left me-1"></i> Back
                </a>
            </div>

            <div class="split-card">
                <!-- Left Image Panel -->
                <div class="left-panel">
                    <div class="left-badge">
                        <i class="bi bi-shield-check"></i> Account Security
                    </div>

                    <div class="left-bottom">
                        <h3>Secure BophaKhmer</h3>
                        <p class="khmer-text">ការពារគណនីរបស់អ្នកជាមួយពាក្យសម្ងាត់ដែលរឹងមាំ និងមានសុវត្ថិភាព</p>
                        <div class="security-tips">
                            <span class="security-tip"><i class="bi bi-check2-circle me-1"></i>Min 8 Characters</span>
                            <span class="security-tip"><i class="bi bi-lock me-1"></i>Keep It Private</span>
                        </div>
                    </div>
                </div>

                <!-- Right Form Panel -->
                <div class="right-panel">
                    <div class="brand-row">
                        <div class="brand-icon"><i class="bi bi-shield-lock-fill"></i></div>
                        <div>
                            <div class="brand-title">BophaKhmer</div>
                            <div class="brand-sub">Employee Security Center</div>
                        </div>
                    </div>

                    <h4 class="form-heading">Update Password</h4>
                    <p class="form-sub khmer-text">សូមបញ្ចូលពាក្យសម្ងាត់បច្ចុប្បន្ន និងពាក្យសម្ងាត់ថ្មី</p>

                    <!-- Current Password -->
                    <div class="mb-3">
                        <label class="form-label">Current Password</label>
                        <div class="input-group">
                            <asp:TextBox ID="txtCurrent" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter current password"></asp:TextBox>
                            <span class="input-group-text" onclick="togglePassword('<%= txtCurrent.ClientID %>', 'eyeCurrent')">
                                <i class="bi bi-eye-slash" id="eyeCurrent"></i>
                            </span>
                        </div>
                        <span id="errCurrent" class="error-msg" style="display:none;">Current password is required.</span>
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
                        <span id="errNew" class="error-msg" style="display:none;">New password must be at least 8 characters.</span>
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
                        <span id="errConfirm" class="error-msg" style="display:none;">Passwords do not match.</span>
                        <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirm" ControlToCompare="txtNew"
                            ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic" EnableClientScript="false" />
                    </div>

                    <asp:Button ID="btnChange" runat="server" Text="Update Password" CssClass="btn btn-primary w-100"
                        OnClientClick="return confirmPasswordUpdate();" OnClick="btnChange_Click" />
                </div>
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

var isUpdateConfirmed = false;
var touchedFields = { current: false, newPwd: false, confirm: false };

function validatePasswordForm(forceShowErrors) {
    var txtCurrent = document.getElementById('<%= txtCurrent.ClientID %>');
    var txtNew = document.getElementById('<%= txtNew.ClientID %>');
    var txtConfirm = document.getElementById('<%= txtConfirm.ClientID %>');
    var btnChange = document.getElementById('<%= btnChange.ClientID %>');

    var errCurrent = document.getElementById('errCurrent');
    var errNew = document.getElementById('errNew');
    var errConfirm = document.getElementById('errConfirm');

    var currentVal = txtCurrent.value;
    var newVal = txtNew.value;
    var confirmVal = txtConfirm.value;

    var isCurrentValid = currentVal.trim().length > 0;
    var isNewValid = newVal.trim().length >= 8;
    var isConfirmValid = confirmVal.trim().length > 0 && confirmVal === newVal;

    errCurrent.style.display = (!isCurrentValid && (touchedFields.current || forceShowErrors)) ? 'block' : 'none';
    errNew.style.display = (!isNewValid && (touchedFields.newPwd || forceShowErrors)) ? 'block' : 'none';
    errConfirm.style.display = (!isConfirmValid && (touchedFields.confirm || forceShowErrors)) ? 'block' : 'none';

    var isFormValid = isCurrentValid && isNewValid && isConfirmValid;
    btnChange.disabled = !isFormValid;

    return isFormValid;
}

function confirmPasswordUpdate() {
    if (isUpdateConfirmed) {
        isUpdateConfirmed = false;
        return true;
    }

    if (!validatePasswordForm(true)) {
        return false;
    }

    Swal.fire({
        title: 'Confirm Password Update',
        text: 'Are you sure you want to change your password?',
        icon: 'question',
        showCancelButton: true,
        confirmButtonColor: '#2563eb',
        cancelButtonColor: '#64748b',
        confirmButtonText: 'Yes, Update Password',
        cancelButtonText: 'Cancel'
    }).then(function (result) {
        if (result.isConfirmed) {
            isUpdateConfirmed = true;
            document.getElementById('<%= btnChange.ClientID %>').click();
        }
    });

    return false;
}

document.addEventListener('DOMContentLoaded', function () {
    var txtCurrent = document.getElementById('<%= txtCurrent.ClientID %>');
    var txtNew = document.getElementById('<%= txtNew.ClientID %>');
    var txtConfirm = document.getElementById('<%= txtConfirm.ClientID %>');

    txtCurrent.addEventListener('input', function () { touchedFields.current = true; validatePasswordForm(false); });
    txtNew.addEventListener('input', function () { touchedFields.newPwd = true; validatePasswordForm(false); });
    txtConfirm.addEventListener('input', function () { touchedFields.confirm = true; validatePasswordForm(false); });

    validatePasswordForm(false);
});
</script>
</asp:Content>