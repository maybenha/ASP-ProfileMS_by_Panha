<%@ Page Title="Employee List" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EmployeeList.aspx.cs" Inherits="BophaKhmer.EmployeeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kantumruy+Pro:wght@300;400;500;600;700&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --glass-bg:        rgba(219, 234, 254, 0.40);
            --glass-border:    rgba(147, 197, 253, 0.60);
            --glass-shadow:    0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur:      blur(14px);

            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
            --blue-200: #93c5fd;
            --blue-100: #dbeafe;

            --c-indigo: #4f46e5;
            --c-teal:   #0d9488;
            --c-amber:  #d97706;
            --c-rose:   #e11d48;
        }

        /* Fixed viewport base */
        html, body { height: 100%; overflow: hidden; }

        .main-content {
            height: 100vh !important;
            overflow: hidden !important;
            padding-right: var(--sidebar-width);
        }

        /* Pure white content area */
        .content-area {
            height: calc(100vh - 70px - 53px);
            padding: 18px !important;
            overflow: hidden !important;
            background: #ffffff;
            display: flex;
            flex-direction: column;
        }

        /* Outer stroked frame */
        .page-frame {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            background: #ffffff;
            border: 3px solid #ffffff;
            outline: 2px solid var(--blue-500);
            outline-offset: -6px;
            border-radius: 28px;
            box-shadow:
                0 10px 40px rgba(11, 26, 74, 0.08),
                inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px;
            overflow: hidden;
        }

        /* Inner layout */
        .page-layout {
            display: flex;
            flex-direction: column;
            height: 100%;
            gap: 18px;
        }

        /* Header */
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            flex-shrink: 0;
        }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .page-subtitle { color: var(--blue-600); font-weight: 500; font-size: 0.85rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
            transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); color: #fff; transform: translateY(-1px); }

        /* Glass Cards */
        .glass-card {
            background: var(--glass-bg);
            backdrop-filter: var(--glass-blur);
            -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border);
            border-radius: 18px;
            box-shadow: var(--glass-shadow);
            padding: 20px;
        }

        .filter-card {
            flex-shrink: 0;
            border-color: var(--c-indigo); /* Colorful stroke */
        }

        .table-card {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            border-color: var(--c-teal); /* Colorful stroke */
            padding: 20px 20px 10px 20px;
        }

        /* Filter Labels */
        .filter-label {
            display: inline-block;
            font-size: 0.7rem;
            font-weight: 700;
            letter-spacing: 0.3px;
            text-transform: uppercase;
            padding: 2px 8px;
            border-radius: 999px;
            color: #fff;
            background: var(--blue-500);
            margin-bottom: 6px;
        }

        /* Form Controls */
        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 10px;
            font-size: 0.85rem;
            background: rgba(255, 255, 255, 0.7);
            transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
            background: #fff;
        }

        /* Table */
        .table-responsive {
            flex: 1;
            min-height: 0;
            overflow-y: auto;
            border-radius: 12px;
            border: 1px solid rgba(147, 197, 253, 0.3);
            background: rgba(255,255,255,0.4);
        }

        .table-custom {
            margin-bottom: 0;
            font-size: 0.85rem;
            white-space: nowrap;
        }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85);
            color: var(--blue-700);
            font-weight: 700;
            font-size: 0.75rem;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px;
            position: sticky;
            top: 0;
            z-index: 10;
            backdrop-filter: blur(4px);
        }
        .table-custom tbody td {
            vertical-align: middle;
            border-bottom: 1px solid rgba(147, 197, 253, 0.2);
            color: var(--blue-800);
            padding: 12px;
            background: transparent;
        }
        .table-custom tbody tr:hover td {
            background: rgba(219, 234, 254, 0.3);
        }

        .avatar-sm {
            width: 40px; height: 40px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid var(--blue-200);
            box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        }

        /* Status Badges */
        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .bg-success { background-color: #10b981 !important; }
        .bg-danger { background-color: #ef4444 !important; }
        .bg-warning { background-color: #f59e0b !important; color: #fff !important; }
        .bg-secondary { background-color: #64748b !important; }
        .bg-info { background-color: #0ea5e9 !important; color: #fff !important; }

        /* Pagination */
        .pagination-wrap {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 12px;
            flex-shrink: 0;
        }
        .pagination .page-link {
            border-radius: 8px; margin: 0 3px; color: var(--blue-600);
            border: 1px solid transparent; font-weight: 600; font-size: 0.8rem;
        }
        .pagination .page-item.active .page-link {
            background-color: var(--blue-600); color: #fff;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
        }
        .pagination .page-link:hover { background-color: var(--blue-100); color: var(--blue-800); }

        /* Action Buttons */
        .btn-action {
            width: 32px; height: 32px; padding: 0;
            display: inline-flex; align-items: center; justify-content: center;
            border-radius: 8px; border: 1px solid rgba(0,0,0,0.05);
            background: #fff; transition: 0.2s;
        }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,0,0,0.1); }

        /* Scrollbar Styling */
        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-track { background: transparent; }
        .table-responsive::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }
        .table-responsive::-webkit-scrollbar-thumb:hover { background: var(--blue-500); }


                /* Colored Action Buttons */
        .btn-action {
            width: 34px; height: 34px; padding: 0;
            display: inline-flex; align-items: center; justify-content: center;
            border-radius: 8px; border: none; color: #fff !important;
            transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 10px rgba(0,0,0,0.2); }
        
        .btn-view { background: linear-gradient(135deg, #3b82f6, #2563eb); } /* Blue */
        .btn-edit { background: linear-gradient(135deg, #f59e0b, #d97706); } /* Amber */
        .btn-status { background: linear-gradient(135deg, #ef4444, #b91c1c); } /* Red */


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
        <div class="page-layout">
            
            <!-- HEADER -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">Employee Management</h4>
                    <p class="khmer-text page-subtitle">គ្រប់គ្រងព័ត៌មានបុគ្គលិកទាំងអស់</p>
                </div>
                <a href="CreateEmployee.aspx" class="btn btn-primary rounded-pill">
                    <i class="bi bi-person-plus-fill me-2"></i>Add New Employee
                </a>
            </div>

            <!-- FILTERS -->
            <div class="glass-card filter-card">
                <div class="row g-3 align-items-end">
                    <div class="col-md-3">
                        <span class="filter-label" style="background:#4f46e5;">Search</span>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="ID or Name..."></asp:TextBox>
                    </div>
                    <div class="col-md-2">
                        <span class="filter-label" style="background:#0d9488;">Department</span>
                        <asp:DropDownList ID="ddlDepartment" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <span class="filter-label" style="background:#d97706;">Emp. Status</span>
                        <asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Inactive</asp:ListItem>
                            <asp:ListItem>Resigned</asp:ListItem>
                            <asp:ListItem>On Leave</asp:ListItem>
                            <asp:ListItem>Terminated</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-2">
                        <span class="filter-label" style="background:#e11d48;">Profile Status</span>
                        <asp:DropDownList ID="ddlProfileStatus" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Inactive</asp:ListItem>
                            <asp:ListItem>Graduated</asp:ListItem>
                            <asp:ListItem>Suspended</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3 d-flex gap-2">
                        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary w-50" OnClick="btnSearch_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-outline-secondary w-50" OnClick="btnClear_Click" style="border-radius:8px; font-weight:600; font-size:0.85rem;" />
                    </div>
                </div>
            </div>

            <!-- TABLE -->
            <div class="glass-card table-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Employee</th>
                                <th>ID</th>
                                <th>Department / Position</th>
                                <th>Status</th>
                                <th>Joined Date</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptEmployees" runat="server">
    <ItemTemplate>
        <tr>
            <td>
                <div class="d-flex align-items-center gap-3">
                    <img src='<%# GetProfilePicUrl(Eval("profile_picture")) %>' class="avatar-sm" onerror="this.src='https://cdn-icons-png.flaticon.com/512/3135/3135715.png';" />
                    <div>
                        <div class="fw-bold" style="color:var(--blue-800);"><%# Eval("first_name") %> <%# Eval("last_name") %></div>
                        <div class="text-muted small"><%# Eval("work_email") %></div>
                    </div>
                </div>
            </td>
            <td><span class="badge bg-light text-dark border" style="font-size:0.8rem;"><%# Eval("employee_id") %></span></td>
            <td>
                <div class="fw-medium" style="color:var(--blue-700);"><%# Eval("department") != DBNull.Value ? Eval("department") : "N/A" %></div>
                <div class="text-muted small"><%# Eval("position") != DBNull.Value ? Eval("position") : "N/A" %></div>
            </td>
            <td>
                <span class='badge <%# GetStatusClass(Eval("employment_status")) %>'>
                    <%# Eval("employment_status") != DBNull.Value ? Eval("employment_status") : Eval("profile_status") %>
                </span>
            </td>
            <td><%# Eval("created_at") != DBNull.Value ? Convert.ToDateTime(Eval("created_at")).ToString("dd MMM yyyy") : "N/A" %></td>
            <td class="text-end">
                <a href='EmployeeDetails.aspx?id=<%# Eval("employee_id") %>' class="btn btn-action btn-view" title="View Details">
                    <i class="bi bi-eye"></i>
                </a>
                <!-- 🔥 FIX: Redirect to the new Personal Edit Page -->
                <a href='EditEmployeePersonal.aspx?id=<%# Eval("employee_id") %>' class="btn btn-action btn-edit" title="Edit">
                    <i class="bi bi-pencil"></i>
                </a>
                <asp:LinkButton ID="btnStatus" runat="server" CssClass="btn btn-action btn-status" ToolTip="Change Status" CommandArgument='<%# Eval("employee_id") %>' OnClick="btnStatus_Click">
                    <i class="bi bi-shield-check"></i>
                </asp:LinkButton>
            </td>
        </tr>
    </ItemTemplate>
</asp:Repeater>
                        </tbody>
                    </table>
                </div>

                <!-- PAGINATION -->
                <div class="pagination-wrap">
                    <div class="text-muted small">
                        Showing <asp:Label ID="lblStartRecord" runat="server" Text="0"></asp:Label> to <asp:Label ID="lblEndRecord" runat="server" Text="0"></asp:Label> of <asp:Label ID="lblTotalRecords" runat="server" Text="0"></asp:Label> entries
                    </div>
                    <nav>
                        <ul class="pagination pagination-sm mb-0">
                            <asp:Literal ID="litPagination" runat="server"></asp:Literal>
                        </ul>
                    </nav>
                </div>
            </div>

        </div>
    </div>
</asp:Content>