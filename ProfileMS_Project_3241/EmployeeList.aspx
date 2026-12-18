<%@ Page Title="Employee List" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EmployeeList.aspx.cs" Inherits="BophaKhmer.EmployeeList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kantumruy+Pro:wght@300;400;500;600;700&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>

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

        html, body { height: 100%; overflow: hidden; }

        .main-content {
            height: 100vh !important;
            overflow: hidden !important;
            padding-right: var(--sidebar-width);
        }

        .content-area {
            height: calc(100vh - 70px - 53px);
            padding: 18px !important;
            overflow: hidden !important;
            background: #ffffff;
            display: flex;
            flex-direction: column;
        }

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

        .page-layout {
            display: flex;
            flex-direction: column;
            height: 100%;
            gap: 18px;
        }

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

        .header-actions {
            display: flex;
            align-items: center;
            gap: 10px;
            flex-wrap: wrap;
        }

        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
            transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); color: #fff; transform: translateY(-1px); }

        .btn-export-pdf {
            background: linear-gradient(135deg, #0f766e, #0d9488);
            border: none; color: #fff !important; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
            box-shadow: 0 4px 12px rgba(13, 148, 136, 0.28);
            transition: 0.2s;
        }
        .btn-export-pdf:hover { background: linear-gradient(135deg, #115e59, #0f766e); transform: translateY(-1px); }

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
            border-color: var(--c-indigo);
        }

        .table-card {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            border-color: var(--c-teal);
            padding: 20px 20px 10px 20px;
        }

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

        .search-input-wrap { position: relative; }
        .search-input-wrap .search-icon {
            position: absolute;
            left: 12px;
            top: 50%;
            transform: translateY(-50%);
            color: #64748b;
            pointer-events: none;
        }
        .search-input-wrap .form-control { padding-left: 34px; }

        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 10px;
            font-size: 0.85rem;
            background: rgba(255, 255, 255, 0.82);
            transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
            background: #fff;
        }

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

        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .bg-success { background-color: #10b981 !important; }
        .bg-danger { background-color: #ef4444 !important; }
        .bg-warning { background-color: #f59e0b !important; color: #fff !important; }
        .bg-secondary { background-color: #64748b !important; }
        .bg-info { background-color: #0ea5e9 !important; color: #fff !important; }

        .pagination-wrap {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 12px;
            flex-shrink: 0;
        }
        .pagination .page-link {
            border-radius: 8px; margin: 0 3px; color: var(--blue-600);
            border: 1px solid transparent; font-weight: 600; font-size: 0.8rem; cursor: pointer;
        }
        .pagination .page-item.active .page-link {
            background-color: var(--blue-600); color: #fff;
            box-shadow: 0 2px 8px rgba(37, 99, 235, 0.3);
        }
        .pagination .page-link:hover { background-color: var(--blue-100); color: var(--blue-800); }

        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-track { background: transparent; }
        .table-responsive::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }
        .table-responsive::-webkit-scrollbar-thumb:hover { background: var(--blue-500); }

        .btn-action {
            width: 34px; height: 34px; padding: 0;
            display: inline-flex; align-items: center; justify-content: center;
            border-radius: 8px; border: none; color: #fff !important;
            transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1);
            text-decoration: none;
        }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 10px rgba(0,0,0,0.2); }
        .btn-view { background: linear-gradient(135deg, #3b82f6, #2563eb); }
        .btn-edit { background: linear-gradient(135deg, #f59e0b, #d97706); }
        .btn-status { background: linear-gradient(135deg, #ef4444, #b91c1c); }

        /* Receipt / Statement PDF Preview Modal (matching sample image) */
        #pdfPreviewModal .modal-content {
            border-radius: 18px;
            border: 1px solid #cbd5e1;
            overflow: hidden;
            box-shadow: 0 24px 60px rgba(15, 23, 42, 0.35);
            background: #e2e8f0;
        }
        .pdf-modal-topbar {
            background: #ffffff;
            padding: 14px 20px;
            border-bottom: 1px solid #e2e8f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
        }
        .pdf-topbar-left {
            display: flex;
            align-items: center;
            gap: 12px;
            min-width: 0;
        }
        .pdf-doc-icon {
            width: 36px; height: 36px; border-radius: 9px;
            background: #f1f5f9; border: 1px solid #cbd5e1;
            display: inline-flex; align-items: center; justify-content: center;
            color: #0f172a; font-size: 1.1rem; flex-shrink: 0;
        }
        .pdf-filename {
            font-weight: 700; font-size: 0.95rem; color: #0f172a;
            white-space: nowrap; overflow: hidden; text-overflow: ellipsis;
        }
        .pdf-submeta { font-size: 0.78rem; color: #64748b; }
        .pdf-preview-scroll {
            padding: 20px;
            max-height: 70vh;
            overflow-y: auto;
            display: flex;
            justify-content: center;
        }

        /* Receipt / A4 Sheet styling matching sample image */
        .receipt-sheet {
            width: 100%;
            max-width: 680px;
            background: #ffffff;
            border: 1px solid #cbd5e1;
            border-radius: 4px;
            box-shadow: 0 8px 28px rgba(15, 23, 42, 0.12);
            padding: 28px 26px;
            color: #0f172a;
            font-family: 'Poppins', 'Kantumruy Pro', sans-serif;
        }
        .receipt-title {
            font-size: 1.45rem;
            font-weight: 600;
            line-height: 1.25;
            color: #0f172a;
            margin-bottom: 10px;
        }
        .receipt-header-row {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            gap: 16px;
            margin-bottom: 20px;
        }
        .receipt-org {
            font-size: 0.88rem;
            font-weight: 700;
            color: #1e293b;
            letter-spacing: 0.3px;
            text-transform: uppercase;
        }
        .receipt-meta-right {
            text-align: right;
        }
        .receipt-doc-label {
            font-size: 0.92rem;
            font-weight: 600;
            color: #475569;
            letter-spacing: 0.6px;
            text-transform: uppercase;
        }
        .receipt-date {
            font-size: 0.82rem;
            color: #64748b;
        }

        .receipt-box {
            border: 1px solid #cbd5e1;
            border-radius: 4px;
            overflow: hidden;
            margin-bottom: 18px;
        }
        .receipt-box-table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.8rem;
        }
        .receipt-box-head th {
            background: #eef2f6;
            color: #0f172a;
            font-weight: 700;
            font-size: 0.76rem;
            text-transform: uppercase;
            padding: 10px 12px;
            border-bottom: 1px solid #cbd5e1;
        }
        .receipt-box-sub td {
            background: #f8fafc;
            color: #334155;
            font-weight: 600;
            font-size: 0.72rem;
            text-transform: uppercase;
            letter-spacing: 0.3px;
            padding: 7px 12px;
            border-bottom: 1px solid #e2e8f0;
        }
        .receipt-box-row td {
            padding: 8px 12px;
            border-bottom: 1px solid #f1f5f9;
            color: #1e293b;
            vertical-align: top;
        }
        .receipt-box-total td {
            background: #eef2f6;
            color: #0f172a;
            font-weight: 700;
            font-size: 0.78rem;
            text-transform: uppercase;
            padding: 10px 12px;
            border-top: 1px solid #cbd5e1;
        }
        .receipt-emp-sub {
            display: block;
            font-size: 0.7rem;
            color: #64748b;
        }

        .pdf-modal-footer {
            background: #ffffff;
            padding: 12px 20px;
            border-top: 1px solid #e2e8f0;
            display: flex;
            justify-content: flex-end;
            gap: 10px;
            flex-wrap: wrap;
        }

        @media print {
            body * { visibility: hidden !important; }
            #receiptPrintArea, #receiptPrintArea * { visibility: visible !important; }
            #receiptPrintArea {
                position: fixed;
                left: 0; top: 0;
                width: 100%;
                max-width: none;
                box-shadow: none;
                border: none;
                padding: 12px;
            }
        }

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
                <div class="header-actions">
                    <button type="button" id="btnExportPdf" class="btn btn-export-pdf rounded-pill" onclick="openPdfPreview();">
                        <i class="bi bi-file-earmark-pdf-fill me-2"></i>Export PDF
                    </button>
                    <a href="CreateEmployee.aspx" class="btn btn-primary rounded-pill">
                        <i class="bi bi-person-plus-fill me-2"></i>Add New Employee
                    </a>
                </div>
            </div>

            <!-- FILTERS (Dynamic Search - No Search Button Needed) -->
            <div class="glass-card filter-card">
                <div class="row g-3 align-items-end">
                    <div class="col-md-4">
                        <span class="filter-label" style="background:#4f46e5;">Search (Real-Time)</span>
                        <div class="search-input-wrap">
                            <i class="bi bi-search search-icon"></i>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Type Employee ID or Name..."></asp:TextBox>
                        </div>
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
                    <div class="col-md-2 d-flex gap-2">
                        <button type="button" id="btnClearFilters" class="btn btn-outline-secondary w-100"
                            style="border-radius:10px; font-weight:600; font-size:0.85rem; height:38px;"
                            onclick="clearAllFilters();">
                            <i class="bi bi-arrow-counterclockwise me-1"></i>Clear
                        </button>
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
                        <tbody id="empTableBody">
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
                                            <a href='EditEmployeePersonal.aspx?id=<%# Eval("employee_id") %>' class="btn btn-action btn-edit" title="Edit">
                                                <i class="bi bi-pencil"></i>
                                            </a>
                                            <a href='EditEmployeePersonal.aspx?id=<%# Eval("employee_id") %>' class="btn btn-action btn-status" title="Change Status">
                                                <i class="bi bi-shield-check"></i>
                                            </a>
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
                        <ul class="pagination pagination-sm mb-0" id="empPagination">
                            <asp:Literal ID="litPagination" runat="server"></asp:Literal>
                        </ul>
                    </nav>
                </div>
            </div>

        </div>
    </div>

    <!-- Receipt / Statement PDF Preview Modal -->
    <div class="modal fade" id="pdfPreviewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="pdf-modal-topbar">
                    <div class="pdf-topbar-left">
                        <span class="pdf-doc-icon"><i class="bi bi-file-earmark-text"></i></span>
                        <div class="min-width-0">
                            <div class="pdf-filename" id="pdfModalFilename">Employees_Report.pdf</div>
                            <div class="pdf-submeta" id="pdfModalSubmeta">A4 Receipt Report · All Employees</div>
                        </div>
                    </div>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>

                <div class="pdf-preview-scroll">
                    <div class="receipt-sheet" id="receiptPrintArea">
                        <div class="text-center text-muted py-5">
                            <span class="spinner-border spinner-border-sm me-2"></span>Preparing employee receipt…
                        </div>
                    </div>
                </div>

                <div class="pdf-modal-footer">
                    <button type="button" class="btn btn-outline-secondary rounded-pill px-3" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-outline-primary rounded-pill px-3" onclick="window.print();">
                        <i class="bi bi-printer me-1"></i> Print
                    </button>
                    <button type="button" class="btn btn-export-pdf rounded-pill px-4" id="btnDownloadReceiptPdf" onclick="downloadReceiptPdf();">
                        <i class="bi bi-download me-1"></i> Download PDF
                    </button>
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
const EMP_CTRLS = {
    search: '<%= txtSearch.ClientID %>',
    dept: '<%= ddlDepartment.ClientID %>',
    empStatus: '<%= ddlEmpStatus.ClientID %>',
    profileStatus: '<%= ddlProfileStatus.ClientID %>',
    lblStart: '<%= lblStartRecord.ClientID %>',
    lblEnd: '<%= lblEndRecord.ClientID %>',
    lblTotal: '<%= lblTotalRecords.ClientID %>'
};

let searchDebounceTimer = null;
let lastExportPayload = null;
let currentAjaxPage = 1;

function getFilterParams(page) {
    const q = (document.getElementById(EMP_CTRLS.search)?.value || '').trim();
    const dept = document.getElementById(EMP_CTRLS.dept)?.value || '';
    const empStatus = document.getElementById(EMP_CTRLS.empStatus)?.value || '';
    const profileStatus = document.getElementById(EMP_CTRLS.profileStatus)?.value || '';

    const params = new URLSearchParams();
    params.set('q', q);
    params.set('dept', dept);
    params.set('empStatus', empStatus);
    params.set('profileStatus', profileStatus);
    if (page != null) params.set('page', String(page));
    return params;
}

function fetchEmployees(page) {
    currentAjaxPage = page || 1;
    const params = getFilterParams(currentAjaxPage);
    params.set('ajax', '1');

    fetch(window.location.pathname + '?' + params.toString(), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Search failed'); return r.json(); })
        .then(data => {
            renderEmployeeRows(data.rows || []);
            document.getElementById(EMP_CTRLS.lblStart).textContent = data.startRecord ?? 0;
            document.getElementById(EMP_CTRLS.lblEnd).textContent = data.endRecord ?? 0;
            document.getElementById(EMP_CTRLS.lblTotal).textContent = data.totalRecords ?? 0;
            renderPagination(data.page || 1, data.totalPages || 0);
        })
        .catch(err => console.error(err));
}

function renderEmployeeRows(rows) {
    const tbody = document.getElementById('empTableBody');
    if (!tbody) return;

    if (!rows.length) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center text-muted py-4">' +
            '<i class="bi bi-search me-2"></i>No matching employees found.</td></tr>';
        return;
    }

    tbody.innerHTML = rows.map(r => {
        const fullName = escapeHtml((r.first_name || '') + ' ' + (r.last_name || '')).trim();
        const email = escapeHtml(r.work_email || '');
        const empId = escapeHtml(r.employee_id || '');
        const dept = escapeHtml(r.department || 'N/A');
        const pos = escapeHtml(r.position || 'N/A');
        const statusText = escapeHtml(r.display_status || 'N/A');
        const statusClass = escapeHtml(r.status_class || 'bg-secondary');
        const joined = escapeHtml(r.joined_date || 'N/A');
        const pic = escapeHtml(r.profile_pic_url || 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png');

        return '<tr>' +
            '<td><div class="d-flex align-items-center gap-3">' +
            '<img src="' + pic + '" class="avatar-sm" onerror="this.src=\'https://cdn-icons-png.flaticon.com/512/3135/3135715.png\';" />' +
            '<div><div class="fw-bold" style="color:var(--blue-800);">' + fullName + '</div>' +
            '<div class="text-muted small">' + email + '</div></div></div></td>' +
            '<td><span class="badge bg-light text-dark border" style="font-size:0.8rem;">' + empId + '</span></td>' +
            '<td><div class="fw-medium" style="color:var(--blue-700);">' + dept + '</div>' +
            '<div class="text-muted small">' + pos + '</div></td>' +
            '<td><span class="badge ' + statusClass + '">' + statusText + '</span></td>' +
            '<td>' + joined + '</td>' +
            '<td class="text-end">' +
            '<a href="EmployeeDetails.aspx?id=' + encodeURIComponent(r.employee_id) + '" class="btn btn-action btn-view me-1" title="View Details"><i class="bi bi-eye"></i></a>' +
            '<a href="EditEmployeePersonal.aspx?id=' + encodeURIComponent(r.employee_id) + '" class="btn btn-action btn-edit me-1" title="Edit"><i class="bi bi-pencil"></i></a>' +
            '<a href="EditEmployeePersonal.aspx?id=' + encodeURIComponent(r.employee_id) + '" class="btn btn-action btn-status" title="Change Status"><i class="bi bi-shield-check"></i></a>' +
            '</td></tr>';
    }).join('');
}

function renderPagination(currentPage, totalPages) {
    const ul = document.getElementById('empPagination');
    if (!ul) return;
    if (totalPages <= 1) {
        ul.innerHTML = '';
        return;
    }

    let html = '<li class="page-item ' + (currentPage === 1 ? 'disabled' : '') + '">' +
        '<a class="page-link" href="javascript:void(0)" onclick="if(' + currentPage + '>1) fetchEmployees(' + (currentPage - 1) + ')">Previous</a></li>';

    for (let i = 1; i <= totalPages; i++) {
        html += '<li class="page-item ' + (currentPage === i ? 'active' : '') + '">' +
            '<a class="page-link" href="javascript:void(0)" onclick="fetchEmployees(' + i + ')">' + i + '</a></li>';
    }

    html += '<li class="page-item ' + (currentPage === totalPages ? 'disabled' : '') + '">' +
        '<a class="page-link" href="javascript:void(0)" onclick="if(' + currentPage + '<' + totalPages + ') fetchEmployees(' + (currentPage + 1) + ')">Next</a></li>';

    ul.innerHTML = html;
}

function clearAllFilters() {
    document.getElementById(EMP_CTRLS.search).value = '';
    document.getElementById(EMP_CTRLS.dept).selectedIndex = 0;
    document.getElementById(EMP_CTRLS.empStatus).selectedIndex = 0;
    document.getElementById(EMP_CTRLS.profileStatus).selectedIndex = 0;
    fetchEmployees(1);
}

// ---------- RECEIPT PDF PREVIEW & EXPORT ----------
function openPdfPreview() {
    const modal = bootstrap.Modal.getOrCreateInstance(document.getElementById('pdfPreviewModal'));
    document.getElementById('receiptPrintArea').innerHTML =
        '<div class="text-center text-muted py-5"><span class="spinner-border spinner-border-sm me-2"></span>Loading employee roster…</div>';
    modal.show();

    const params = getFilterParams(null);
    params.set('exportAll', '1');

    fetch(window.location.pathname + '?' + params.toString(), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load employees for PDF'); return r.json(); })
        .then(data => {
            lastExportPayload = data;
            renderReceiptPreview(data);
        })
        .catch(err => {
            document.getElementById('receiptPrintArea').innerHTML =
                '<div class="text-danger text-center py-4">' + escapeHtml(err.message) + '</div>';
        });
}

function renderReceiptPreview(data) {
    const emps = data.employees || [];
    const sum = data.summary || {};
    const now = new Date();
    const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const fullMonths = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    const stampShort = monthNames[now.getMonth()] + '_' + now.getFullYear();
    const stampReadable = fullMonths[now.getMonth()] + ' ' + now.getFullYear();

    document.getElementById('pdfModalFilename').textContent = 'Employees_Report_' + stampShort + '.pdf';
    document.getElementById('pdfModalSubmeta').textContent = 'A4 Receipt Report · ' + stampReadable + ' (' + emps.length + ' employees)';

    const empRowsHtml = emps.length
        ? emps.map((e, idx) => {
            const fullName = escapeHtml((e.first_name || '') + ' ' + (e.last_name || '')).trim();
            const email = escapeHtml(e.work_email || 'No email');
            const empId = escapeHtml(e.employee_id || '');
            const deptPos = escapeHtml((e.department || 'N/A') + ' · ' + (e.position || 'N/A'));
            const status = escapeHtml(e.display_status || 'N/A');
            const joined = escapeHtml(e.joined_date || 'N/A');

            return '<tr class="receipt-box-row">' +
                '<td><strong>' + (idx + 1) + '. ' + fullName + '</strong> <span class="text-muted">(' + empId + ')</span>' +
                '<span class="receipt-emp-sub">' + email + '</span></td>' +
                '<td>' + deptPos + '<span class="receipt-emp-sub">Joined: ' + joined + '</span></td>' +
                '<td class="text-end fw-semibold">' + status + '</td>' +
                '</tr>';
        }).join('')
        : '<tr class="receipt-box-row"><td colspan="3" class="text-center text-muted py-3">No employees match the current filter.</td></tr>';

    const html =
        '<div class="receipt-title">Employee Directory<br/>Statement (Receipt)</div>' +
        '<div class="receipt-header-row">' +
        '  <div class="receipt-org">[ BOPHAKHMER HR<br/>MANAGEMENT ]</div>' +
        '  <div class="receipt-meta-right">' +
        '    <div class="receipt-doc-label">EMPLOYEE ROSTER</div>' +
        '    <div class="receipt-date">' + escapeHtml(stampReadable) + '</div>' +
        '  </div>' +
        '</div>' +

        '<!-- Summary Box (Sample Image Style) -->' +
        '<div class="receipt-box">' +
        '  <table class="receipt-box-table">' +
        '    <thead><tr class="receipt-box-head">' +
        '      <th>WORKFORCE &amp; STATUS</th>' +
        '      <th class="text-end">[ FILTERED ]</th>' +
        '      <th class="text-end">[ OVERALL ]</th>' +
        '    </tr></thead>' +
        '    <tbody>' +
        '      <tr class="receipt-box-sub"><td colspan="3">HEADCOUNT SUMMARY</td></tr>' +
        '      <tr class="receipt-box-row"><td>Active Employees</td><td class="text-end">' + (sum.active ?? 0) + '</td><td class="text-end">' + (sum.overallActive ?? 0) + '</td></tr>' +
        '      <tr class="receipt-box-row"><td>Inactive / On Leave</td><td class="text-end">' + (sum.inactiveOrLeave ?? 0) + '</td><td class="text-end">' + (sum.overallInactive ?? 0) + '</td></tr>' +
        '      <tr class="receipt-box-row"><td>Resigned / Terminated</td><td class="text-end">' + (sum.resignedOrTerminated ?? 0) + '</td><td class="text-end">' + (sum.overallResigned ?? 0) + '</td></tr>' +
        '      <tr class="receipt-box-row"><td>Departments Represented</td><td class="text-end">' + (sum.departmentsCount ?? 0) + '</td><td class="text-end">' + (sum.overallDepartments ?? 0) + '</td></tr>' +
        '      <tr class="receipt-box-total"><td>TOTAL EMPLOYEES LISTED</td><td class="text-end">' + emps.length + '</td><td class="text-end">' + (sum.overallTotal ?? emps.length) + '</td></tr>' +
        '    </tbody>' +
        '  </table>' +
        '</div>' +

        '<!-- Full Employee Roster Box -->' +
        '<div class="receipt-box mb-0">' +
        '  <table class="receipt-box-table">' +
        '    <thead><tr class="receipt-box-head">' +
        '      <th>EMPLOYEE LIST</th>' +
        '      <th>[ DEPT / POSITION ]</th>' +
        '      <th class="text-end">[ STATUS ]</th>' +
        '    </tr></thead>' +
        '    <tbody>' +
        '      <tr class="receipt-box-sub"><td colspan="3">ALL MATCHING EMPLOYEES</td></tr>' +
        empRowsHtml +
        '      <tr class="receipt-box-total"><td>TOTAL EMPLOYEES EXPORTED</td><td></td><td class="text-end">' + emps.length + '</td></tr>' +
        '    </tbody>' +
        '  </table>' +
        '</div>';

    document.getElementById('receiptPrintArea').innerHTML = html;
}

function downloadReceiptPdf() {
    if (!lastExportPayload) return;
    if (!window.jspdf || !window.jspdf.jsPDF) {
        window.print();
        return;
    }

    const { jsPDF } = window.jspdf;
    const doc = new jsPDF({ orientation: 'portrait', unit: 'mm', format: 'a4' });
    const emps = lastExportPayload.employees || [];
    const sum = lastExportPayload.summary || {};

    const now = new Date();
    const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    const fullMonths = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
    const fileName = 'Employees_Report_' + monthNames[now.getMonth()] + '_' + now.getFullYear() + '.pdf';
    const readableDate = fullMonths[now.getMonth()] + ' ' + now.getFullYear();

    const left = 18;
    const right = 192;
    const width = right - left;
    let y = 20;

    // Header
    doc.setFont('helvetica', 'normal');
    doc.setFontSize(18);
    doc.setTextColor(15, 23, 42);
    doc.text('Employee Directory (A4)', left, y);
    y += 9;

    doc.setFont('helvetica', 'bold');
    doc.setFontSize(10);
    doc.setTextColor(30, 41, 59);
    doc.text('[ BOPHAKHMER HR MANAGEMENT ]', left, y);

    doc.setFont('helvetica', 'normal');
    doc.setFontSize(10);
    doc.setTextColor(71, 85, 105);
    doc.text('EMPLOYEE ROSTER', right, y, { align: 'right' });
    y += 5;
    doc.setFontSize(8.5);
    doc.text(readableDate, right, y, { align: 'right' });
    y += 7;

    // Helper for receipt-style table box
    function drawBoxHeader(col1, col2, col3, subLabel) {
        doc.setFillColor(238, 242, 246);
        doc.setDrawColor(203, 213, 225);
        doc.rect(left, y, width, 9, 'FD');
        doc.setFont('helvetica', 'bold');
        doc.setFontSize(8);
        doc.setTextColor(15, 23, 42);
        doc.text(col1, left + 3, y + 5.8);
        doc.text(col2, left + 108, y + 5.8);
        doc.text(col3, right - 3, y + 5.8, { align: 'right' });
        y += 9;

        if (subLabel) {
            doc.setFillColor(248, 250, 252);
            doc.rect(left, y, width, 7, 'FD');
            doc.setFont('helvetica', 'bold');
            doc.setFontSize(7.2);
            doc.setTextColor(51, 65, 85);
            doc.text(subLabel, left + 3, y + 4.8);
            y += 7;
        }
    }

    // Box 1: Summary
    drawBoxHeader('WORKFORCE & STATUS', '[ FILTERED ]', '[ OVERALL ]', 'HEADCOUNT SUMMARY');
    const summaryRows = [
        ['Active Employees', String(sum.active ?? 0), String(sum.overallActive ?? 0)],
        ['Inactive / On Leave', String(sum.inactiveOrLeave ?? 0), String(sum.overallInactive ?? 0)],
        ['Resigned / Terminated', String(sum.resignedOrTerminated ?? 0), String(sum.overallResigned ?? 0)],
        ['Departments Represented', String(sum.departmentsCount ?? 0), String(sum.overallDepartments ?? 0)]
    ];
    summaryRows.forEach(r => {
        doc.setFillColor(255, 255, 255);
        doc.setDrawColor(226, 232, 240);
        doc.rect(left, y, width, 7.5, 'FD');
        doc.setFont('helvetica', 'normal');
        doc.setFontSize(8.2);
        doc.setTextColor(30, 41, 59);
        doc.text(r[0], left + 3, y + 5);
        doc.text(r[1], left + 124, y + 5, { align: 'right' });
        doc.text(r[2], right - 3, y + 5, { align: 'right' });
        y += 7.5;
    });

    // Summary Total
    doc.setFillColor(238, 242, 246);
    doc.setDrawColor(203, 213, 225);
    doc.rect(left, y, width, 8.5, 'FD');
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(8.2);
    doc.setTextColor(15, 23, 42);
    doc.text('TOTAL EMPLOYEES LISTED', left + 3, y + 5.6);
    doc.text(String(emps.length), left + 124, y + 5.6, { align: 'right' });
    doc.text(String(sum.overallTotal ?? emps.length), right - 3, y + 5.6, { align: 'right' });
    y += 14;

    // Box 2: Full Employee Roster
    drawBoxHeader('EMPLOYEE LIST', '[ DEPT / POSITION ]', '[ STATUS ]', 'ALL MATCHING EMPLOYEES');

    emps.forEach((e, idx) => {
        if (y > 272) {
            doc.addPage();
            y = 18;
            drawBoxHeader('EMPLOYEE LIST (CONT.)', '[ DEPT / POSITION ]', '[ STATUS ]', null);
        }

        const rowH = 10.5;
        doc.setFillColor(255, 255, 255);
        doc.setDrawColor(226, 232, 240);
        doc.rect(left, y, width, rowH, 'FD');

        const fullName = ((e.first_name || '') + ' ' + (e.last_name || '')).trim();
        const empLine = (idx + 1) + '. ' + fullName + ' (' + (e.employee_id || '') + ')';
        const subLine = e.work_email || 'No email';
        const deptPos = (e.department || 'N/A') + ' / ' + (e.position || 'N/A');
        const joined = 'Joined: ' + (e.joined_date || 'N/A');
        const status = e.display_status || 'N/A';

        doc.setFont('helvetica', 'bold');
        doc.setFontSize(8);
        doc.setTextColor(15, 23, 42);
        doc.text(empLine.substring(0, 48), left + 3, y + 4.4);

        doc.setFont('helvetica', 'normal');
        doc.setFontSize(7);
        doc.setTextColor(100, 116, 139);
        doc.text(subLine.substring(0, 48), left + 3, y + 8.5);

        doc.setFontSize(7.6);
        doc.setTextColor(30, 41, 59);
        doc.text(deptPos.substring(0, 34), left + 108, y + 4.4);
        doc.setFontSize(6.8);
        doc.setTextColor(100, 116, 139);
        doc.text(joined, left + 108, y + 8.5);

        doc.setFont('helvetica', 'bold');
        doc.setFontSize(7.8);
        doc.setTextColor(15, 23, 42);
        doc.text(status, right - 3, y + 6.2, { align: 'right' });

        y += rowH;
    });

    if (y > 276) {
        doc.addPage();
        y = 18;
    }

    doc.setFillColor(238, 242, 246);
    doc.setDrawColor(203, 213, 225);
    doc.rect(left, y, width, 8.5, 'FD');
    doc.setFont('helvetica', 'bold');
    doc.setFontSize(8.2);
    doc.setTextColor(15, 23, 42);
    doc.text('TOTAL EMPLOYEES EXPORTED', left + 3, y + 5.6);
    doc.text(String(emps.length), right - 3, y + 5.6, { align: 'right' });

    doc.save(fileName);
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}

document.addEventListener('DOMContentLoaded', function () {
    const searchInput = document.getElementById(EMP_CTRLS.search);
    if (searchInput) {
        searchInput.addEventListener('input', function () {
            clearTimeout(searchDebounceTimer);
            searchDebounceTimer = setTimeout(() => fetchEmployees(1), 220);
        });
        searchInput.addEventListener('keydown', function (e) {
            if (e.key === 'Enter') {
                e.preventDefault();
                clearTimeout(searchDebounceTimer);
                fetchEmployees(1);
            }
        });
    }

    [EMP_CTRLS.dept, EMP_CTRLS.empStatus, EMP_CTRLS.profileStatus].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('change', () => fetchEmployees(1));
        }
    });
});
</script>
</asp:Content>