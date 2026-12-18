<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="BophaKhmer.ForgotPassword" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>BophaKhmer - Forgot Password</title>
    
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kantumruy+Pro:wght@300;400;500;600;700&family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        :root {
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb;
            --glass-bg: rgba(255, 255, 255, 0.55);
        }
        body {
            font-family: 'Poppins', 'Kantumruy Pro', sans-serif;
            background: linear-gradient(160deg, #1e3a8a 0%, #3b82f6 35%, #93c5fd 70%, #f0f7ff 100%);
            height: 100vh; display: flex; align-items: center; justify-content: center; margin: 0; overflow: hidden;
        }
        body.swal2-height-auto { height: 100vh !important; }
        .khmer-text { font-family: 'Kantumruy Pro', sans-serif !important; }
        
        .login-container {
            background: var(--glass-bg); backdrop-filter: blur(20px); -webkit-backdrop-filter: blur(20px);
            border: 3px solid #ffffff; outline: 2px solid var(--blue-500); outline-offset: -6px;
            border-radius: 32px; box-shadow: 0 24px 64px rgba(11, 26, 74, 0.3);
            display: flex; width: 1100px; max-width: 95%; overflow: hidden; min-height: 600px;
        }
        
        .login-left {
            background: url('https://officebanao.com/wp-content/uploads/2023/08/3-corporate-office-design-1024x723.png') center/cover;
            width: 55%; position: relative; display: none;
        }
        .login-left::after {
            content: ''; position: absolute; top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(135deg, rgba(30, 58, 138, 0.75), rgba(37, 99, 235, 0.55));
        }
        .login-left-content { position: absolute; bottom: 50px; left: 50px; right: 50px; color: #fff; z-index: 2; }
        .login-left-content h2 { font-weight: 800; font-size: 2rem; margin-bottom: 12px; }
        .login-left-content p { font-size: 1rem; opacity: 0.95; line-height: 1.6; }

        .login-right {
            width: 100%; padding: 60px; display: flex; flex-direction: column; justify-content: center;
            background: rgba(255, 255, 255, 0.5);
        }
        @media (min-width: 768px) {
            .login-left { display: block; width: 55%; }
            .login-right { width: 45%; }
        }

        .brand-logo { display: flex; align-items: center; font-size: 1.8rem; font-weight: 800; color: var(--blue-800); margin-bottom: 30px; text-decoration: none; }
        .brand-logo img { height: 48px; margin-right: 12px; }

        .form-control {
            border-radius: 12px; padding: 14px 18px; border: 1.5px solid rgba(147, 197, 253, 0.6);
            font-size: 0.95rem; background: rgba(255, 255, 255, 0.7); transition: 0.2s;
        }
        .form-control:focus {
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); border-color: var(--blue-500); background: #fff;
        }
        .btn-primary {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); border: none; border-radius: 12px;
            padding: 14px; font-weight: 700; font-size: 1rem; width: 100%; margin-top: 15px;
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4); transition: 0.3s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, var(--blue-600), var(--blue-800)); transform: translateY(-2px); }
        
        .error-msg { color: #dc3545; font-size: 0.85rem; margin-top: 5px; display: block; font-weight: 500; }
        .link-text { font-size: 0.85rem; font-weight: 600; color: var(--blue-600); text-decoration: none; transition: 0.2s; }
        .link-text:hover { color: var(--blue-800); text-decoration: underline; }

        /* ========================================================= */
        /* SWEETALERT2 POPUP UI (Matches .login-container stroke)    */
        /* ========================================================= */
        .swal2-container {
            background: rgba(11, 26, 74, 0.45) !important;
            backdrop-filter: blur(5px);
            -webkit-backdrop-filter: blur(5px);
        }
        .swal2-popup {
            background: rgba(240, 247, 255, 0.92) !important;
            backdrop-filter: blur(20px) !important;
            -webkit-backdrop-filter: blur(20px) !important;
            border: 3px solid #ffffff !important;
            outline: 2px solid var(--blue-500) !important;
            outline-offset: -6px !important;
            border-radius: 32px !important;
            box-shadow: 0 24px 64px rgba(11, 26, 74, 0.35) !important;
            padding: 2.1rem 1.8rem !important;
            font-family: 'Poppins', 'Kantumruy Pro', sans-serif !important;
            width: 440px !important;
            max-width: 92vw !important;
        }
        .swal2-title {
            color: var(--blue-800) !important;
            font-weight: 800 !important;
            font-size: 1.5rem !important;
            padding-top: 0.4rem !important;
        }
        .swal2-html-container {
            color: #475569 !important;
            font-size: 0.92rem !important;
            font-weight: 500 !important;
            margin-top: 0.4rem !important;
        }
        .swal2-input {
            width: 88% !important;
            height: auto !important;
            margin: 1rem auto 0.25rem auto !important;
            padding: 13px 16px !important;
            border-radius: 12px !important;
            border: 1.5px solid rgba(147, 197, 253, 0.85) !important;
            background: rgba(255, 255, 255, 0.9) !important;
            color: var(--blue-800) !important;
            font-size: 0.95rem !important;
            box-shadow: none !important;
            transition: 0.2s !important;
        }
        .swal2-input:focus {
            border-color: var(--blue-500) !important;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15) !important;
            background: #ffffff !important;
        }
        .swal2-actions {
            gap: 10px !important;
            margin-top: 1.4rem !important;
        }
        .swal2-confirm {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700)) !important;
            color: #ffffff !important;
            border: none !important;
            border-radius: 12px !important;
            padding: 12px 24px !important;
            font-weight: 700 !important;
            font-size: 0.92rem !important;
            box-shadow: 0 6px 18px rgba(37, 99, 235, 0.35) !important;
            transition: 0.2s !important;
        }
        .swal2-confirm:hover {
            background: linear-gradient(135deg, var(--blue-600), var(--blue-800)) !important;
            transform: translateY(-1px);
        }
        .swal2-cancel {
            background: #ffffff !important;
            color: #475569 !important;
            border: 1.5px solid #cbd5e1 !important;
            border-radius: 12px !important;
            padding: 12px 22px !important;
            font-weight: 600 !important;
            font-size: 0.92rem !important;
            transition: 0.2s !important;
        }
        .swal2-cancel:hover {
            background: #f1f5f9 !important;
            color: #1e293b !important;
        }
        .swal2-validation-message {
            background: rgba(254, 226, 226, 0.9) !important;
            color: #b91c1c !important;
            border-radius: 10px !important;
            font-size: 0.82rem !important;
            font-weight: 600 !important;
            margin-top: 0.75rem !important;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-left">
                <div class="login-left-content">
                    <h2>Password Recovery</h2>
                    <p class="khmer-text">កំណត់ពាក្យសម្ងាត់ឡើងវិញដើម្បីចូលប្រើប្រាស់ឡើងវិញ</p>
                </div>
            </div>
            
            <div class="login-right">
                <a href="Login.aspx" class="brand-logo">
                    <img src="/Images/logoweb.png" alt="Logo" />
                    BophaKhmer
                </a>
                <h3 class="fw-bold mb-1" style="color:var(--blue-800);">Forgot Password?</h3>
                <p class="text-muted mb-4 khmer-text">សូមបញ្ចូលព័ត៌មានដើម្បីកំណត់ពាក្យសម្ងាត់ឡើងវិញ</p>

                <div class="mb-3">
                    <label class="form-label fw-semibold small text-muted">Username</label>
                    <asp:TextBox ID="txtForgotUsername" runat="server" CssClass="form-control" placeholder="Enter your username"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvForgotUser" runat="server" ControlToValidate="txtForgotUsername" ErrorMessage="Required." CssClass="error-msg" Display="Dynamic" ValidationGroup="ForgotGroup" />
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold small text-muted">Registered Email</label>
                    <asp:TextBox ID="txtForgotEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@bophakhmer.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvForgotEmail" runat="server" ControlToValidate="txtForgotEmail" ErrorMessage="Required." CssClass="error-msg" Display="Dynamic" ValidationGroup="ForgotGroup" />
                </div>

                <asp:Label ID="lblForgotMessage" runat="server" CssClass="error-msg text-center d-block mb-3" ForeColor="Red"></asp:Label>

                <asp:Button ID="btnReset" runat="server" Text="Verify Account" CssClass="btn btn-primary" OnClick="btnReset_Click" ValidationGroup="ForgotGroup" />
                
                <div class="text-center mt-4 small fw-medium text-muted">
                    Remembered it? <a href="Login.aspx" class="link-text">Back to Login</a>
                </div>
            </div>
        </div>

        <!-- ========================================================= -->
        <!-- HIDDEN FIELDS & TRIGGER BUTTON FOR SWEETALERT POSTBACK    -->
        <!-- ========================================================= -->
        <asp:HiddenField ID="hfUserId" runat="server" />
        <asp:HiddenField ID="hfNewPassword" runat="server" />
        <asp:Button ID="btnConfirmReset" runat="server" OnClick="btnConfirmReset_Click" style="display:none;" />
        
    </form>
</body>
</html>