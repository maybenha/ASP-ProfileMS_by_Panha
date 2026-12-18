<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BophaKhmer.Login" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no" />
    <title>BophaKhmer - Login</title>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kantumruy+Pro:wght@300;400;500;600;700&family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">
    
    <!-- Bootstrap 5 & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        :root {
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb;
            --glass-bg: rgba(255, 255, 255, 0.55);
            --glass-border: rgba(255, 255, 255, 0.7);
        }

        /* ---- Global Reset for Mobile ---- */
        * { box-sizing: border-box; }

        html, body {
            height: 100%;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', 'Kantumruy Pro', sans-serif;
            background: linear-gradient(160deg, #1e3a8a 0%, #3b82f6 35%, #93c5fd 70%, #f0f7ff 100%);
            background-attachment: fixed;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow-x: hidden;
            overflow-y: auto;
            -webkit-font-smoothing: antialiased;
            -webkit-tap-highlight-color: transparent;
            padding: 16px;
        }

        .khmer-text { font-family: 'Kantumruy Pro', sans-serif !important; }

        /* ---- Glass Container ---- */
        .login-container {
            background: var(--glass-bg);
            backdrop-filter: blur(20px);
            -webkit-backdrop-filter: blur(20px);
            border: 3px solid #ffffff;
            outline: 2px solid var(--blue-500);
            outline-offset: -6px;
            border-radius: 32px;
            box-shadow: 0 24px 64px rgba(11, 26, 74, 0.3);
            display: flex;
            width: 1100px;
            max-width: 100%;
            overflow: hidden;
            min-height: 680px;
        }

        .login-left {
            background: url('https://officebanao.com/wp-content/uploads/2023/08/3-corporate-office-design-1024x723.png') center/cover;
            width: 55%;
            position: relative;
            display: none;
        }
        .login-left::after {
            content: '';
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            background: linear-gradient(135deg, rgba(30, 58, 138, 0.75), rgba(37, 99, 235, 0.55));
        }
        .login-left-content {
            position: absolute;
            bottom: 50px; left: 50px; right: 50px;
            color: #fff;
            z-index: 2;
        }
        .login-left-content h2 { font-weight: 800; font-size: 2rem; margin-bottom: 12px; }
        .login-left-content p { font-size: 1rem; opacity: 0.95; line-height: 1.6; }

        .login-right {
            width: 100%;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            background: rgba(255, 255, 255, 0.5);
        }

        @media (min-width: 768px) {
            .login-left { display: block; width: 55%; }
            .login-right { width: 45%; }
        }

        /* ---- Brand Logo ---- */
        .brand-logo {
            display: flex;
            align-items: center;
            font-size: 1.8rem;
            font-weight: 800;
            color: var(--blue-800);
            margin-bottom: 35px;
            text-decoration: none;
        }
        .brand-logo img { height: 108px; margin-right: 7px; }

        /* ---- Form Controls ---- */
        .form-control {
            border-radius: 12px;
            padding: 14px 18px;
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            font-size: 0.95rem;
            background: rgba(255, 255, 255, 0.7);
            transition: 0.2s;
        }
        .form-control:focus {
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            border-color: var(--blue-500);
            background: #fff;
        }
        .input-group-text {
            background: rgba(255, 255, 255, 0.7);
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-left: none;
            border-radius: 0 12px 12px 0;
            cursor: pointer;
            color: var(--blue-600);
        }
        .input-group .form-control { border-right: none; border-radius: 12px 0 0 12px; }

        /* ---- Buttons ---- */
        .btn-primary {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700));
            border: none;
            border-radius: 12px;
            padding: 14px;
            font-weight: 700;
            font-size: 1rem;
            width: 100%;
            margin-top: 15px;
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
            transition: 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, var(--blue-600), var(--blue-800));
            transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.5);
        }

        .error-msg { color: #dc3545; font-size: 0.85rem; margin-top: 5px; display: block; font-weight: 500; }

        /* ---- Custom Toggle Switch ---- */
        .custom-switch {
            padding-left: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        .custom-switch input[type="checkbox"] {
            appearance: none;
            -webkit-appearance: none;
            width: 2.8em;
            height: 1.5em;
            background-color: rgba(147, 197, 253, 0.5);
            border-radius: 2em;
            position: relative;
            cursor: pointer;
            outline: none;
            border: none;
            transition: background-color 0.3s;
            margin: 0;
        }
        .custom-switch input[type="checkbox"]::before {
            content: '';
            position: absolute;
            top: 0.15em;
            left: 0.15em;
            width: 1.2em;
            height: 1.2em;
            background-color: white;
            border-radius: 50%;
            transition: transform 0.3s;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }
        .custom-switch input[type="checkbox"]:checked {
            background-color: var(--blue-500);
        }
        .custom-switch input[type="checkbox"]:checked::before {
            transform: translateX(1.3em);
        }
        .custom-switch label {
            font-size: 0.85rem;
            font-weight: 600;
            color: #475569;
            cursor: pointer;
            margin-bottom: 0;
        }

        .link-text {
            font-size: 0.85rem;
            font-weight: 600; color: var(--blue-600); text-decoration: none;
            transition: 0.2s;
        }
        .link-text:hover { color: var(--blue-800); text-decoration: underline; }

        /* ==========================================================
           🔥 MOBILE RESPONSIVENESS
           ========================================================== */

        /* Tablets (≤ 992px) */
        @media (max-width: 992px) {
            .login-container { min-height: 620px; border-radius: 24px; }
            .login-right { padding: 32px; }
            .brand-logo { font-size: 1.6rem; margin-bottom: 24px; }
            .brand-logo img { height: 90px; }
            .form-control { padding: 12px 16px; font-size: 0.9rem; }
        }

        /* Phones landscape and small tablets (≤ 768px) */
        @media (max-width: 768px) {
            body {
                padding: 12px;
                align-items: flex-start; /* Let content sit at the top on small screens */
                padding-top: 20px;
                padding-bottom: 20px;
            }
            .login-container {
                min-height: auto;
                border-radius: 20px;
                flex-direction: column;
            }
            .login-right { padding: 24px; }
            .login-left { display: none !important; } /* Hide image panel */
            .brand-logo img { height: 70px; margin-right: 8px; }
            .brand-logo { font-size: 1.4rem; margin-bottom: 16px; }
            .form-control { padding: 12px 14px; font-size: 0.9rem; }
            .btn-primary { padding: 13px; font-size: 0.95rem; }
        }

        /* Phones portrait (≤ 576px) */
        @media (max-width: 576px) {
            body {
                padding: 8px;
                padding-top: 16px;
                padding-bottom: 16px;
            }
            .login-container {
                border-radius: 16px;
                border-width: 2px;
                outline-offset: -4px;
                box-shadow: 0 10px 30px rgba(11, 26, 74, 0.25);
            }
            .login-right { padding: 20px 18px; }
            .brand-logo img { height: 56px; margin-right: 6px; }
            .brand-logo { font-size: 1.2rem; margin-bottom: 12px; }
            h3.fw-bold { font-size: 1.15rem; }
            .form-control { padding: 11px 12px; font-size: 0.85rem; border-radius: 10px; }
            .input-group-text { border-radius: 0 10px 10px 0; }
            .input-group .form-control { border-radius: 10px 0 0 10px; }
            .btn-primary { padding: 12px; font-size: 0.9rem; border-radius: 10px; }
            .custom-switch input[type="checkbox"] { width: 2.4em; height: 1.3em; }
            .custom-switch input[type="checkbox"]::before { width: 1em; height: 1em; }
            .custom-switch input[type="checkbox"]:checked::before { transform: translateX(1.1em); }
            .custom-switch label,
            .link-text { font-size: 0.8rem; }
        }

        /* Extra small (≤ 400px) */
        @media (max-width: 400px) {
            .login-right { padding: 16px 14px; }
            .brand-logo img { height: 48px; }
            .brand-logo { font-size: 1.05rem; }
            h3.fw-bold { font-size: 1rem; }
        }

        /* ---- Auto-hide keyboard-safe margins ---- */
        @supports (-webkit-touch-callout: none) {
            /* iOS specific tweak so the input doesn't get hidden by keyboard */
            body { min-height: -webkit-fill-available; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <!-- Left Decorative Panel (Hidden on Mobile) -->
            <div class="login-left">
                <div class="login-left-content">
                    <h2>Welcome to BophaKhmer</h2>
                    <p class="khmer-text">ប្រព័ន្ធគ្រប់គ្រងបុគ្គលិកដ៏ទំនើប និងមានប្រសិទ្ធភាព</p>
                </div>
            </div>
            
            <!-- Right Login Form -->
            <div class="login-right">
                <a href="#" class="brand-logo">
                    <img src="/Images/logoweb.png" alt="Logo" onerror="this.style.display='none'" />
                    BophaKhmer
                </a>
                <h3 class="fw-bold mb-1" style="color:var(--blue-800);">Welcome Back</h3>
                <p class="text-muted mb-4 khmer-text">សូមបញ្ចូលព័ត៌មានដើម្បីចូលប្រើប្រាស់</p>

                <div class="mb-3">
                    <label class="form-label fw-semibold small text-muted">Username or Email</label>
                    <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Enter username or email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvUsername" runat="server" ControlToValidate="txtUsername" 
                        ErrorMessage="Username or Email is required." CssClass="error-msg" Display="Dynamic" ValidationGroup="LoginGroup" />
                </div>

                <div class="mb-3">
                    <label class="form-label fw-semibold small text-muted">Password</label>
                    <div class="input-group">
                        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
                        <span class="input-group-text" onclick="togglePassword()">
                            <i class="bi bi-eye-slash" id="toggleIcon"></i>
                        </span>
                    </div>
                    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" ControlToValidate="txtPassword" 
                        ErrorMessage="Password is required." CssClass="error-msg" Display="Dynamic" ValidationGroup="LoginGroup" />
                </div>

                <!-- Remember Me Toggle & Forgot Password -->
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <div class="custom-switch">
                        <asp:CheckBox ID="chkRememberMe" runat="server" />
                        <label for="<%= chkRememberMe.ClientID %>">Remember Me</label>
                    </div>
                    <a href="ForgotPassword.aspx" class="link-text">Forgot Password?</a>
                </div>

                <asp:Label ID="lblMessage" runat="server" CssClass="error-msg text-center d-block mb-3" ForeColor="Red"></asp:Label>

                <asp:Button ID="btnLogin" runat="server" Text="Sign In" CssClass="btn btn-primary" OnClick="btnLogin_Click" ValidationGroup="LoginGroup" />
                
                <div class="text-center mt-4 small fw-medium text-muted">
                    Don't have an account? <a href="Register.aspx" class="link-text">Create one</a>
                </div>
                
                <div class="text-center mt-3 text-muted" style="font-size:0.75rem;">
                    &copy; <%= DateTime.Now.Year %> BophaKhmer. All rights reserved.
                </div>
            </div>
        </div>
    </form>

    <script>
        // @ts-nocheck
        function togglePassword() {
    var pwdField = document.getElementById('<%= txtPassword.ClientID %>');
    var icon = document.getElementById('toggleIcon');
    if (pwdField.type === "password") {
        pwdField.type = "text";
        icon.classList.remove('bi-eye-slash');
        icon.classList.add('bi-eye');
    } else {
        pwdField.type = "password";
        icon.classList.remove('bi-eye');
        icon.classList.add('bi-eye-slash');
    }
}
</script>
</body>
</html>