<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="BophaKhmer.Register" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>BophaKhmer - Register</title>
    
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
        .khmer-text { font-family: 'Kantumruy Pro', sans-serif !important; }
        
        .login-container {
            background: var(--glass-bg); backdrop-filter: blur(20px); -webkit-backdrop-filter: blur(20px);
            border: 3px solid #ffffff; outline: 2px solid var(--blue-500); outline-offset: -6px;
            border-radius: 32px; box-shadow: 0 24px 64px rgba(11, 26, 74, 0.3);
            display: flex; width: 1100px; max-width: 95%; overflow: hidden; min-height: 680px;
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
            width: 100%; padding: 50px 60px; display: flex; flex-direction: column; justify-content: center;
            background: rgba(255, 255, 255, 0.5); overflow-y: auto;
        }
        @media (min-width: 768px) {
            .login-left { display: block; width: 55%; }
            .login-right { width: 45%; }
        }

        .brand-logo { display: flex; align-items: center; font-size: 1.8rem; font-weight: 800; color: var(--blue-800); margin-bottom: 25px; text-decoration: none; }
        .brand-logo img { height: 48px; margin-right: 12px; }

        .form-control, .form-select {
            border-radius: 12px; padding: 12px 16px; border: 1.5px solid rgba(147, 197, 253, 0.6);
            font-size: 0.95rem; background: rgba(255, 255, 255, 0.7); transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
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
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <div class="login-left">
                <div class="login-left-content">
                    <h2>Join BophaKhmer</h2>
                    <p class="khmer-text">បង្កើតគណនីថ្មីដើម្បីចូលប្រើប្រាស់ប្រព័ន្ធគ្រប់គ្រងបុគ្គលិក</p>
                </div>
            </div>
            
            <div class="login-right">
                <a href="Login.aspx" class="brand-logo">
                    <img src="https://cdn-icons-png.flaticon.com/512/3135/3135679.png" alt="Logo" />
                    BophaKhmer
                </a>
                <h3 class="fw-bold mb-1" style="color:var(--blue-800);">Create Account</h3>
                <p class="text-muted mb-4 khmer-text">សូមបំពេញព័ត៌មានខាងក្រោម</p>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-muted">Employee ID</label>
                        <asp:TextBox ID="txtEmployeeId" runat="server" CssClass="form-control" placeholder="e.g. EMP00001"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvEmpId" runat="server" ControlToValidate="txtEmployeeId" ErrorMessage="Required." CssClass="error-msg" Display="Dynamic" ValidationGroup="RegGroup" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-muted">Username</label>
                        <asp:TextBox ID="txtRegUsername" runat="server" CssClass="form-control" placeholder="Choose a username"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRegUser" runat="server" ControlToValidate="txtRegUsername" ErrorMessage="Required." CssClass="error-msg" Display="Dynamic" ValidationGroup="RegGroup" />
                    </div>
                </div>

                <div class="mb-3 mt-3">
                    <label class="form-label fw-semibold small text-muted">Email Address</label>
                    <asp:TextBox ID="txtRegEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@bophakhmer.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvRegEmail" runat="server" ControlToValidate="txtRegEmail" ErrorMessage="Email is required." CssClass="error-msg" Display="Dynamic" ValidationGroup="RegGroup" />
                </div>

                <div class="row g-3">
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-muted">Password</label>
                        <asp:TextBox ID="txtRegPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Min 8 characters"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvRegPass" runat="server" ControlToValidate="txtRegPassword" ErrorMessage="Required." CssClass="error-msg" Display="Dynamic" ValidationGroup="RegGroup" />
                    </div>
                    <div class="col-md-6">
                        <label class="form-label fw-semibold small text-muted">Confirm Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Re-type password"></asp:TextBox>
                        <asp:CompareValidator ID="cvPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtRegPassword" ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic" ValidationGroup="RegGroup" />
                    </div>
                </div>

                <asp:Label ID="lblRegMessage" runat="server" CssClass="error-msg text-center d-block mb-3 mt-3" ForeColor="Red"></asp:Label>

                <asp:Button ID="btnRegister" runat="server" Text="Sign Up" CssClass="btn btn-primary" OnClick="btnRegister_Click" ValidationGroup="RegGroup" />
                
                <div class="text-center mt-4 small fw-medium text-muted">
                    Already have an account? <a href="Login.aspx" class="link-text">Sign In</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>