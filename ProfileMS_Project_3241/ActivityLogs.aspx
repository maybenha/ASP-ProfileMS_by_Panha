<%@ Page Title="Activity Logs" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="ActivityLogs.aspx.cs" Inherits="BophaKhmer.ActivityLogs" %>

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
        
        .logs-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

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
        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.72rem; text-transform: uppercase; letter-spacing: 0.3px; }
        .badge-login { background-color: #10b981 !important; color: #fff; }
        .badge-logout { background-color: #64748b !important; color: #fff; }
        .badge-create { background-color: #2563eb !important; color: #fff; }
        .badge-update { background-color: #f59e0b !important; color: #fff; }
        .badge-delete { background-color: #ef4444 !important; color: #fff; }
        .badge-system { background-color: #8b5cf6 !important; color: #fff; }
        .badge-default { background-color: #0ea5e9 !important; color: #fff; }

        .user-badge { background: #f1f5f9; color: #334155; border: 1px solid #e2e8f0; padding: 4px 8px; border-radius: 6px; font-weight: 600; font-size: 0.8rem; }
        .ip-text { font-family: monospace; font-size: 0.8rem; color: #64748b; }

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
        <div class="logs-layout">
            
            <div class="page-header">
                <div>
                    <h4 class="page-title">Activity Logs</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">កំណត់ត្រាសកម្មភាពប្រព័ន្ធ</p>
                </div>
            </div>

            <div class="glass-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>User</th>
                                <th>Action</th>
                                <th>Description</th>
                                <th>IP Address</th>
                                <th>Date & Time</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptLogs" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td>
                                            <span class="user-badge">
                                                <i class="bi bi-person-circle me-1 text-muted"></i>
                                                <%# Eval("username") != DBNull.Value ? Eval("username") : "System" %>
                                            </span>
                                        </td>
                                        <td>
                                            <span class='badge <%# GetActionClass(Eval("action_type")) %>'>
                                                <%# Eval("action_type") %>
                                            </span>
                                        </td>
                                        <td class="small"><%# Eval("description") %></td>
                                        <td><span class="ip-text"><%# Eval("ip_address") %></span></td>
                                        <td class="text-muted small">
                                            <i class="bi bi-clock me-1"></i>
                                            <%# Convert.ToDateTime(Eval("created_at")).ToString("dd MMM yyyy HH:mm") %>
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