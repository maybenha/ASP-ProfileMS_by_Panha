<%@ Page Title="User Accounts" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="UserList.aspx.cs" Inherits="BophaKhmer.UserList" %>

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
        
        .user-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }
        
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); color: #fff; transform: translateY(-1px); }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #4f46e5; /* Indigo stroke */
        }

        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; border-radius: 12px; border: 1px solid rgba(147, 197, 253, 0.3); background: rgba(255,255,255,0.4); }
        .table-custom { margin-bottom: 0; font-size: 0.85rem; white-space: nowrap; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700; font-size: 0.75rem;
            text-transform: uppercase; letter-spacing: 0.4px; border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2); color: var(--blue-800); padding: 12px; }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.3); }

        /* Badges */
        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .badge-admin { background-color: #ef4444 !important; color: #fff; border: 1px solid #dc2626; }
        .badge-user { background-color: #2563eb !important; color: #fff; border: 1px solid #1d4ed8; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-inactive { background-color: #64748b !important; color: #fff; }
        .badge-suspended { background-color: #f59e0b !important; color: #fff; }
        
        .badge-emp { background: #f1f5f9; color: #334155; border: 1px solid #e2e8f0; font-family: monospace; }

        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        /* Responsive */
        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .table-responsive { overflow: auto; max-height: 60vh; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="user-layout">
            
            <div class="page-header">
                <div>
                    <h4 class="page-title">User Accounts</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">គ្រប់គ្រងគណនីអ្នកប្រើប្រាស់ប្រព័ន្ធ</p>
                </div>
                <a href="CreateUser.aspx" class="btn btn-primary rounded-pill">
                    <i class="bi bi-person-plus me-2"></i>Create User
                </a>
            </div>

            <div class="glass-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Username</th>
                                <th>Email</th>
                                <th>Role</th>
                                <th>Linked Employee</th>
                                <th>Status</th>
                                <th>Last Login</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptUsers" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-bold" style="color:var(--blue-800);">
                                            <i class="bi bi-person-circle me-2 text-muted"></i>
                                            <%# Eval("username") %>
                                        </td>
                                        <td class="text-muted"><%# Eval("email") %></td>
                                        <td>
                                            <span class='badge <%# Eval("role").ToString() == "Admin" ? "badge-admin" : "badge-user" %>'>
                                                <i class='<%# Eval("role").ToString() == "Admin" ? "bi bi-shield-lock-fill me-1" : "bi bi-person-fill me-1" %>'></i>
                                                <%# Eval("role") %>
                                            </span>
                                        </td>
                                        <td>
                                            <%# Eval("employee_id") != DBNull.Value 
                                                ? "<span class='badge badge-emp'>" + Eval("employee_id") + "</span>" 
                                                : "<span class='text-muted small'>N/A</span>" %>
                                        </td>
                                        <td>
                                            <span class='badge <%# GetStatusClass(Eval("account_status")) %>'>
                                                <%# Eval("account_status") %>
                                            </span>
                                        </td>
                                        <td class="text-muted small">
                                            <%# Eval("last_login") != DBNull.Value 
                                                ? Convert.ToDateTime(Eval("last_login")).ToString("dd MMM yyyy HH:mm") 
                                                : "<i class='bi bi-dash-circle me-1'></i>Never" %>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>
    </div>
</asp:Content>