<%@ Page Title="User Accounts" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="UserList.aspx.cs" Inherits="BophaKhmer.UserList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
        }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #f8fafc; display: flex; flex-direction: column; }

        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }

        .user-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 14px; }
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

        /* Directory Filter Card */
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

        .filter-grid { display: grid; grid-template-columns: 1.5fr 1fr 1fr 1fr; gap: 12px; }
        .filter-label-pill, .form-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.35px; margin-bottom: 6px;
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

        /* Clean Rounded Form Inputs */
        .edit-clean-input, .edit-clean-select {
            width: 100%;
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background-color: #ffffff;
            color: #0f172a;
            transition: 0.2s;
        }
        .edit-clean-input:focus, .edit-clean-select:focus {
            outline: none;
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14);
            background-color: #ffffff;
        }

        /* Directory Table Card */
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
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid #f1f5f9; color: #334155; padding: 14px 10px; }
        .table-custom tbody tr { cursor: pointer; transition: background 0.15s; }
        .table-custom tbody tr:hover td { background: #f8fafc; }

        /* Clean Pills & Badges */
        .user-name-cell { display: inline-flex; align-items: center; gap: 8px; font-weight: 700; color: #0f172a; }
        .user-mini-avatar {
            width: 30px; height: 30px; border-radius: 50%;
            background: #eff6ff; border: 1px solid #bfdbfe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center; font-size: 0.85rem; flex-shrink: 0;
        }
        .emp-code-pill {
            display: inline-block; background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.74rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-na {
            display: inline-block; background: #f1f5f9; color: #64748b;
            border: 1px solid #e2e8f0; font-weight: 600; font-size: 0.73rem; padding: 4px 10px; border-radius: 999px;
        }
        .badge-role, .badge-status {
            display: inline-flex; align-items: center; gap: 5px;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-admin { background: #fee2e2; color: #b91c1c; border: 1px solid #fecaca; }
        .badge-user { background: #dbeafe; color: #1d4ed8; border: 1px solid #bfdbfe; }
        .badge-active { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .badge-inactive { background: #f1f5f9; color: #475569; border: 1px solid #cbd5e1; }
        .badge-suspended { background: #fef3c7; color: #b45309; border: 1px solid #fde68a; }

        /* Action Buttons */
        .action-group { display: flex; justify-content: flex-end; gap: 6px; flex-wrap: wrap; }
        .btn-ui-view, .btn-ui-edit {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer; text-decoration: none;
        }
        .btn-ui-view:hover, .btn-ui-edit:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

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

        /* User View / Edit Modal */
        #userModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.3); }
        #userModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #userModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #userModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .u-avatar {
            flex: 0 0 250px; background: linear-gradient(160deg, #1e3a8a 0%, #2563eb 100%);
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 32px 20px; color: #fff; text-align: center;
        }
        .u-avatar .avatar-circle {
            width: 96px; height: 96px; border-radius: 50%;
            background: rgba(255,255,255,0.16); border: 3px solid rgba(255,255,255,0.45);
            display: flex; align-items: center; justify-content: center; margin-bottom: 14px;
            box-shadow: 0 8px 24px rgba(15, 23, 42, 0.25);
        }
        .u-avatar .avatar-circle i { font-size: 2.8rem; color: #fff; }
        .u-avatar .uname { font-weight: 800; font-size: 1.12rem; margin: 0 0 8px; word-break: break-word; }
        .u-avatar-badges { display: flex; flex-wrap: wrap; justify-content: center; gap: 6px; }
        .u-avatar-pill {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 4px 12px; border-radius: 999px;
            background: rgba(255,255,255,0.18); border: 1px solid rgba(255,255,255,0.35);
            font-size: 0.74rem; font-weight: 700; color: #fff;
        }

        .u-details { flex: 1 1 380px; padding: 24px; background: #ffffff; max-height: 68vh; overflow-y: auto; }
        .u-details h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 16px; padding-bottom: 10px; border-bottom: 1.5px solid #e2e8f0; }
        .u-row { display: flex; justify-content: space-between; align-items: center; padding: 9px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; gap: 12px; }
        .u-row:last-child { border-bottom: none; }
        .u-row .lbl { color: #64748b; font-weight: 700; text-transform: uppercase; font-size: 0.7rem; letter-spacing: 0.03em; }
        .u-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 62%; }
        .u-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

        /* Confirmation Popup Modal */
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
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px;
            transition: 0.15s; min-width: 115px; cursor: pointer;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px; cursor: pointer;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
            .u-avatar { flex: 1 1 100%; }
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
                <a href="CreateUser.aspx" class="btn-primary-ui">
                    <i class="bi bi-person-plus"></i> Create User
                </a>
            </div>

            <!-- Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-people"></i> User Directory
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
                            <input type="text" id="userListSearch" class="filter-input" placeholder="Username, email, employee ID..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Role</span>
                        <select id="userListRoleFilter" class="filter-select">
                            <option value="">All Roles</option>
                            <option value="Admin">Admin</option>
                            <option value="Employee">Employee</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Account Status</span>
                        <select id="userListStatusFilter" class="filter-select">
                            <option value="">All Statuses</option>
                            <option value="Active">Active</option>
                            <option value="Inactive">Inactive</option>
                            <option value="Suspended">Suspended</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="userListSortBy" class="filter-select">
                            <option value="default">Default Order</option>
                            <option value="username_az">Username (A → Z)</option>
                            <option value="role_az">Role (A → Z)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Directory Table -->
            <div class="directory-table-card">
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
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="userListBody">
                            <asp:Repeater ID="rptUsers" runat="server">
                                <ItemTemplate>
                                    <tr class="user-list-row"
                                        data-user-id='<%# Eval("user_id") %>'
                                        data-username='<%# HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("username"))) %>'
                                        data-email='<%# HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("email"))) %>'
                                        data-role='<%# HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("role"))) %>'
                                        data-status='<%# HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("account_status"))) %>'
                                        data-emp='<%# Eval("employee_id") != DBNull.Value ? HttpUtility.HtmlAttributeEncode(Convert.ToString(Eval("employee_id"))) : "" %>'
                                        data-order='<%# Container.ItemIndex %>'
                                        onclick="openUser(this, false);">
                                        <td class="user-name-cell-td">
                                            <span class="user-name-cell">
                                                <span class="user-mini-avatar"><i class="bi bi-person-fill"></i></span>
                                                <span class="u-cell-username"><%# Eval("username") %></span>
                                            </span>
                                        </td>
                                        <td class="text-muted u-cell-email"><%# Eval("email") %></td>
                                        <td class="u-cell-role">
                                            <span class='badge-role <%# Eval("role").ToString() == "Admin" ? "badge-admin" : "badge-user" %>'>
                                                <i class='<%# Eval("role").ToString() == "Admin" ? "bi bi-shield-lock-fill" : "bi bi-person-fill" %>'></i>
                                                <%# Eval("role") %>
                                            </span>
                                        </td>
                                        <td class="u-cell-emp">
                                            <%# Eval("employee_id") != DBNull.Value && !string.IsNullOrWhiteSpace(Eval("employee_id").ToString())
                                                ? "<span class='emp-code-pill'>" + HttpUtility.HtmlEncode(Eval("employee_id").ToString()) + "</span>"
                                                : "<span class='badge-na'>N/A</span>" %>
                                        </td>
                                        <td class="u-cell-status">
                                            <span class='badge-status <%# GetStatusClass(Eval("account_status")) %>'>
                                                <%# Eval("account_status") %>
                                            </span>
                                        </td>
                                        <td class="text-muted small">
                                            <%# Eval("last_login") != DBNull.Value
                                                ? Convert.ToDateTime(Eval("last_login")).ToString("dd MMM yyyy HH:mm")
                                                : "<span class='text-muted'><i class='bi bi-dash-circle me-1'></i>Never</span>" %>
                                        </td>
                                        <td class="text-end" onclick="event.stopPropagation();">
                                            <div class="action-group">
                                                <button type="button" class="btn-ui-view" onclick="openUser(this.closest('tr.user-list-row'), false)">
                                                    <i class="bi bi-eye"></i> View
                                                </button>
                                                <button type="button" class="btn-ui-edit" onclick="openUser(this.closest('tr.user-list-row'), true)">
                                                    <i class="bi bi-pencil-square"></i> Edit
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
                <div class="table-footer">
                    <span id="userListCountText">Showing 0 users</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- User View / Edit Modal -->
    <div class="modal fade" id="userModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-person-badge me-2"></i><span id="uTitle">User Details</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="u-avatar">
                        <div class="avatar-circle"><i class="bi bi-person-fill"></i></div>
                        <p class="uname" id="uAvatarName">—</p>
                        <div class="u-avatar-badges">
                            <span class="u-avatar-pill" id="uAvatarRole">—</span>
                            <span class="u-avatar-pill" id="uAvatarStatus">—</span>
                        </div>
                    </div>
                    <div class="u-details" id="uDetails">
                        <h6>User Details</h6>
                        <div class="text-muted small">Loading…</div>
                    </div>
                </div>
                <div class="u-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-edit px-3 py-2" id="uEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="uCancelBtn">Cancel</button>
                    <button type="button" class="btn-confirm-ok d-none" id="uSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Save Changes
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Reusable Confirmation Popup Modal -->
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

    <script>
// @ts-nocheck
const CONFIRM_ICONS = {
    save: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/></svg>'
};

let currentUser = null;
let editing = false;
let confirmCallback = null;

function showUiConfirm({ title, message, confirmText, iconType, onConfirm }) {
    document.getElementById('uiConfirmTitle').textContent = title || 'Confirm Action';
    document.getElementById('uiConfirmDesc').textContent = message || 'Are you sure you want to continue?';
    document.getElementById('uiConfirmYesBtn').textContent = confirmText || 'Yes, Confirm';
    document.getElementById('uiConfirmIconWrap').innerHTML = CONFIRM_ICONS[iconType] || CONFIRM_ICONS.save;

    confirmCallback = typeof onConfirm === 'function' ? onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

function openUser(row, startInEdit) {
    if (!row) return;
    const userId = row.getAttribute('data-user-id');
    if (!userId) return;

    editing = false;
    document.getElementById('uTitle').textContent = 'User Details';
    document.getElementById('uAvatarName').textContent = '—';
    document.getElementById('uAvatarRole').textContent = '—';
    document.getElementById('uAvatarStatus').textContent = '—';
    document.getElementById('uDetails').innerHTML =
        '<h6><i class="bi bi-info-circle me-1"></i>User Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('userModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(userId), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load user details'); return r.json(); })
        .then(data => {
            currentUser = data;
            renderUser(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('uDetails').innerHTML =
                '<div class="text-danger small"><i class="bi bi-exclamation-triangle me-1"></i>' +
                escapeHtml(err.message) + '</div>';
        });
}

function renderUser(d) {
    document.getElementById('uTitle').textContent = (d.username || 'User') + ' — Account Details';
    document.getElementById('uAvatarName').textContent = d.username || '—';
    document.getElementById('uAvatarRole').textContent = d.role || '—';
    document.getElementById('uAvatarStatus').textContent = d.account_status || '—';
    renderViewMode(d);
    toggleEditUI(false);
}

// ---------- VIEW MODE ----------
function renderViewMode(d) {
    const roleHtml = '<span class="badge-role ' + (d.role === 'Admin' ? 'badge-admin' : 'badge-user') + '">' +
        '<i class="' + (d.role === 'Admin' ? 'bi bi-shield-lock-fill' : 'bi bi-person-fill') + '"></i> ' +
        escapeHtml(d.role || '—') + '</span>';

    const statusHtml = '<span class="badge-status ' + statusClass(d.account_status) + '">' +
        escapeHtml(d.account_status || '—') + '</span>';

    const empHtml = d.employee_id
        ? '<span class="emp-code-pill">' + escapeHtml(d.employee_id) + '</span>'
        : '<span class="badge-na">N/A</span>';

    const rows = [
        ['User ID', escapeHtml(d.user_id)],
        ['Username', escapeHtml(d.username || '—')],
        ['Email', escapeHtml(d.email || '—')],
        ['Role', roleHtml],
        ['Account Status', statusHtml],
        ['Linked Employee', empHtml],
        ['Employee Name', escapeHtml(d.employee_name || 'N/A')],
        ['Last Login', escapeHtml(fmtDate(d.last_login, true))],
        ['Created At', escapeHtml(fmtDate(d.created_at, true))],
        ['Last Updated', escapeHtml(fmtDate(d.updated_at, true))]
    ];

    let html = '<h6><i class="bi bi-info-circle me-1"></i>User Details</h6>';
    rows.forEach(([label, valueHtml]) => {
        html += '<div class="u-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + valueHtml + '</span></div>';
    });
    document.getElementById('uDetails').innerHTML = html;
}

// ---------- EDIT MODE (Clean Pill Labels + Rounded Inputs) ----------
function renderEditMode(d) {
    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit User Account</h6>' +
        '<div class="row g-3">' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Username <span class="text-danger">*</span></span>' +
        '<input type="text" class="edit-clean-input" id="eu_username" placeholder="e.g. sokha" value="' + escapeHtml(d.username || '') + '" />' +
        '</div>' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Linked Employee ID <span class="text-muted fw-normal text-lowercase">(optional)</span></span>' +
        '<input type="text" class="edit-clean-input" id="eu_employee_id" placeholder="e.g. EMP00001" value="' + escapeHtml(d.employee_id || '') + '" />' +
        '</div>' +
        '<div class="col-md-12">' +
        '<span class="form-label-pill">Email Address <span class="text-danger">*</span></span>' +
        '<input type="email" class="edit-clean-input" id="eu_email" placeholder="e.g. user@bophakhmer.com" value="' + escapeHtml(d.email || '') + '" />' +
        '</div>' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Role</span>' +
        '<select class="edit-clean-select" id="eu_role">' +
        selOpt('Admin', d.role) +
        selOpt('Employee', d.role) +
        '</select>' +
        '</div>' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Account Status</span>' +
        '<select class="edit-clean-select" id="eu_account_status">' +
        selOpt('Active', d.account_status) +
        selOpt('Inactive', d.account_status) +
        selOpt('Suspended', d.account_status) +
        '</select>' +
        '</div>' +
        '</div>';
    document.getElementById('uDetails').innerHTML = html;
}

function selOpt(val, current) {
    const v = (current == null ? '' : String(current)).toLowerCase();
    const s = (val.toLowerCase() === v) ? ' selected' : '';
    return '<option value="' + val + '"' + s + '>' + val + '</option>';
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('uEditBtn').classList.toggle('d-none', on);
    document.getElementById('uSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('uCancelBtn').classList.toggle('d-none', !on);
}

function applyUserListFilters() {
    const tbody = document.getElementById('userListBody');
    const countText = document.getElementById('userListCountText');
    if (!tbody) return;

    const q = (document.getElementById('userListSearch')?.value || '').trim().toLowerCase();
    const roleVal = document.getElementById('userListRoleFilter')?.value || '';
    const statusVal = document.getElementById('userListStatusFilter')?.value || '';
    const sortVal = document.getElementById('userListSortBy')?.value || 'default';

    const rows = Array.from(tbody.querySelectorAll('tr.user-list-row'));
    rows.sort((a, b) => {
        if (sortVal === 'username_az') return (a.dataset.username || '').toLowerCase().localeCompare((b.dataset.username || '').toLowerCase());
        if (sortVal === 'role_az') return (a.dataset.role || '').toLowerCase().localeCompare((b.dataset.role || '').toLowerCase());
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const username = (r.dataset.username || '').toLowerCase();
        const email = (r.dataset.email || '').toLowerCase();
        const emp = (r.dataset.emp || '').toLowerCase();
        const role = r.dataset.role || '';
        const status = r.dataset.status || '';

        const matchQ = !q || username.includes(q) || email.includes(q) || emp.includes(q);
        const matchRole = !roleVal || role === roleVal;
        const matchStatus = !statusVal || status === statusVal;
        const show = matchQ && matchRole && matchStatus;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' user' + (rows.length === 1 ? '' : 's');
    }
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (confirmCallback) {
            const cb = confirmCallback;
            confirmCallback = null;
            cb();
        }
    });

    ['userListSearch', 'userListRoleFilter', 'userListStatusFilter', 'userListSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyUserListFilters);
            el.addEventListener('change', applyUserListFilters);
        }
    });
    applyUserListFilters();

    document.getElementById('uEditBtn').addEventListener('click', function () {
        if (!currentUser) return;
        renderEditMode(currentUser);
        toggleEditUI(true);
    });

    document.getElementById('uCancelBtn').addEventListener('click', function () {
        if (!currentUser) return;
        renderViewMode(currentUser);
        toggleEditUI(false);
    });

    document.getElementById('uSaveBtn').addEventListener('click', function () {
        if (!currentUser) return;

        const payload = {
            user_id: parseInt(currentUser.user_id, 10),
            username: document.getElementById('eu_username').value.trim(),
            email: document.getElementById('eu_email').value.trim(),
            role: document.getElementById('eu_role').value,
            account_status: document.getElementById('eu_account_status').value,
            employee_id: document.getElementById('eu_employee_id').value.trim() || null
        };

        if (!payload.username || !payload.email) {
            Swal.fire('Missing fields', 'Username and Email are required.', 'warning');
            return;
        }
        if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(payload.email)) {
            Swal.fire('Invalid email', 'Please enter a valid email address.', 'warning');
            return;
        }

        showUiConfirm({
            title: 'Confirm Update User',
            message: 'Are you sure you want to update account information for "' + payload.username + '"?',
            confirmText: 'Yes, Update',
            iconType: 'save',
            onConfirm: function () {
                saveUserChanges(payload);
            }
        });
    });
});

function saveUserChanges(payload) {
    const btn = document.getElementById('uSaveBtn');
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Saving…';

    fetch(window.location.pathname + '?saveId=1', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
        .then(r => r.json().then(j => ({ ok: r.ok, j })))
        .then(({ ok, j }) => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Save Changes';
            if (!ok || j.error) throw new Error(j.error || 'Save failed');

            currentUser = Object.assign({}, currentUser, payload);
            currentUser.updated_at = '/Date(' + Date.now() + ')/';
            renderUser(currentUser);

            const tr = document.querySelector('tr.user-list-row[data-user-id="' + currentUser.user_id + '"]');
            if (tr) {
                tr.dataset.username = payload.username;
                tr.dataset.email = payload.email;
                tr.dataset.role = payload.role;
                tr.dataset.status = payload.account_status;
                tr.dataset.emp = payload.employee_id || '';

                const usernameEl = tr.querySelector('.u-cell-username');
                const emailEl = tr.querySelector('.u-cell-email');
                const roleEl = tr.querySelector('.u-cell-role');
                const empEl = tr.querySelector('.u-cell-emp');
                const statusEl = tr.querySelector('.u-cell-status');

                if (usernameEl) usernameEl.textContent = payload.username;
                if (emailEl) emailEl.textContent = payload.email;
                if (roleEl) {
                    roleEl.innerHTML = '<span class="badge-role ' + (payload.role === 'Admin' ? 'badge-admin' : 'badge-user') + '">' +
                        '<i class="' + (payload.role === 'Admin' ? 'bi bi-shield-lock-fill' : 'bi bi-person-fill') + '"></i> ' +
                        escapeHtml(payload.role) + '</span>';
                }
                if (empEl) {
                    empEl.innerHTML = payload.employee_id
                        ? '<span class="emp-code-pill">' + escapeHtml(payload.employee_id) + '</span>'
                        : '<span class="badge-na">N/A</span>';
                }
                if (statusEl) {
                    statusEl.innerHTML = '<span class="badge-status ' + statusClass(payload.account_status) + '">' +
                        escapeHtml(payload.account_status) + '</span>';
                }
            }

            applyUserListFilters();
            Swal.fire({ icon: 'success', title: 'Saved', timer: 1200, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Save Changes';
            Swal.fire('Error', err.message, 'error');
        });
}

function statusClass(s) {
    switch ((s || '').toLowerCase()) {
        case 'active': return 'badge-active';
        case 'suspended': return 'badge-suspended';
        case 'inactive':
        default: return 'badge-inactive';
    }
}

function fmtDate(v, withTime) {
    if (v == null || v === '') return '—';
    let d = null;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else {
        d = new Date(v);
    }
    if (!d || isNaN(d.getTime())) return String(v);
    const dd = String(d.getDate()).padStart(2, '0');
    const mm = String(d.getMonth() + 1).padStart(2, '0');
    let out = dd + '/' + mm + '/' + d.getFullYear();
    if (withTime) {
        const HH = String(d.getHours()).padStart(2, '0');
        const MM = String(d.getMinutes()).padStart(2, '0');
        out += ' ' + HH + ':' + MM;
    }
    return out;
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>