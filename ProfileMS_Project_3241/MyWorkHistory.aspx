<%@ Page Title="My Work History" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyWorkHistory.aspx.cs" Inherits="BophaKhmer.MyWorkHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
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

        .history-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Filter Card */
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

        /* Directory Table Card */
        .directory-table-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow: hidden;
        }
        .table-scroll { flex: 1; min-height: 0; overflow-y: auto; padding: 0 20px; }
        .table-scroll::-webkit-scrollbar { width: 6px; }
        .table-scroll::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .work-table { width: 100%; border-collapse: collapse; }
        .work-table thead th {
            position: sticky; top: 0; background: #ffffff; z-index: 2;
            font-size: 0.72rem; font-weight: 800; color: #1d4ed8;
            text-transform: uppercase; letter-spacing: 0.04em;
            padding: 16px 10px 12px; border-bottom: 1.5px solid #93c5fd; text-align: left;
        }
        .work-table tbody tr { border-bottom: 1px solid #f1f5f9; transition: background 0.15s; cursor: pointer; }
        .work-table tbody tr:hover { background: #f8fafc; }
        .work-table tbody td { padding: 14px 10px; vertical-align: middle; font-size: 0.86rem; color: #334155; }

        .org-pill {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            font-weight: 800;
            font-size: 0.76rem;
            padding: 4px 12px;
            border-radius: 999px;
        }
        .pos-name { font-weight: 800; color: #0f172a; }
        .reason-sub { font-size: 0.78rem; color: #64748b; max-width: 260px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .period-badge {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 4px 12px; border-radius: 999px;
            background: #dcfce7; color: #15803d;
            font-size: 0.76rem; font-weight: 700;
        }

        /* Action Buttons */
        .action-group { display: flex; justify-content: flex-end; gap: 6px; flex-wrap: wrap; }
        .btn-ui-view, .btn-ui-edit {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-view:hover, .btn-ui-edit:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        .btn-ui-delete {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #fef2f2; border: 1px solid #fecaca; color: #ef4444;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-delete:hover { background: #ef4444; color: #fff; border-color: #ef4444; }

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

        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b; padding: 36px;
        }
        .empty-icon {
            width: 90px; height: 90px; border-radius: 50%;
            background: #eff6ff; color: #2563eb;
            display: flex; align-items: center; justify-content: center;
            font-size: 2.6rem; margin-bottom: 16px; border: 2px dashed #93c5fd;
        }

        /* Confirm Popup Modal */
        #uiConfirmModal { z-index: 1070; }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content {
            border-radius: 24px;
            border: 2px solid #3b82f6;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.25);
            padding: 28px 24px 24px;
            text-align: center;
            background: #ffffff;
        }
        .confirm-icon-circle {
            width: 68px; height: 68px; border-radius: 50%;
            background: #dbeafe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center;
            margin: 0 auto 18px;
        }
        .confirm-icon-circle svg {
            display: block;
            width: 30px;
            height: 30px;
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

        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid #bfdbfe; border-radius: 10px; font-size: 0.85rem; padding: 9px 12px; color: #0f172a; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); }

        /* View / Edit modal */
        #workModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.28); }
        #workModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #workModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #workModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .w-avatar {
            flex: 0 0 220px; background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 28px 20px; color: #fff; text-align: center;
        }
        .w-avatar .avatar-circle {
            width: 90px; height: 90px; border-radius: 50%;
            background: rgba(255,255,255,0.15); border: 3px solid rgba(255,255,255,0.4);
            display: flex; align-items: center; justify-content: center; margin-bottom: 14px;
        }
        .w-avatar .avatar-circle i { font-size: 2.6rem; color: #fff; }
        .w-avatar .wname { font-weight: 800; font-size: 1.05rem; margin: 0; word-break: break-word; }
        .w-avatar .worg { font-size: 0.78rem; opacity: 0.9; margin-top: 4px; }
        .w-details { flex: 1 1 340px; padding: 22px; background: #f8fafc; max-height: 60vh; overflow-y: auto; }
        .w-details h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 14px; padding-bottom: 8px; border-bottom: 2px solid #bfdbfe; }
        .w-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; }
        .w-row:last-child { border-bottom: none; }
        .w-row .lbl { color: #64748b; font-weight: 600; text-transform: uppercase; font-size: 0.7rem; }
        .w-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 60%; }
        .w-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="history-layout">

            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Work History</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ប្រវត្តិការងារពីមុនរបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#addWorkModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Work
                </button>
            </div>

            <!-- Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-briefcase-fill"></i> Work History Directory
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
                            <input type="text" id="workSearchInput" class="filter-input" placeholder="Position, organization, reason..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Employment Status</span>
                        <select id="workStatusFilter" class="filter-select">
                            <option value="">All Records</option>
                            <option value="present">Current / Present</option>
                            <option value="past">Previous / Past</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="workSortBy" class="filter-select">
                            <option value="newest">Start Date (Newest)</option>
                            <option value="org_az">Organization (A → Z)</option>
                            <option value="pos_az">Position (A → Z)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Directory Table -->
            <div class="directory-table-card">
                <asp:Repeater ID="rptWorkHistory" runat="server">
                    <HeaderTemplate>
                        <div class="table-scroll">
                            <table class="work-table" id="workTable">
                                <thead>
                                    <tr>
                                        <th>Organization</th>
                                        <th>Position</th>
                                        <th>Employment Period</th>
                                        <th>Reason for Leaving</th>
                                        <th style="text-align:right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="workTableBody">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr class="work-row"
                            data-work-id='<%# Eval("work_id") %>'
                            data-org='<%# HttpUtility.HtmlAttributeEncode(Eval("organization_name").ToString()) %>'
                            data-pos='<%# HttpUtility.HtmlAttributeEncode(Eval("position").ToString()) %>'
                            data-reason='<%# HttpUtility.HtmlAttributeEncode(Eval("reason_for_leaving") != DBNull.Value ? Eval("reason_for_leaving").ToString() : "") %>'
                            data-status='<%# Eval("end_date") == DBNull.Value ? "present" : "past" %>'
                            data-order='<%# Container.ItemIndex %>'
                            onclick="openWork(this, false);">
                            <td>
                                <span class="org-pill work-org-pill"><%# Eval("organization_name") %></span>
                            </td>
                            <td>
                                <div class="pos-name work-pos-name"><%# Eval("position") %></div>
                            </td>
                            <td>
                                <span class="period-badge work-period-badge">
                                    <%# Eval("start_date") != DBNull.Value ? Convert.ToDateTime(Eval("start_date")).ToString("MMM yyyy") : "—" %>
                                    -
                                    <%# Eval("end_date") != DBNull.Value ? Convert.ToDateTime(Eval("end_date")).ToString("MMM yyyy") : "Present" %>
                                </span>
                            </td>
                            <td>
                                <div class="reason-sub work-reason-text" title='<%# HttpUtility.HtmlAttributeEncode(Eval("reason_for_leaving") != DBNull.Value ? Eval("reason_for_leaving").ToString() : "") %>'>
                                    <%# Eval("reason_for_leaving") != DBNull.Value && !string.IsNullOrEmpty(Eval("reason_for_leaving").ToString()) ? Eval("reason_for_leaving") : "—" %>
                                </div>
                            </td>
                            <td onclick="event.stopPropagation();">
                                <div class="action-group">
                                    <button type="button" class="btn-ui-view" onclick="openWork(this.closest('tr.work-row'), false)">
                                        <i class="bi bi-eye"></i> View
                                    </button>
                                    <button type="button" class="btn-ui-edit" onclick="openWork(this.closest('tr.work-row'), true)">
                                        <i class="bi bi-pencil-square"></i> Edit
                                    </button>
                                    <button type="button" class="btn-ui-delete" onclick="deleteWorkRow(this.closest('tr.work-row'))">
                                        <i class="bi bi-trash"></i> Delete
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                    <FooterTemplate>
                                </tbody>
                            </table>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Empty State -->
                <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-folder-x"></i></div>
                    <h4 style="color:#0f172a; font-weight:800;">No Work History Found</h4>
                    <p class="khmer-text mb-0">មិនមានកំណត់ត្រាប្រវត្តិការងារពីមុនសម្រាប់បុគ្គលិកនេះទេ។ សូមចុច Add Work ដើម្បីបន្ថែម។</p>
                </asp:Panel>

                <div class="table-footer">
                    <span id="workCountText">Showing 0 records</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- ADD WORK MODAL -->
    <div class="modal fade" id="addWorkModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-briefcase-fill me-2"></i>Add Work History</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label">Organization Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtOrgName" runat="server" CssClass="form-control" placeholder="e.g. Google, ABA Bank"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Position <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" placeholder="e.g. Software Engineer"></asp:TextBox>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Start Date</label>
                            <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">End Date</label>
                            <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Reason for Leaving</label>
                        <asp:TextBox ID="txtReason" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="e.g. Better opportunity"></asp:TextBox>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmAddWork()">Save Record</button>
                    <asp:Button ID="btnSaveWork" runat="server" Text="Save Record" CssClass="d-none" OnClick="btnSaveWork_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- VIEW / EDIT MODAL -->
    <div class="modal fade" id="workModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-briefcase me-2"></i><span id="wTitle">Work Record</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="w-avatar">
                        <div class="avatar-circle"><i class="bi bi-building"></i></div>
                        <p class="wname" id="wAvatarName">—</p>
                        <div class="worg" id="wAvatarOrg">—</div>
                    </div>
                    <div class="w-details" id="wDetails">
                        <h6>Record Details</h6>
                        <div class="text-muted small">Loading…</div>
                    </div>
                </div>
                <div class="w-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-delete px-3 py-2" id="wDeleteBtn">
                        <i class="bi bi-trash me-1"></i> Delete
                    </button>
                    <button type="button" class="btn-ui-edit px-3 py-2" id="wEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-confirm-ok d-none" id="wSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Update
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="wCancelBtn">Cancel</button>
                </div>
            </div>
        </div>
    </div>

    <!-- REUSABLE CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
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
let currentWork = null;
let editing = false;
let confirmCallback = null;

const CONFIRM_SVGS = {
    save: '<svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline><polyline points="7 3 7 8 15 8"></polyline></svg>',
    delete: '<svg xmlns="http://www.w3.org/2000/svg" width="30" height="30" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>'
};

function showUiConfirm({ title, message, confirmText, iconType, danger, onConfirm }) {
    const iconWrap = document.getElementById('uiConfirmIconWrap');
    const titleEl = document.getElementById('uiConfirmTitle');
    const descEl = document.getElementById('uiConfirmDesc');
    const yesBtn = document.getElementById('uiConfirmYesBtn');

    titleEl.textContent = title || 'Confirm Action';
    descEl.textContent = message || 'Are you sure you want to continue?';
    yesBtn.textContent = confirmText || 'Yes, Confirm';
    iconWrap.innerHTML = CONFIRM_SVGS[iconType] || CONFIRM_SVGS.save;

    iconWrap.classList.toggle('is-danger', !!danger);
    yesBtn.classList.toggle('is-danger', !!danger);

    confirmCallback = typeof onConfirm === 'function' ? onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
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

    ['workSearchInput', 'workStatusFilter', 'workSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyWorkFilters);
            el.addEventListener('change', applyWorkFilters);
        }
    });

    applyWorkFilters();
});

function applyWorkFilters() {
    const tbody = document.getElementById('workTableBody');
    const countText = document.getElementById('workCountText');
    if (!tbody) {
        if (countText) countText.textContent = 'Showing 0 records';
        return;
    }

    const q = (document.getElementById('workSearchInput')?.value || '').trim().toLowerCase();
    const statusVal = document.getElementById('workStatusFilter')?.value || '';
    const sortVal = document.getElementById('workSortBy')?.value || 'newest';

    const rows = Array.from(tbody.querySelectorAll('tr.work-row'));
    rows.sort((a, b) => {
        if (sortVal === 'org_az') return (a.dataset.org || '').toLowerCase().localeCompare((b.dataset.org || '').toLowerCase());
        if (sortVal === 'pos_az') return (a.dataset.pos || '').toLowerCase().localeCompare((b.dataset.pos || '').toLowerCase());
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const org = (r.dataset.org || '').toLowerCase();
        const pos = (r.dataset.pos || '').toLowerCase();
        const reason = (r.dataset.reason || '').toLowerCase();
        const status = r.dataset.status || '';

        const matchQ = !q || org.includes(q) || pos.includes(q) || reason.includes(q);
        const matchStatus = !statusVal || status === statusVal;
        const show = matchQ && matchStatus;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' record' + (rows.length === 1 ? '' : 's');
    }
}

function validateAndConfirmAddWork() {
    const org = document.getElementById('<%= txtOrgName.ClientID %>').value.trim();
    const pos = document.getElementById('<%= txtPosition.ClientID %>').value.trim();
    const startDate = document.getElementById('<%= txtStartDate.ClientID %>').value;
    const endDate = document.getElementById('<%= txtEndDate.ClientID %>').value;

    if (!org || !pos) {
        Swal.fire('Missing fields', 'Organization Name and Position are required.', 'warning');
        return;
    }
    if (startDate && endDate && startDate > endDate) {
        Swal.fire('Invalid dates', 'End Date cannot be earlier than Start Date.', 'warning');
        return;
    }

    showUiConfirm({
        title: 'Confirm Save Work Record',
        message: 'Are you sure you want to add "' + pos + '" at "' + org + '"?',
        confirmText: 'Yes, Save',
        iconType: 'save',
        danger: false,
        onConfirm: function () {
            document.getElementById('<%= btnSaveWork.ClientID %>').click();
        }
    });
}

function openWork(el, startInEdit) {
    if (!el) return;
    const workId = el.getAttribute('data-work-id');
    if (!workId) return;

    editing = false;
    document.getElementById('wTitle').textContent = 'Work Record';
    document.getElementById('wAvatarName').textContent = '—';
    document.getElementById('wAvatarOrg').textContent = '—';
    document.getElementById('wDetails').innerHTML = '<h6>Record Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('workModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(workId), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load record details'); return r.json(); })
        .then(data => {
            currentWork = data;
            renderWork(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('wDetails').innerHTML =
                '<div class="text-danger small"><i class="bi bi-exclamation-triangle me-1"></i>' + escapeHtml(err.message) + '</div>';
        });
}

function renderWork(d) {
    document.getElementById('wTitle').textContent = d.position + ' — Details';
    document.getElementById('wAvatarName').textContent = d.position || '—';
    document.getElementById('wAvatarOrg').textContent = d.organization_name || '—';
    renderViewMode(d);
    toggleEditUI(false);
}

function renderViewMode(d) {
    const rows = [
        ['Work ID', d.work_id],
        ['Organization', d.organization_name],
        ['Position', d.position],
        ['Start Date', fmtDate(d.start_date)],
        ['End Date', d.end_date ? fmtDate(d.end_date) : 'Present'],
        ['Reason for Leaving', d.reason_for_leaving || '—'],
        ['Last Updated', fmtDate(d.updated_at)]
    ];
    let html = '<h6><i class="bi bi-info-circle me-1"></i>Record Details</h6>';
    rows.forEach(([label, value]) => {
        html += '<div class="w-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + escapeHtml(value == null ? '—' : String(value)) + '</span></div>';
    });
    document.getElementById('wDetails').innerHTML = html;
}

function renderEditMode(d) {
    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit Work Record</h6>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Organization Name</label>' +
        '<input class="form-control form-control-sm" id="ew_organization_name" value="' + escapeHtml(d.organization_name || '') + '"></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Position</label>' +
        '<input class="form-control form-control-sm" id="ew_position" value="' + escapeHtml(d.position || '') + '"></div>' +
        '<div class="row"><div class="col-6 mb-2"><label class="lbl d-block mb-1">Start Date</label>' +
        '<input type="date" class="form-control form-control-sm" id="ew_start_date" value="' + toInputDate(d.start_date) + '"></div>' +
        '<div class="col-6 mb-2"><label class="lbl d-block mb-1">End Date</label>' +
        '<input type="date" class="form-control form-control-sm" id="ew_end_date" value="' + toInputDate(d.end_date) + '"></div></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Reason for Leaving</label>' +
        '<textarea class="form-control form-control-sm" id="ew_reason_for_leaving" rows="3">' + escapeHtml(d.reason_for_leaving || '') + '</textarea></div>';
    document.getElementById('wDetails').innerHTML = html;
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('wEditBtn').classList.toggle('d-none', on);
    document.getElementById('wDeleteBtn').classList.toggle('d-none', on);
    document.getElementById('wSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('wCancelBtn').classList.toggle('d-none', !on);
}

function deleteWorkRow(rowEl) {
    if (!rowEl) return;
    const workId = rowEl.dataset.workId;
    const label = (rowEl.dataset.pos || 'Work Record') + ' at ' + (rowEl.dataset.org || '');
    confirmAndDeleteWork(workId, label, false);
}

function confirmAndDeleteWork(workId, label, closeModal) {
    showUiConfirm({
        title: 'Confirm Delete Work Record',
        message: 'Are you sure you want to delete "' + label + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'delete',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(workId), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(res => res.json())
                .then(j => {
                    if (j.error) throw new Error(j.error);
                    const row = document.querySelector('tr.work-row[data-work-id="' + workId + '"]');
                    if (row) row.remove();
                    applyWorkFilters();
                    if (closeModal) {
                        bootstrap.Modal.getOrCreateInstance(document.getElementById('workModal')).hide();
                    }
                    Swal.fire({ icon: 'success', title: 'Deleted!', timer: 1200, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('wEditBtn').addEventListener('click', function () {
        if (!currentWork) return;
        renderEditMode(currentWork);
        toggleEditUI(true);
    });

    document.getElementById('wCancelBtn').addEventListener('click', function () {
        if (!currentWork) return;
        renderViewMode(currentWork);
        toggleEditUI(false);
    });

    document.getElementById('wSaveBtn').addEventListener('click', function () {
        if (!currentWork) return;

        const payload = {
            work_id: parseInt(currentWork.work_id, 10),
            organization_name: document.getElementById('ew_organization_name').value.trim(),
            position: document.getElementById('ew_position').value.trim(),
            start_date: document.getElementById('ew_start_date').value || null,
            end_date: document.getElementById('ew_end_date').value || null,
            reason_for_leaving: document.getElementById('ew_reason_for_leaving').value.trim() || null
        };

        if (!payload.organization_name || !payload.position) {
            Swal.fire('Missing fields', 'Organization and Position are required.', 'warning');
            return;
        }
        if (payload.start_date && payload.end_date && payload.start_date > payload.end_date) {
            Swal.fire('Invalid dates', 'End Date cannot be earlier than Start Date.', 'warning');
            return;
        }

        showUiConfirm({
            title: 'Confirm Update Work Record',
            message: "Are you sure you want to update this work record's information?",
            confirmText: 'Yes, Update',
            iconType: 'save',
            danger: false,
            onConfirm: function () {
                saveWorkChanges(payload);
            }
        });
    });

    document.getElementById('wDeleteBtn').addEventListener('click', function () {
        if (!currentWork) return;
        confirmAndDeleteWork(currentWork.work_id, currentWork.position + ' at ' + currentWork.organization_name, true);
    });
});

function saveWorkChanges(payload) {
    const btn = document.getElementById('wSaveBtn');
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Updating…';

    fetch(window.location.pathname + '?saveId=1', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
        .then(r => r.json().then(j => ({ ok: r.ok, j })))
        .then(({ ok, j }) => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Update';
            if (!ok || j.error) throw new Error(j.error || 'Save failed');

            currentWork = Object.assign({}, currentWork, payload);
            currentWork.updated_at = '/Date(' + Date.now() + ')/';
            renderViewMode(currentWork);
            document.getElementById('wTitle').textContent = payload.position + ' — Details';
            document.getElementById('wAvatarName').textContent = payload.position;
            document.getElementById('wAvatarOrg').textContent = payload.organization_name;
            toggleEditUI(false);

            const row = document.querySelector('tr.work-row[data-work-id="' + currentWork.work_id + '"]');
            if (row) {
                row.dataset.org = payload.organization_name;
                row.dataset.pos = payload.position;
                row.dataset.reason = payload.reason_for_leaving || '';
                row.dataset.status = payload.end_date ? 'past' : 'present';

                const orgPill = row.querySelector('.work-org-pill');
                const posEl = row.querySelector('.work-pos-name');
                const periodEl = row.querySelector('.work-period-badge');
                const reasonEl = row.querySelector('.work-reason-text');

                if (orgPill) orgPill.textContent = payload.organization_name;
                if (posEl) posEl.textContent = payload.position;
                if (reasonEl) reasonEl.textContent = payload.reason_for_leaving || '—';
                if (periodEl) {
                    periodEl.textContent =
                        (payload.start_date ? fmtMonthYear(payload.start_date) : '—') +
                        ' - ' +
                        (payload.end_date ? fmtMonthYear(payload.end_date) : 'Present');
                }
            }

            applyWorkFilters();
            Swal.fire({ icon: 'success', title: 'Updated!', timer: 1200, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Update';
            Swal.fire('Error', err.message, 'error');
        });
}

function toInputDate(v) {
    if (!v) return '';
    let d;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else { d = new Date(v); }
    if (!d || isNaN(d.getTime())) return '';
    return d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
}

function fmtDate(v) {
    if (v == null || v === '') return '—';
    let d = null;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else { d = new Date(v); }
    if (!d || isNaN(d.getTime())) return String(v);
    return String(d.getDate()).padStart(2, '0') + '/' + String(d.getMonth() + 1).padStart(2, '0') + '/' + d.getFullYear();
}

function fmtMonthYear(v) {
    if (!v) return '';
    const d = new Date(v);
    if (isNaN(d.getTime())) return '';
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return months[d.getMonth()] + ' ' + d.getFullYear();
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>