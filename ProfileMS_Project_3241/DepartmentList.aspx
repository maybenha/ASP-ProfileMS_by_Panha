<%@ Page Title="Departments" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="DepartmentList.aspx.cs" Inherits="BophaKhmer.DepartmentList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
        }

        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }

        .dept-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 14px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; flex-wrap: wrap; gap: 10px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s; text-decoration: none;
            display: inline-flex; align-items: center; gap: 6px;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        /* Sample UI 2: Filter Card */
        .directory-filter-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 16px 20px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            flex-shrink: 0;
        }
        .filter-top-row {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 14px; flex-wrap: wrap; gap: 10px;
        }
        .directory-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 5px 14px; border-radius: 10px;
            border: 1.5px solid #3b82f6; color: #1d4ed8;
            font-weight: 700; font-size: 0.85rem; background: #fff;
        }
        .realtime-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 12px; border-radius: 999px;
            background: #ecfdf5; border: 1px solid #a7f3d0;
            color: #059669; font-weight: 700; font-size: 0.78rem;
        }
        .realtime-dot { width: 7px; height: 7px; border-radius: 50%; background: #10b981; display: inline-block; }

        .filter-grid { display: grid; grid-template-columns: 1.6fr 1fr 1fr; gap: 12px; }
        .filter-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700; margin-bottom: 6px;
        }
        .filter-input, .filter-select {
            width: 100%; height: 40px; border: 1.5px solid #cbd5e1;
            border-radius: 10px; padding: 0 12px; font-size: 0.85rem; color: #0f172a; background: #fff;
        }
        .filter-input:focus, .filter-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.14);
        }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b; }
        .search-wrap .filter-input { padding-left: 34px; }

        /* Sample UI 2: Directory Table Card */
        .directory-table-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow: hidden;
        }
        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; padding: 0 20px; }
        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .table-custom { width: 100%; margin-bottom: 0; font-size: 0.86rem; white-space: nowrap; border-collapse: collapse; }
        .table-custom thead th {
            position: sticky; top: 0; background: #ffffff; z-index: 2;
            font-size: 0.72rem; font-weight: 800; color: #1d4ed8;
            text-transform: uppercase; letter-spacing: 0.04em;
            padding: 16px 10px 12px; border-bottom: 1.5px solid #93c5fd; text-align: left;
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid #f1f5f9; color: #334155; padding: 14px 10px; transition: 0.2s; }
        .table-custom tbody tr:hover td { background: #f8fafc; }

        .row-inactive td { background-color: #f8fafc !important; opacity: 0.72; }

        .badge-code {
            display: inline-block;
            background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.74rem;
            padding: 4px 12px; border-radius: 999px;
            letter-spacing: 0.03em;
        }
        .badge-active {
            display: inline-flex; align-items: center; gap: 5px;
            background: #dcfce7; color: #15803d;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-inactive {
            display: inline-flex; align-items: center; gap: 5px;
            background: #fee2e2; color: #dc2626;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }

        /* Sample UI 2: Deactivate / Activate Action Pill Buttons */
        .btn-action-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 6px 14px; border-radius: 10px;
            font-weight: 700; font-size: 0.78rem;
            text-decoration: none; transition: 0.15s; cursor: pointer;
        }
        .btn-toggle-active {
            background: #ecfeff; border: 1px solid #99f6e4; color: #0f766e;
        }
        .btn-toggle-active:hover {
            background: #0d9488; border-color: #0d9488; color: #ffffff;
        }
        .btn-toggle-inactive {
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
        }
        .btn-toggle-inactive:hover {
            background: #2563eb; border-color: #2563eb; color: #ffffff;
        }

        .table-footer {
            padding: 12px 20px; border-top: 1px solid #f1f5f9;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 0.82rem; color: #64748b; background: #fff;
        }
        .page-badge {
            width: 30px; height: 30px; border-radius: 8px;
            background: #2563eb; color: #fff; font-weight: 700;
            display: inline-flex; align-items: center; justify-content: center;
        }

        /* Sample UI 1: Confirm Popup Modal */
        #uiConfirmModal {
            z-index: 1080 !important;
            background: rgba(15, 23, 42, 0.45);
            backdrop-filter: blur(2px);
        }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content {
            border-radius: 24px;
            border: 2px solid #3b82f6;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28);
            padding: 28px 24px 24px;
            text-align: center;
            background: #ffffff;
        }
        .confirm-icon-circle {
            width: 72px; height: 72px; border-radius: 50%;
            background: #dbeafe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center;
            margin: 0 auto 18px;
        }
        .confirm-icon-circle.is-danger { background: #fee2e2; color: #ef4444; }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px;
            transition: 0.15s; min-width: 115px;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }
        .btn-confirm-ok.is-danger { background: #ef4444; box-shadow: 0 8px 20px rgba(239, 68, 68, 0.35); }
        .btn-confirm-ok.is-danger:hover { background: #dc2626; }

        @media (max-width: 992px) {
            .filter-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="dept-layout">
            <div class="page-header">
                <div>
                    <h4 class="page-title">Departments</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ការគ្រប់គ្រងផ្នែក និងនាយកដ្ឋាន</p>
                </div>
                <a href="CreateDepartment.aspx" class="btn-primary-ui">
                    <i class="bi bi-plus-lg"></i> Add Department
                </a>
            </div>

            <!-- Sample UI 2: Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-diagram-3-fill"></i> Department Directory
                    </span>
                    <span class="realtime-pill">
                        <span class="realtime-dot"></span> Real-Time Filter
                    </span>
                </div>
                <div class="filter-grid">
                    <div>
                        <span class="filter-label-pill"><i class="bi bi-search"></i> Search</span>
                        <div class="search-wrap">
                            <i class="bi bi-search"></i>
                            <input type="text" id="deptSearchInput" class="filter-input" placeholder="Department name, code, description..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Status</span>
                        <select id="deptStatusFilter" class="filter-select">
                            <option value="">All Status</option>
                            <option value="Active">Active</option>
                            <option value="Inactive">Inactive</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="deptSortBy" class="filter-select">
                            <option value="az">Department Name (A → Z)</option>
                            <option value="za">Department Name (Z → A)</option>
                            <option value="code">Code (A → Z)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Sample UI 2: Directory Table Card -->
            <div class="directory-table-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Code</th>
                                <th>Department Name</th>
                                <th>Description</th>
                                <th>Status</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="deptTableBody">
                            <asp:Repeater ID="rptDept" runat="server">
                                <ItemTemplate>
                                    <tr class='dept-row <%# Eval("department_status").ToString() == "Active" ? "" : "row-inactive" %>'
                                        data-code='<%# HttpUtility.HtmlAttributeEncode(Eval("department_code").ToString()) %>'
                                        data-name='<%# HttpUtility.HtmlAttributeEncode(Eval("department_name").ToString()) %>'
                                        data-desc='<%# HttpUtility.HtmlAttributeEncode(Eval("description") != DBNull.Value ? Eval("description").ToString() : "") %>'
                                        data-status='<%# HttpUtility.HtmlAttributeEncode(Eval("department_status").ToString()) %>'>
                                        <td><span class="badge-code"><%# Eval("department_code") %></span></td>
                                        <td class="fw-bold" style="color:#0f172a;"><%# Eval("department_name") %></td>
                                        <td class="text-muted small" style="white-space:normal; max-width:340px;"><%# Eval("description") %></td>
                                        <td>
                                            <span class='<%# Eval("department_status").ToString() == "Active" ? "badge-active" : "badge-inactive" %>'>
                                                <i class='<%# Eval("department_status").ToString() == "Active" ? "bi bi-check-circle-fill" : "bi bi-x-circle-fill" %>'></i>
                                                <%# Eval("department_status") %>
                                            </span>
                                        </td>
                                        <td class="text-end">
                                            <asp:LinkButton ID="btnToggle" runat="server"
                                                CssClass='<%# Eval("department_status").ToString() == "Active" ? "btn-action-pill btn-toggle-active" : "btn-action-pill btn-toggle-inactive" %>'
                                                CommandArgument='<%# Eval("department_id") %>'
                                                OnClientClick="return confirmToggle(this);"
                                                OnClick="btnToggle_Click">
                                                <i class="bi bi-power"></i>
                                                <%# Eval("department_status").ToString() == "Active" ? "Deactivate" : "Activate" %>
                                            </asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <div class="table-footer">
                    <span id="deptCountText">Showing 0 departments</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- SAMPLE UI 1: CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle" id="uiConfirmIconWrap"></div>
                <h5 class="confirm-title" id="uiConfirmTitle">Confirm Action</h5>
                <p class="confirm-desc" id="uiConfirmDesc">Are you sure you want to proceed?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Confirm</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
const CONFIRM_ICONS = {
    power: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M13 3h-2v10h2V3zm4.83 2.17-1.42 1.42A6.92 6.92 0 0 1 19 12c0 3.87-3.13 7-7 7s-7-3.13-7-7c0-2.05.88-3.89 2.29-5.17L5.87 5.41A8.96 8.96 0 0 0 3 12c0 4.97 4.03 9 9 9s9-4.03 9-9c0-2.74-1.23-5.19-3.17-6.83z"/></svg>',
    check: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z"/></svg>'
};

let pendingToggleBtn = null;

function confirmToggle(btn) {
    if (btn.getAttribute('data-confirmed') === 'true') {
        btn.removeAttribute('data-confirmed');
        return true;
    }

    const isActive = btn.className.indexOf('btn-toggle-active') > -1;
    const row = btn.closest('tr.dept-row');
    const deptName = row ? (row.dataset.name || 'this department') : 'this department';

    const iconWrap = document.getElementById('uiConfirmIconWrap');
    const titleEl = document.getElementById('uiConfirmTitle');
    const descEl = document.getElementById('uiConfirmDesc');
    const yesBtn = document.getElementById('uiConfirmYesBtn');

    if (isActive) {
        titleEl.textContent = 'Confirm Deactivate Department';
        descEl.textContent = 'Are you sure you want to deactivate "' + deptName + '"? Employees linked to it may be affected.';
        yesBtn.textContent = 'Yes, Deactivate';
        iconWrap.innerHTML = CONFIRM_ICONS.power;
        iconWrap.classList.add('is-danger');
        yesBtn.classList.add('is-danger');
    } else {
        titleEl.textContent = 'Confirm Activate Department';
        descEl.textContent = 'Are you sure you want to re-activate "' + deptName + '"?';
        yesBtn.textContent = 'Yes, Activate';
        iconWrap.innerHTML = CONFIRM_ICONS.check;
        iconWrap.classList.remove('is-danger');
        yesBtn.classList.remove('is-danger');
    }

    pendingToggleBtn = btn;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
    return false;
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (!pendingToggleBtn) return;

        const btn = pendingToggleBtn;
        pendingToggleBtn = null;

        const href = btn.getAttribute('href') || '';
        const match = href.match(/__doPostBack\('([^']*)'\s*,\s*'([^']*)'\)/);
        if (match) {
            __doPostBack(match[1], match[2]);
        } else {
            btn.setAttribute('data-confirmed', 'true');
            btn.click();
        }
    });

    ['deptSearchInput', 'deptStatusFilter', 'deptSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyDeptFilters);
            el.addEventListener('change', applyDeptFilters);
        }
    });

    applyDeptFilters();
});

function applyDeptFilters() {
    const tbody = document.getElementById('deptTableBody');
    const countText = document.getElementById('deptCountText');
    if (!tbody) return;

    const q = (document.getElementById('deptSearchInput')?.value || '').trim().toLowerCase();
    const statusVal = document.getElementById('deptStatusFilter')?.value || '';
    const sortVal = document.getElementById('deptSortBy')?.value || 'az';

    const rows = Array.from(tbody.querySelectorAll('tr.dept-row'));
    rows.sort((a, b) => {
        if (sortVal === 'za') return (b.dataset.name || '').toLowerCase().localeCompare((a.dataset.name || '').toLowerCase());
        if (sortVal === 'code') return (a.dataset.code || '').toLowerCase().localeCompare((b.dataset.code || '').toLowerCase());
        return (a.dataset.name || '').toLowerCase().localeCompare((b.dataset.name || '').toLowerCase());
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const code = (r.dataset.code || '').toLowerCase();
        const name = (r.dataset.name || '').toLowerCase();
        const desc = (r.dataset.desc || '').toLowerCase();
        const status = r.dataset.status || '';

        const matchQ = !q || code.includes(q) || name.includes(q) || desc.includes(q);
        const matchStatus = !statusVal || status === statusVal;
        const show = matchQ && matchStatus;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' department' + (rows.length === 1 ? '' : 's');
    }
}
</script>
</asp:Content>