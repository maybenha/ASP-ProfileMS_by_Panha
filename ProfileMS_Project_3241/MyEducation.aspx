<%@ Page Title="My Education" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyEducation.aspx.cs" Inherits="BophaKhmer.MyEducation" %>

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

        .education-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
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

        .edu-table { width: 100%; border-collapse: collapse; }
        .edu-table thead th {
            position: sticky; top: 0; background: #ffffff; z-index: 2;
            font-size: 0.72rem; font-weight: 800; color: #1d4ed8;
            text-transform: uppercase; letter-spacing: 0.04em;
            padding: 16px 10px 12px; border-bottom: 1.5px solid #93c5fd; text-align: left;
        }
        .edu-table tbody tr { border-bottom: 1px solid #f1f5f9; transition: background 0.15s; cursor: pointer; }
        .edu-table tbody tr:hover { background: #f8fafc; }
        .edu-table tbody td { padding: 14px 10px; vertical-align: middle; font-size: 0.86rem; color: #334155; }

        .level-pill {
            display: inline-block;
            background: #dbeafe;
            color: #1d4ed8;
            font-weight: 800;
            font-size: 0.74rem;
            padding: 4px 12px;
            border-radius: 999px;
        }
        .school-name { font-weight: 800; color: #0f172a; }
        .major-sub { font-size: 0.78rem; color: #64748b; margin-top: 2px; }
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
        .btn-confirm-ok:hover:not(:disabled) { background: #1d4ed8; transform: translateY(-1px); }
        .btn-confirm-ok:disabled {
            background: #94a3b8 !important;
            box-shadow: none !important;
            cursor: not-allowed !important;
            transform: none !important;
            opacity: 0.7;
        }
        .btn-confirm-ok.is-danger { background: #ef4444; box-shadow: 0 8px 20px rgba(239, 68, 68, 0.35); }
        .btn-confirm-ok.is-danger:hover:not(:disabled) { background: #dc2626; }

        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid #bfdbfe; border-radius: 10px; font-size: 0.85rem; padding: 9px 12px; color: #0f172a; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); }
        .field-error { color: #dc2626; font-size: 0.76rem; font-weight: 600; margin-top: 4px; display: none; }

        /* View / Edit modal */
        #eduModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.28); }
        #eduModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #eduModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #eduModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .e-avatar {
            flex: 0 0 220px; background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 28px 20px; color: #fff; text-align: center;
        }
        .e-avatar .avatar-circle {
            width: 90px; height: 90px; border-radius: 50%;
            background: rgba(255,255,255,0.15); border: 3px solid rgba(255,255,255,0.4);
            display: flex; align-items: center; justify-content: center; margin-bottom: 14px;
        }
        .e-avatar .avatar-circle i { font-size: 2.6rem; color: #fff; }
        .e-avatar .ename { font-weight: 800; font-size: 1.05rem; margin: 0; word-break: break-word; }
        .e-avatar .eschool { font-size: 0.78rem; opacity: 0.9; margin-top: 4px; }
        .e-details { flex: 1 1 340px; padding: 22px; background: #f8fafc; max-height: 60vh; overflow-y: auto; }
        .e-details h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 14px; padding-bottom: 8px; border-bottom: 2px solid #bfdbfe; }
        .e-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; }
        .e-row:last-child { border-bottom: none; }
        .e-row .lbl { color: #64748b; font-weight: 600; text-transform: uppercase; font-size: 0.7rem; }
        .e-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 60%; }
        .e-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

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
        <div class="education-layout">

            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Education</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ប្រវត្តិការសិក្សារបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#addEduModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Education
                </button>
            </div>

            <!-- Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-mortarboard-fill"></i> Education Directory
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
                            <input type="text" id="eduSearchInput" class="filter-input" placeholder="School, major, degree..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Education Level</span>
                        <select id="eduLevelFilter" class="filter-select">
                            <option value="">All Levels</option>
                            <option value="High School">High School</option>
                            <option value="Bachelor's Degree">Bachelor's Degree</option>
                            <option value="Master's Degree">Master's Degree</option>
                            <option value="Doctoral Degree">Doctoral Degree</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="eduSortBy" class="filter-select">
                            <option value="newest">Start Date (Newest)</option>
                            <option value="az">School Name (A → Z)</option>
                            <option value="za">School Name (Z → A)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Directory Table -->
            <div class="directory-table-card">
                <asp:Repeater ID="rptEducation" runat="server">
                    <HeaderTemplate>
                        <div class="table-scroll">
                            <table class="edu-table" id="eduTable">
                                <thead>
                                    <tr>
                                        <th>Level</th>
                                        <th>School / Institution</th>
                                        <th>Major</th>
                                        <th>Study Period</th>
                                        <th style="text-align:right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody id="eduTableBody">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr class="edu-row"
                            data-edu-id='<%# Eval("education_id") %>'
                            data-school='<%# HttpUtility.HtmlAttributeEncode(Eval("school_name").ToString()) %>'
                            data-level='<%# HttpUtility.HtmlAttributeEncode(Eval("education_level").ToString()) %>'
                            data-major='<%# HttpUtility.HtmlAttributeEncode(Eval("major") != DBNull.Value ? Eval("major").ToString() : "") %>'
                            data-order='<%# Container.ItemIndex %>'
                            onclick="openEdu(this, false);">
                            <td>
                                <span class="level-pill edu-level-pill"><%# Eval("education_level") %></span>
                            </td>
                            <td>
                                <div class="school-name edu-school-name"><%# Eval("school_name") %></div>
                            </td>
                            <td>
                                <div class="edu-major-text"><%# Eval("major") != DBNull.Value && !string.IsNullOrEmpty(Eval("major").ToString()) ? Eval("major") : "—" %></div>
                            </td>
                            <td>
                                <span class="period-badge edu-period-badge">
                                    <%# Eval("start_date") != DBNull.Value ? Convert.ToDateTime(Eval("start_date")).ToString("yyyy") : "—" %>
                                    -
                                    <%# Eval("end_date") != DBNull.Value ? Convert.ToDateTime(Eval("end_date")).ToString("yyyy") : "Present" %>
                                </span>
                            </td>
                            <td onclick="event.stopPropagation();">
                                <div class="action-group">
                                    <button type="button" class="btn-ui-view" onclick="openEdu(this.closest('tr.edu-row'), false)">
                                        <i class="bi bi-eye"></i> View
                                    </button>
                                    <button type="button" class="btn-ui-edit" onclick="openEdu(this.closest('tr.edu-row'), true)">
                                        <i class="bi bi-pencil-square"></i> Edit
                                    </button>
                                    <button type="button" class="btn-ui-delete" onclick="deleteEduRow(this.closest('tr.edu-row'))">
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
                    <div class="empty-icon"><i class="bi bi-journal-x"></i></div>
                    <h4 style="color:#0f172a; font-weight:800;">No Education History Found</h4>
                    <p class="khmer-text mb-0">មិនមានកំណត់ត្រាការសិក្សាសម្រាប់បុគ្គលិកនេះទេ។ សូមចុច Add Education ដើម្បីបន្ថែម។</p>
                </asp:Panel>

                <div class="table-footer">
                    <span id="eduCountText">Showing 0 records</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- ADD EDUCATION MODAL -->
    <div class="modal fade" id="addEduModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-mortarboard-fill me-2"></i>Add Education</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label">School / Institution <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtSchool" runat="server" CssClass="form-control" placeholder="e.g. Royal University of Phnom Penh"></asp:TextBox>
                        <span id="errEduSchool" class="field-error">School / Institution is required.</span>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Education Level <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlLevel" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Select Level</asp:ListItem>
                            <asp:ListItem>High School</asp:ListItem>
                            <asp:ListItem>Bachelor's Degree</asp:ListItem>
                            <asp:ListItem>Master's Degree</asp:ListItem>
                            <asp:ListItem>Doctoral Degree</asp:ListItem>
                        </asp:DropDownList>
                        <span id="errEduLevel" class="field-error">Education Level is required.</span>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Major</label>
                        <asp:TextBox ID="txtMajor" runat="server" CssClass="form-control" placeholder="e.g. Computer Science"></asp:TextBox>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-2">
                            <label class="form-label">Start Date</label>
                            <asp:TextBox ID="txtEduStart" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-6 mb-2">
                            <label class="form-label">End Date</label>
                            <asp:TextBox ID="txtEduEnd" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>
                    <span id="errEduDates" class="field-error">End Date cannot be earlier than Start Date.</span>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="btnTriggerSaveEdu" onclick="validateAndConfirmAddEdu()" disabled>Save Education</button>
                    <asp:Button ID="btnSaveEdu" runat="server" Text="Save Education" CssClass="d-none" OnClick="btnSaveEdu_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- VIEW / EDIT MODAL -->
    <div class="modal fade" id="eduModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-mortarboard me-2"></i><span id="eTitle">Education Record</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="e-avatar">
                        <div class="avatar-circle"><i class="bi bi-book"></i></div>
                        <p class="ename" id="eAvatarName">—</p>
                        <div class="eschool" id="eAvatarSchool">—</div>
                    </div>
                    <div class="e-details" id="eDetails">
                        <h6>Record Details</h6>
                        <div class="text-muted small">Loading…</div>
                    </div>
                </div>
                <div class="e-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-delete px-3 py-2" id="eDeleteBtn">
                        <i class="bi bi-trash me-1"></i> Delete
                    </button>
                    <button type="button" class="btn-ui-edit px-3 py-2" id="eEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-confirm-ok d-none" id="eSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Update
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="eCancelBtn">Cancel</button>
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
let currentEdu = null;
let editing = false;
let confirmCallback = null;
let addEduTouched = { school: false, level: false, dates: false };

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

function validateAddEduForm(forceShow) {
    const school = document.getElementById('<%= txtSchool.ClientID %>').value.trim();
    const level = document.getElementById('<%= ddlLevel.ClientID %>').value;
    const startDate = document.getElementById('<%= txtEduStart.ClientID %>').value;
    const endDate = document.getElementById('<%= txtEduEnd.ClientID %>').value;
    const saveBtn = document.getElementById('btnTriggerSaveEdu');

    const errSchool = document.getElementById('errEduSchool');
    const errLevel = document.getElementById('errEduLevel');
    const errDates = document.getElementById('errEduDates');

    const isSchoolValid = school.length > 0;
    const isLevelValid = level.length > 0;
    const isDatesValid = !(startDate && endDate && startDate > endDate);

    errSchool.style.display = (!isSchoolValid && (addEduTouched.school || forceShow)) ? 'block' : 'none';
    errLevel.style.display = (!isLevelValid && (addEduTouched.level || forceShow)) ? 'block' : 'none';
    errDates.style.display = (!isDatesValid && (addEduTouched.dates || forceShow)) ? 'block' : 'none';

    const valid = isSchoolValid && isLevelValid && isDatesValid;
    saveBtn.disabled = !valid;
    return valid;
}

function validateEditEduForm(forceShow) {
    const schoolEl = document.getElementById('ee_school_name');
    const levelEl = document.getElementById('ee_education_level');
    const startEl = document.getElementById('ee_start_date');
    const endEl = document.getElementById('ee_end_date');
    const updateBtn = document.getElementById('eSaveBtn');
    if (!schoolEl || !levelEl || !updateBtn) return true;

    const school = schoolEl.value.trim();
    const level = levelEl.value;
    const startDate = startEl ? startEl.value : '';
    const endDate = endEl ? endEl.value : '';

    const isSchoolValid = school.length > 0;
    const isLevelValid = level.length > 0;
    const isDatesValid = !(startDate && endDate && startDate > endDate);

    const errSchool = document.getElementById('errEditSchool');
    const errDates = document.getElementById('errEditDates');
    if (errSchool) errSchool.style.display = (!isSchoolValid && forceShow) ? 'block' : (!isSchoolValid ? 'block' : 'none');
    if (errDates) errDates.style.display = !isDatesValid ? 'block' : 'none';

    const valid = isSchoolValid && isLevelValid && isDatesValid;
    updateBtn.disabled = !valid;
    return valid;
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

    ['eduSearchInput', 'eduLevelFilter', 'eduSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyEduFilters);
            el.addEventListener('change', applyEduFilters);
        }
    });

    const txtSchool = document.getElementById('<%= txtSchool.ClientID %>');
    const ddlLevel = document.getElementById('<%= ddlLevel.ClientID %>');
    const txtStart = document.getElementById('<%= txtEduStart.ClientID %>');
    const txtEnd = document.getElementById('<%= txtEduEnd.ClientID %>');

    txtSchool.addEventListener('input', function () { addEduTouched.school = true; validateAddEduForm(false); });
    ddlLevel.addEventListener('change', function () { addEduTouched.level = true; validateAddEduForm(false); });
    txtStart.addEventListener('change', function () { addEduTouched.dates = true; validateAddEduForm(false); });
    txtEnd.addEventListener('change', function () { addEduTouched.dates = true; validateAddEduForm(false); });

    document.getElementById('addEduModal').addEventListener('show.bs.modal', function () {
        addEduTouched = { school: false, level: false, dates: false };
        validateAddEduForm(false);
    });

    validateAddEduForm(false);
    applyEduFilters();
});

function applyEduFilters() {
    const tbody = document.getElementById('eduTableBody');
    const countText = document.getElementById('eduCountText');
    if (!tbody) {
        if (countText) countText.textContent = 'Showing 0 records';
        return;
    }

    const q = (document.getElementById('eduSearchInput')?.value || '').trim().toLowerCase();
    const levelVal = document.getElementById('eduLevelFilter')?.value || '';
    const sortVal = document.getElementById('eduSortBy')?.value || 'newest';

    const rows = Array.from(tbody.querySelectorAll('tr.edu-row'));
    rows.sort((a, b) => {
        const sa = (a.dataset.school || '').toLowerCase();
        const sb = (b.dataset.school || '').toLowerCase();
        if (sortVal === 'az') return sa.localeCompare(sb);
        if (sortVal === 'za') return sb.localeCompare(sa);
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const school = (r.dataset.school || '').toLowerCase();
        const major = (r.dataset.major || '').toLowerCase();
        const level = r.dataset.level || '';

        const matchQ = !q || school.includes(q) || major.includes(q) || level.toLowerCase().includes(q);
        const matchLevel = !levelVal || level.toLowerCase() === levelVal.toLowerCase();
        const show = matchQ && matchLevel;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' record' + (rows.length === 1 ? '' : 's');
    }
}

function validateAndConfirmAddEdu() {
    if (!validateAddEduForm(true)) {
        return;
    }

    const school = document.getElementById('<%= txtSchool.ClientID %>').value.trim();
    const level = document.getElementById('<%= ddlLevel.ClientID %>').value;

    showUiConfirm({
        title: 'Confirm Save Education',
        message: 'Are you sure you want to add "' + school + '" (' + level + ') to your education history?',
        confirmText: 'Yes, Save',
        iconType: 'save',
        danger: false,
        onConfirm: function () {
            document.getElementById('<%= btnSaveEdu.ClientID %>').click();
        }
    });
}

function openEdu(el, startInEdit) {
    if (!el) return;
    const eduId = el.getAttribute('data-edu-id');
    if (!eduId) return;

    editing = false;
    document.getElementById('eTitle').textContent = 'Education Record';
    document.getElementById('eAvatarName').textContent = '—';
    document.getElementById('eAvatarSchool').textContent = '—';
    document.getElementById('eDetails').innerHTML = '<h6>Record Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('eduModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(eduId), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load record details'); return r.json(); })
        .then(data => {
            currentEdu = data;
            renderEdu(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('eDetails').innerHTML =
                '<div class="text-danger small"><i class="bi bi-exclamation-triangle me-1"></i>' + escapeHtml(err.message) + '</div>';
        });
}

function renderEdu(d) {
    document.getElementById('eTitle').textContent = d.school_name + ' — Details';
    document.getElementById('eAvatarName').textContent = d.education_level || '—';
    document.getElementById('eAvatarSchool').textContent = d.school_name || '—';
    renderViewMode(d);
    toggleEditUI(false);
}

function renderViewMode(d) {
    const rows = [
        ['Education ID', d.education_id],
        ['School / Institution', d.school_name],
        ['Education Level', d.education_level],
        ['Major', d.major || '—'],
        ['Start Date', fmtDate(d.start_date)],
        ['End Date', d.end_date ? fmtDate(d.end_date) : 'Present'],
        ['Last Updated', fmtDate(d.updated_at)]
    ];
    let html = '<h6><i class="bi bi-info-circle me-1"></i>Record Details</h6>';
    rows.forEach(([label, value]) => {
        html += '<div class="e-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + escapeHtml(value == null ? '—' : String(value)) + '</span></div>';
    });
    document.getElementById('eDetails').innerHTML = html;
}

function renderEditMode(d) {
    const levels = ['High School', "Bachelor's Degree", "Master's Degree", 'Doctoral Degree'];
    let levelOpts = levels.map(lv =>
        '<option value="' + escapeHtml(lv) + '"' + ((d.education_level || '').toLowerCase() === lv.toLowerCase() ? ' selected' : '') + '>' + escapeHtml(lv) + '</option>'
    ).join('');

    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit Education Record</h6>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">School / Institution <span class="text-danger">*</span></label>' +
        '<input class="form-control form-control-sm" id="ee_school_name" value="' + escapeHtml(d.school_name || '') + '">' +
        '<span id="errEditSchool" class="field-error">School / Institution is required.</span></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Education Level <span class="text-danger">*</span></label>' +
        '<select class="form-select form-select-sm" id="ee_education_level">' + levelOpts + '</select></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Major</label>' +
        '<input class="form-control form-control-sm" id="ee_major" value="' + escapeHtml(d.major || '') + '"></div>' +
        '<div class="row"><div class="col-6 mb-2"><label class="lbl d-block mb-1">Start Date</label>' +
        '<input type="date" class="form-control form-control-sm" id="ee_start_date" value="' + toInputDate(d.start_date) + '"></div>' +
        '<div class="col-6 mb-2"><label class="lbl d-block mb-1">End Date</label>' +
        '<input type="date" class="form-control form-control-sm" id="ee_end_date" value="' + toInputDate(d.end_date) + '"></div></div>' +
        '<span id="errEditDates" class="field-error">End Date cannot be earlier than Start Date.</span>';

    document.getElementById('eDetails').innerHTML = html;

    ['ee_school_name', 'ee_education_level', 'ee_start_date', 'ee_end_date'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', () => validateEditEduForm(true));
            el.addEventListener('change', () => validateEditEduForm(true));
        }
    });
    validateEditEduForm(false);
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('eEditBtn').classList.toggle('d-none', on);
    document.getElementById('eDeleteBtn').classList.toggle('d-none', on);
    document.getElementById('eSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('eCancelBtn').classList.toggle('d-none', !on);
}

function deleteEduRow(rowEl) {
    if (!rowEl) return;
    const eduId = rowEl.dataset.eduId;
    const school = rowEl.dataset.school || 'this record';
    confirmAndDeleteEdu(eduId, school, false);
}

function confirmAndDeleteEdu(eduId, schoolName, closeModal) {
    showUiConfirm({
        title: 'Confirm Delete Education',
        message: 'Are you sure you want to delete "' + schoolName + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'delete',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(eduId), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(res => res.json())
                .then(j => {
                    if (j.error) throw new Error(j.error);
                    const row = document.querySelector('tr.edu-row[data-edu-id="' + eduId + '"]');
                    if (row) row.remove();
                    applyEduFilters();
                    if (closeModal) {
                        bootstrap.Modal.getOrCreateInstance(document.getElementById('eduModal')).hide();
                    }
                    Swal.fire({ icon: 'success', title: 'Deleted!', timer: 1200, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('eEditBtn').addEventListener('click', function () {
        if (!currentEdu) return;
        renderEditMode(currentEdu);
        toggleEditUI(true);
    });

    document.getElementById('eCancelBtn').addEventListener('click', function () {
        if (!currentEdu) return;
        renderViewMode(currentEdu);
        toggleEditUI(false);
    });

    document.getElementById('eSaveBtn').addEventListener('click', function () {
        if (!currentEdu || !validateEditEduForm(true)) return;

        const payload = {
            education_id: parseInt(currentEdu.education_id, 10),
            school_name: document.getElementById('ee_school_name').value.trim(),
            education_level: document.getElementById('ee_education_level').value,
            major: document.getElementById('ee_major').value.trim() || null,
            start_date: document.getElementById('ee_start_date').value || null,
            end_date: document.getElementById('ee_end_date').value || null
        };

        showUiConfirm({
            title: 'Confirm Update Education',
            message: 'Are you sure you want to update "' + payload.school_name + '"?',
            confirmText: 'Yes, Update',
            iconType: 'save',
            danger: false,
            onConfirm: function () {
                saveEduChanges(payload);
            }
        });
    });

    document.getElementById('eDeleteBtn').addEventListener('click', function () {
        if (!currentEdu) return;
        confirmAndDeleteEdu(currentEdu.education_id, currentEdu.school_name, true);
    });
});

function saveEduChanges(payload) {
    const btn = document.getElementById('eSaveBtn');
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

            currentEdu = Object.assign({}, currentEdu, payload);
            currentEdu.updated_at = '/Date(' + Date.now() + ')/';
            renderViewMode(currentEdu);
            document.getElementById('eTitle').textContent = payload.school_name + ' — Details';
            document.getElementById('eAvatarName').textContent = payload.education_level;
            document.getElementById('eAvatarSchool').textContent = payload.school_name;
            toggleEditUI(false);

            const row = document.querySelector('tr.edu-row[data-edu-id="' + currentEdu.education_id + '"]');
            if (row) {
                row.dataset.school = payload.school_name;
                row.dataset.level = payload.education_level;
                row.dataset.major = payload.major || '';

                const lvlPill = row.querySelector('.edu-level-pill');
                const schoolEl = row.querySelector('.edu-school-name');
                const majorEl = row.querySelector('.edu-major-text');
                const periodEl = row.querySelector('.edu-period-badge');

                if (lvlPill) lvlPill.textContent = payload.education_level;
                if (schoolEl) schoolEl.textContent = payload.school_name;
                if (majorEl) majorEl.textContent = payload.major || '—';
                if (periodEl) {
                    const startYr = payload.start_date ? payload.start_date.slice(0, 4) : '—';
                    const endYr = payload.end_date ? payload.end_date.slice(0, 4) : 'Present';
                    periodEl.textContent = startYr + ' - ' + endYr;
                }
            }

            applyEduFilters();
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

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>