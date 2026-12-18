<%@ Page Title="Departments" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="DepartmentList.aspx.cs" Inherits="BophaKhmer.DepartmentList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a;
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
        
        .dept-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        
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
            border-color: #0d9488;
        }

        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; border-radius: 12px; border: 1px solid rgba(147, 197, 253, 0.3); background: rgba(255,255,255,0.4); }
        .table-custom { margin-bottom: 0; font-size: 0.85rem; white-space: nowrap; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700; font-size: 0.75rem;
            text-transform: uppercase; border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2); color: var(--blue-800); padding: 12px; transition: 0.3s; }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.3); }

        .row-inactive td { background-color: #f8fafc !important; opacity: 0.6; color: #94a3b8 !important; }
        .row-inactive td * { color: #94a3b8 !important; }
        .row-inactive .badge { background: #e2e8f0 !important; color: #64748b !important; border-color: #cbd5e1 !important; }

        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-inactive { background-color: #ef4444 !important; color: #fff; }
        .badge-code { background: #f1f5f9; color: #334155; border: 1px solid #e2e8f0; font-family: monospace; }

        .btn-action {
            width: 36px; height: 36px; padding: 0; display: inline-flex; align-items: center; justify-content: center;
            border-radius: 10px; border: 1px solid rgba(0,0,0,0.05); background: #fff; transition: 0.2s; font-size: 1.1rem;
        }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
        .btn-toggle-active { color: #10b981; background: #ecfdf5; border-color: #a7f3d0; }
        .btn-toggle-inactive { color: #ef4444; background: #fef2f2; border-color: #fecaca; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="dept-layout">
            <div class="page-header">
                <h4 class="page-title">Departments</h4>
                <a href="CreateDepartment.aspx" class="btn btn-primary rounded-pill">
                    <i class="bi bi-plus-lg me-2"></i>Add Department
                </a>
            </div>

            <div class="glass-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Code</th>
                                <th>Name</th>
                                <th>Description</th>
                                <th>Status</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptDept" runat="server">
                                <ItemTemplate>
                                    <tr class='<%# Eval("department_status").ToString() == "Active" ? "" : "row-inactive" %>'>
                                        <td><span class="badge badge-code"><%# Eval("department_code") %></span></td>
                                        <td class="fw-bold"><%# Eval("department_name") %></td>
                                        <td class="text-muted small"><%# Eval("description") %></td>
                                        <td>
                                            <span class='badge <%# Eval("department_status").ToString() == "Active" ? "badge-active" : "badge-inactive" %>'>
                                                <i class='<%# Eval("department_status").ToString() == "Active" ? "bi bi-check-circle-fill me-1" : "bi bi-x-circle-fill me-1" %>'></i>
                                                <%# Eval("department_status") %>
                                            </span>
                                        </td>
                                        <td class="text-end">
                                            <asp:LinkButton ID="btnToggle" runat="server" 
                                                CssClass='<%# Eval("department_status").ToString() == "Active" ? "btn btn-action btn-toggle-active" : "btn btn-action btn-toggle-inactive" %>' 
                                                CommandArgument='<%# Eval("department_id") %>' 
                                                OnClientClick="return confirmToggle(this);" 
                                                OnClick="btnToggle_Click">
                                                <i class='<%# Eval("department_status").ToString() == "Active" ? "bi bi-toggle-on" : "bi bi-toggle-off" %>'></i>
                                            </asp:LinkButton>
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

    <script>
// @ts-nocheck
function confirmToggle(btn) {
    var isActive = btn.className.indexOf('btn-toggle-active') > -1;
    var titleText = isActive ? 'Disable Department?' : 'Enable Department?';
    var confirmColor = isActive ? '#ef4444' : '#10b981';
    var confirmText = isActive ? 'Yes, disable it' : 'Yes, enable it';

    Swal.fire({
        title: titleText,
        text: isActive
            ? "This department will be marked as inactive. Employees linked to it may be affected."
            : "This department will be re-activated and available for use.",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: confirmColor,
        cancelButtonColor: '#64748b',
        confirmButtonText: confirmText
    }).then((result) => {
        if (result.isConfirmed) {
            // Returning true triggers the ASP.NET LinkButton's postback naturally
            __doPostBack(btn.name, '');
        }
    });

    // Prevent the immediate postback so SweetAlert can show first
    return false;
}
</script>
</asp:Content>