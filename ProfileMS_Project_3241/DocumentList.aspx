<%@ Page Title="Documents" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="DocumentList.aspx.cs" Inherits="BophaKhmer.DocumentList" %>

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

        .doc-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 14px; }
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

        .filter-grid { display: grid; grid-template-columns: 1.4fr 1fr 1fr 1fr 1fr; gap: 12px; }
        .filter-label-pill, .form-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.35px; margin-bottom: 6px;
        }
        .filter-input, .filter-select {
            width: 100%; height: 40px; border: 1.5px solid #cbd5e1;
            border-radius: 10px; padding: 0 12px; font-size: 0.85rem; color: #0f172a; background-color: #fff;
        }
        .filter-input:focus, .filter-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.14);
        }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b; }
        .search-wrap .filter-input { padding-left: 34px; }

        .edit-clean-input, .edit-clean-select {
            width: 100%; border: 1.5px solid #cbd5e1; border-radius: 12px;
            font-size: 0.9rem; padding: 10px 14px; background-color: #ffffff; color: #0f172a; transition: 0.2s;
        }
        .edit-clean-input:focus, .edit-clean-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14); background-color: #ffffff;
        }

        .directory-table-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            flex: 1; min-height: 0; display: flex; flex-direction: column; overflow: hidden;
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

        .emp-code-pill {
            display: inline-block; background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.74rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-cat-general {
            display: inline-block; background: #e0f2fe; color: #0369a1; border: 1px solid #bae6fd;
            font-weight: 700; font-size: 0.73rem; padding: 3px 10px; border-radius: 999px;
        }
        .badge-cat-personal {
            display: inline-block; background: #fef3c7; color: #b45309; border: 1px solid #fde68a;
            font-weight: 700; font-size: 0.73rem; padding: 3px 10px; border-radius: 999px;
        }
        .badge-type {
            display: inline-block; background: #dcfce7; color: #15803d;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-conf {
            display: inline-block; background: #f1f5f9; color: #334155;
            border: 1px solid #cbd5e1; font-weight: 700; font-size: 0.74rem; padding: 4px 10px; border-radius: 999px;
        }

        /* Equal-Width 2x2 Action Grid (Preview, Edit, Download, Delete) */
        .action-group {
            display: grid;
            grid-template-columns: repeat(2, 96px);
            gap: 6px;
            justify-content: end;
            margin-left: auto;
        }
        .btn-ui-view, .btn-ui-edit, .btn-ui-download, .btn-ui-delete {
            width: 96px;
            height: 30px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
            padding: 0 8px;
            border-radius: 9px;
            font-weight: 700;
            font-size: 0.76rem;
            transition: 0.15s;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
            box-sizing: border-box;
        }
        .btn-ui-view, .btn-ui-edit {
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
        }
        .btn-ui-view:hover, .btn-ui-edit:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        .btn-ui-download {
            background: #ecfeff; border: 1px solid #99f6e4; color: #0f766e;
        }
        .btn-ui-download:hover { background: #0d9488; color: #fff; border-color: #0d9488; }

        .btn-ui-delete {
            background: #fef2f2; border: 1px solid #fecaca; color: #ef4444;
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

        #previewModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.3); }
        #previewModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #previewModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #previewModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .pv-media { flex: 1 1 50%; min-width: 300px; background: #0b1220; display: flex; align-items: center; justify-content: center; padding: 16px; min-height: 280px; }
        .pv-media img { max-width: 100%; max-height: 62vh; border-radius: 8px; box-shadow: 0 6px 24px rgba(0,0,0,0.4); }
        .pv-media iframe { width: 100%; height: 62vh; border: none; border-radius: 8px; background: #fff; }
        .pv-media .pv-prompt { color: #e2e8f0; text-align: center; padding: 24px; }
        .pv-media .pv-prompt i { font-size: 3rem; color: #60a5fa; margin-bottom: 12px; display: block; }
        .pv-info { flex: 1 1 50%; min-width: 320px; padding: 24px; background: #ffffff; max-height: 68vh; overflow-y: auto; }
        .pv-info h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 16px; padding-bottom: 10px; border-bottom: 1.5px solid #e2e8f0; }
        .pv-row { display: flex; justify-content: space-between; padding: 9px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; }
        .pv-row:last-child { border-bottom: none; }
        .pv-row .lbl { color: #64748b; font-weight: 600; text-transform: uppercase; font-size: 0.7rem; letter-spacing: 0.03em; }
        .pv-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 60%; }
        .pv-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

        /* Override fixed 96px inside modal footer where buttons have longer labels */
        .pv-footer .btn-ui-edit,
        .pv-footer .btn-ui-view,
        .pv-footer .btn-ui-download {
            width: auto;
            height: 40px;
            padding: 0 16px;
        }

        #uiConfirmModal { z-index: 1080 !important; background: rgba(15, 23, 42, 0.45); backdrop-filter: blur(2px); }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content {
            border-radius: 24px; border: 2px solid #3b82f6;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28);
            padding: 28px 24px 24px; text-align: center; background: #ffffff;
        }
        .confirm-icon-circle {
            width: 72px; height: 72px; border-radius: 50%; background: #dbeafe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center; margin: 0 auto 18px;
        }
        .confirm-icon-circle.is-danger { background: #fee2e2; color: #ef4444; }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px; transition: 0.15s; min-width: 115px;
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

        @media (max-width: 1100px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="doc-layout">
            <div class="page-header">
                <div>
                    <h4 class="page-title">All Employee Documents</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ឯកសារទូទៅ និងឯកសារផ្ទាល់ខ្លួនរបស់បុគ្គលិកទាំងអស់</p>
                </div>
                <a href="UploadDocument.aspx" class="btn-primary-ui">
                    <i class="bi bi-upload"></i> Upload Document
                </a>
            </div>

            <!-- Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-folder2-open"></i> Document Directory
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
                            <input type="text" id="docListSearch" class="filter-input" placeholder="Employee ID, title, type..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Category</span>
                        <select id="docListCategoryFilter" class="filter-select">
                            <option value="">All Categories</option>
                            <option value="general">General Document</option>
                            <option value="personal">Personal Document</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Document Type</span>
                        <select id="docListTypeFilter" class="filter-select">
                            <option value="">All Types</option>
                            <optgroup label="Personal Documents">
                                <option value="CV / Resume">CV / Resume</option>
                                <option value="National ID">National ID</option>
                                <option value="Passport">Passport</option>
                                <option value="Degree Certificate">Degree Certificate</option>
                                <option value="Employment Contract">Employment Contract</option>
                            </optgroup>
                            <optgroup label="General / Department Documents">
                                <option value="Official Announcement">Official Announcement</option>
                                <option value="Advertisement / Promotion">Advertisement / Promotion</option>
                                <option value="Official Letter">Official Letter</option>
                                <option value="Internal Memorandum">Internal Memorandum</option>
                                <option value="Department Notice">Department Notice</option>
                                <option value="Meeting Invitation">Meeting Invitation</option>
                                <option value="Event Information">Event Information</option>
                                <option value="Policy / Guidelines">Policy / Guidelines</option>
                                <option value="Report / Publication">Report / Publication</option>
                                <option value="Circular / Notification">Circular / Notification</option>
                                <option value="Public Information">Public Information</option>
                                <option value="Other Supporting Documents">Other Supporting Documents</option>
                            </optgroup>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Confidentiality</span>
                        <select id="docListConfFilter" class="filter-select">
                            <option value="">All Levels</option>
                            <option value="Public">Public</option>
                            <option value="Internal">Internal</option>
                            <option value="Confidential">Confidential</option>
                            <option value="Highly Confidential">Highly Confidential</option>
                            <option value="Restricted">Restricted</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="docListSortBy" class="filter-select">
                            <option value="newest">Newest First</option>
                            <option value="title_az">Title (A → Z)</option>
                            <option value="emp_az">Employee ID (A → Z)</option>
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
                                <th>Employee ID</th>
                                <th>Category</th>
                                <th>Document Title</th>
                                <th>Type</th>
                                <th>Expiry Date</th>
                                <th>Confidentiality</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="docListBody">
                            <asp:Repeater ID="rptDocs" runat="server" OnItemCommand="rptDocs_ItemCommand">
                                <ItemTemplate>
                                    <tr class="doc-list-row"
                                        data-doc-id='<%# Eval("document_id") %>'
                                        data-source='<%# Eval("doc_source") %>'
                                        data-emp='<%# HttpUtility.HtmlAttributeEncode(Eval("employee_id").ToString()) %>'
                                        data-title='<%# HttpUtility.HtmlAttributeEncode(Eval("document_title").ToString()) %>'
                                        data-type='<%# HttpUtility.HtmlAttributeEncode(Eval("document_type").ToString()) %>'
                                        data-conf='<%# HttpUtility.HtmlAttributeEncode(Eval("confidentiality_level").ToString()) %>'
                                        data-order='<%# Container.ItemIndex %>'
                                        onclick="openPreview(this, false);">
                                        <td><span class="emp-code-pill doc-emp-cell"><%# Eval("employee_id") %></span></td>
                                        <td>
                                            <span class='<%# Eval("doc_source").ToString() == "personal" ? "badge-cat-personal" : "badge-cat-general" %>'>
                                                <%# Eval("doc_source").ToString() == "personal" ? "Personal" : "General" %>
                                            </span>
                                        </td>
                                        <td class="fw-bold doc-title-cell" style="color:#0f172a;"><%# Eval("document_title") %></td>
                                        <td><span class="badge-type doc-type-cell"><%# Eval("document_type") %></span></td>
                                        <td class="doc-expiry-cell"><%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("dd MMM yyyy") : "N/A" %></td>
                                        <td><span class="badge-conf doc-conf-cell"><%# Eval("confidentiality_level") %></span></td>
                                        <td class="text-end" onclick="event.stopPropagation();">
                                            <div class="action-group">
                                                <button type="button" class="btn-ui-view" onclick="openPreview(this.closest('tr.doc-list-row'), false)">
                                                    <i class="bi bi-eye"></i> Preview
                                                </button>
                                                <button type="button" class="btn-ui-edit" onclick="openPreview(this.closest('tr.doc-list-row'), true)">
                                                    <i class="bi bi-pencil-square"></i> Edit
                                                </button>
                                                <asp:LinkButton ID="btnDownload" runat="server" CssClass="btn-ui-download"
                                                    CommandName="Download" CommandArgument='<%# Eval("doc_source") + ":" + Eval("document_id") %>'
                                                    OnClientClick="return confirmDownload(this);" title="Download">
                                                    <i class="bi bi-download"></i> Download
                                                </asp:LinkButton>
                                                <button type="button" class="btn-ui-delete" onclick="confirmDeleteDoc(this.closest('tr.doc-list-row'))">
                                                    <i class="bi bi-trash"></i> Delete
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
                    <span id="docListCountText">Showing 0 documents</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- Preview / Edit Modal -->
    <div class="modal fade" id="previewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-file-earmark-text me-2"></i><span id="pvTitle">Document Preview</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="pv-media" id="pvMedia">
                        <div class="pv-prompt">
                            <i class="bi bi-hourglass-split"></i>
                            <div>Loading preview…</div>
                        </div>
                    </div>
                    <div class="pv-info" id="pvInfo"></div>
                </div>
                <div class="pv-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-edit" id="pvEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-ui-view" id="pvOpenBtn">
                        <i class="bi bi-box-arrow-up-right me-1"></i> Open in New Tab
                    </button>
                    <button type="button" class="btn-ui-download" id="pvDownloadBtn">
                        <i class="bi bi-download me-1"></i> Download
                    </button>
                    <button type="button" class="btn-confirm-ok d-none" id="pvSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Save Changes
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="pvCancelBtn">Cancel</button>
                </div>
            </div>
        </div>
    </div>

    <!-- REUSABLE CONFIRMATION POPUP MODAL -->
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
    save: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/></svg>',
    download: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M5 20h14v-2H5v2zM19 9h-4V3H9v6H5l7 7 7-7z"/></svg>',
    trash: '<svg width="28" height="28" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>'
};

const IMAGE_EXTS = ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp', 'svg'];
let currentDoc = null;
let editing = false;
let confirmCallback = null;

function showUiConfirm({ title, message, confirmText, iconType, danger, onConfirm }) {
    const iconWrap = document.getElementById('uiConfirmIconWrap');
    const yesBtn = document.getElementById('uiConfirmYesBtn');

    document.getElementById('uiConfirmTitle').textContent = title || 'Confirm Action';
    document.getElementById('uiConfirmDesc').textContent = message || 'Are you sure you want to continue?';
    yesBtn.textContent = confirmText || 'Yes, Confirm';
    iconWrap.innerHTML = CONFIRM_ICONS[iconType] || CONFIRM_ICONS.save;

    iconWrap.classList.toggle('is-danger', !!danger);
    yesBtn.classList.toggle('is-danger', !!danger);

    confirmCallback = typeof onConfirm === 'function' ? onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

function confirmDownload(btn) {
    const row = btn.closest('tr.doc-list-row');
    const title = row ? (row.dataset.title || 'this file') : 'this file';

    showUiConfirm({
        title: 'Confirm Download Document',
        message: 'Are you sure you want to download "' + title + '"?',
        confirmText: 'Yes, Download',
        iconType: 'download',
        danger: false,
        onConfirm: function () {
            const href = btn.getAttribute('href') || '';
            const match = href.match(/__doPostBack\('([^']*)'\s*,\s*'([^']*)'\)/);
            if (match) {
                __doPostBack(match[1], match[2]);
            } else {
                __doPostBack(btn.name, '');
            }
        }
    });
    return false;
}

function confirmDeleteDoc(row) {
    if (!row) return;
    const docId = row.getAttribute('data-doc-id');
    const source = row.getAttribute('data-source') || 'general';
    const title = row.getAttribute('data-title') || 'this document';

    showUiConfirm({
        title: 'Confirm Delete Document',
        message: 'Are you sure you want to delete "' + title + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'trash',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(docId) + '&source=' + encodeURIComponent(source), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(r => r.json().then(j => ({ ok: r.ok, j })))
                .then(({ ok, j }) => {
                    if (!ok || j.error) throw new Error(j.error || 'Delete failed');
                    row.remove();
                    applyDocListFilters();
                    Swal.fire({ icon: 'success', title: 'Deleted!', text: 'Document deleted successfully.', timer: 1300, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

function openPreview(row, startInEdit) {
    if (!row) return;
    const docId = row.getAttribute('data-doc-id');
    const source = row.getAttribute('data-source') || 'general';
    if (!docId) return;

    editing = false;
    const modalEl = document.getElementById('previewModal');
    document.getElementById('pvTitle').textContent = 'Document Preview';
    document.getElementById('pvMedia').innerHTML =
        '<div class="pv-prompt"><i class="bi bi-hourglass-split"></i><div>Loading preview…</div></div>';
    document.getElementById('pvInfo').innerHTML =
        '<h6>Document Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(modalEl).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(docId) + '&source=' + encodeURIComponent(source), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load document details'); return r.json(); })
        .then(data => {
            currentDoc = data;
            renderPreview(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('pvMedia').innerHTML =
                '<div class="pv-prompt text-danger"><i class="bi bi-exclamation-triangle"></i><div>' +
                escapeHtml(err.message) + '</div></div>';
        });
}

function renderPreview(d) {
    const ext = (d.file_extension || '').toLowerCase().replace(/^\./, '');
    const src = encodeURIComponent(d.doc_source || 'general');
    const mediaUrl = window.location.pathname + '?previewId=' + encodeURIComponent(d.document_id) + '&source=' + src;
    const downloadUrl = window.location.pathname + '?downloadId=' + encodeURIComponent(d.document_id) + '&source=' + src;

    document.getElementById('pvTitle').textContent = d.document_title || 'Document Preview';

    const media = document.getElementById('pvMedia');
    if (IMAGE_EXTS.includes(ext)) {
        media.innerHTML = '<img src="' + mediaUrl + '" alt="' + escapeHtml(d.document_title) + '" />';
    } else if (ext === 'pdf' || ext === 'txt') {
        media.innerHTML = '<iframe src="' + mediaUrl + '" title="Preview"></iframe>';
    } else {
        media.innerHTML =
            '<div class="pv-prompt">' +
            '<i class="bi bi-file-earmark-arrow-down"></i>' +
            '<div class="mb-3">This file type (' + escapeHtml(ext.toUpperCase()) +
            ') cannot be previewed directly in the browser.</div>' +
            '<button type="button" class="btn btn-primary rounded-pill" onclick="window.open(\'' +
            mediaUrl + '\', \'_blank\')">' +
            '<i class="bi bi-box-arrow-up-right me-1"></i> Open in New Tab</button>' +
            '</div>';
    }

    renderViewMode(d);

    document.getElementById('pvOpenBtn').onclick = () => window.open(mediaUrl, '_blank');
    document.getElementById('pvDownloadBtn').onclick = () => window.location.href = downloadUrl;
}

function renderViewMode(d) {
    const rows = [
        ['Category', d.doc_source === 'personal' ? 'Personal Document' : 'General Document'],
        ['Document ID', d.document_id],
        ['Employee ID', d.employee_id],
        ['Employee Name', d.employee_name],
        ['Title', d.document_title],
        ['Type', d.document_type],
        ['File Name', d.original_file_name],
        ['Confidentiality', d.confidentiality_level],
        ['Status', d.document_status],
        ['Issue Date', fmtDate(d.issue_date)],
        ['Last Updated', fmtDate(d.updated_at)]
    ];
    let html = '<h6><i class="bi bi-info-circle me-1"></i>Document Details</h6>';
    rows.forEach(([label, value]) => {
        html += '<div class="pv-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + escapeHtml(value == null ? '—' : String(value)) +
            '</span></div>';
    });
    document.getElementById('pvInfo').innerHTML = html;
}

function renderEditMode(d) {
    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit ' + (d.doc_source === 'personal' ? 'Personal ' : 'General ') + 'Document</h6>' +
        '<div class="row g-3">' +
        '<div class="col-md-5">' +
        '<span class="form-label-pill">Employee ID <span class="text-danger">*</span></span>' +
        '<input type="text" class="edit-clean-input" id="ed_employee_id" placeholder="e.g. EMP001" value="' + escapeHtml(d.employee_id || '') + '" />' +
        '</div>' +
        '<div class="col-md-7">' +
        '<span class="form-label-pill">Document Type <span class="text-danger">*</span></span>' +
        '<input type="text" class="edit-clean-input" id="ed_document_type" placeholder="e.g. National ID" value="' + escapeHtml(d.document_type || '') + '" />' +
        '</div>' +
        '<div class="col-md-12">' +
        '<span class="form-label-pill">Document Title <span class="text-danger">*</span></span>' +
        '<input type="text" class="edit-clean-input" id="ed_document_title" placeholder="e.g. National ID Card" value="' + escapeHtml(d.document_title || '') + '" />' +
        '</div>' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Confidentiality</span>' +
        '<select class="edit-clean-select" id="ed_confidentiality_level">' +
        selOpt('Public', d.confidentiality_level) +
        selOpt('Internal', d.confidentiality_level) +
        selOpt('Confidential', d.confidentiality_level) +
        selOpt('Highly Confidential', d.confidentiality_level) +
        selOpt('Restricted', d.confidentiality_level) +
        '</select>' +
        '</div>' +
        '<div class="col-md-6">' +
        '<span class="form-label-pill">Status</span>' +
        '<select class="edit-clean-select" id="ed_document_status">' +
        selOpt('Valid', d.document_status) +
        selOpt('Expired', d.document_status) +
        selOpt('Pending', d.document_status) +
        selOpt('Archived', d.document_status) +
        '</select>' +
        '</div>' +
        '<div class="col-md-12">' +
        '<span class="form-label-pill">Issue Date <span class="text-muted fw-normal text-lowercase">(optional)</span></span>' +
        '<input type="date" class="edit-clean-input" id="ed_issue_date" value="' + toInputDate(d.issue_date) + '" />' +
        '</div>' +
        '<div class="col-md-12 text-muted small">' +
        '<i class="bi bi-info-circle me-1"></i>File replacement is not available here. Upload a new document if you need to change the file.' +
        '</div>' +
        '</div>';
    document.getElementById('pvInfo').innerHTML = html;
}

function selOpt(val, current) {
    const v = (current == null ? '' : String(current)).toLowerCase();
    const s = (val.toLowerCase() === v) ? ' selected' : '';
    return '<option value="' + val + '"' + s + '>' + val + '</option>';
}

function toInputDate(v) {
    if (!v) return '';
    let d;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else {
        d = new Date(v);
    }
    if (!d || isNaN(d.getTime())) return '';
    return d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('pvEditBtn').classList.toggle('d-none', on);
    document.getElementById('pvOpenBtn').classList.toggle('d-none', on);
    document.getElementById('pvDownloadBtn').classList.toggle('d-none', on);
    document.getElementById('pvSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('pvCancelBtn').classList.toggle('d-none', !on);
}

function applyDocListFilters() {
    const tbody = document.getElementById('docListBody');
    const countText = document.getElementById('docListCountText');
    if (!tbody) return;

    const q = (document.getElementById('docListSearch')?.value || '').trim().toLowerCase();
    const catVal = document.getElementById('docListCategoryFilter')?.value || '';
    const typeVal = document.getElementById('docListTypeFilter')?.value || '';
    const confVal = document.getElementById('docListConfFilter')?.value || '';
    const sortVal = document.getElementById('docListSortBy')?.value || 'newest';

    const rows = Array.from(tbody.querySelectorAll('tr.doc-list-row'));
    rows.sort((a, b) => {
        if (sortVal === 'title_az') return (a.dataset.title || '').toLowerCase().localeCompare((b.dataset.title || '').toLowerCase());
        if (sortVal === 'emp_az') return (a.dataset.emp || '').toLowerCase().localeCompare((b.dataset.emp || '').toLowerCase());
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const emp = (r.dataset.emp || '').toLowerCase();
        const title = (r.dataset.title || '').toLowerCase();
        const type = r.dataset.type || '';
        const conf = r.dataset.conf || '';
        const src = r.dataset.source || 'general';

        const matchQ = !q || emp.includes(q) || title.includes(q) || type.toLowerCase().includes(q);
        const matchCat = !catVal || src === catVal;
        const matchType = !typeVal || type === typeVal;
        const matchConf = !confVal || conf === confVal;
        const show = matchQ && matchCat && matchType && matchConf;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' document' + (rows.length === 1 ? '' : 's');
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

    ['docListSearch', 'docListCategoryFilter', 'docListTypeFilter', 'docListConfFilter', 'docListSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyDocListFilters);
            el.addEventListener('change', applyDocListFilters);
        }
    });
    applyDocListFilters();

    document.getElementById('pvEditBtn').addEventListener('click', function () {
        if (!currentDoc) return;
        renderEditMode(currentDoc);
        toggleEditUI(true);
    });

    document.getElementById('pvCancelBtn').addEventListener('click', function () {
        if (!currentDoc) return;
        renderViewMode(currentDoc);
        toggleEditUI(false);
    });

    document.getElementById('pvSaveBtn').addEventListener('click', function () {
        if (!currentDoc) return;

        const payload = {
            document_id: parseInt(currentDoc.document_id, 10),
            doc_source: currentDoc.doc_source || 'general',
            employee_id: document.getElementById('ed_employee_id').value.trim(),
            document_title: document.getElementById('ed_document_title').value.trim(),
            document_type: document.getElementById('ed_document_type').value.trim(),
            confidentiality_level: document.getElementById('ed_confidentiality_level').value,
            document_status: document.getElementById('ed_document_status').value,
            issue_date: document.getElementById('ed_issue_date').value || null
        };

        if (!payload.employee_id || !payload.document_title || !payload.document_type) {
            Swal.fire('Missing fields', 'Employee ID, Title and Type are required.', 'warning');
            return;
        }

        showUiConfirm({
            title: 'Confirm Update Document',
            message: "Are you sure you want to update this document's information?",
            confirmText: 'Yes, Update',
            iconType: 'save',
            danger: false,
            onConfirm: function () {
                saveDocListChanges(payload);
            }
        });
    });
});

function saveDocListChanges(payload) {
    const btn = document.getElementById('pvSaveBtn');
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

            currentDoc = Object.assign({}, currentDoc, payload);
            currentDoc.updated_at = '/Date(' + Date.now() + ')/';
            renderViewMode(currentDoc);
            toggleEditUI(false);
            document.getElementById('pvTitle').textContent = payload.document_title;

            const tr = document.querySelector('tr.doc-list-row[data-doc-id="' + currentDoc.document_id + '"][data-source="' + payload.doc_source + '"]');
            if (tr) {
                tr.dataset.emp = payload.employee_id;
                tr.dataset.title = payload.document_title;
                tr.dataset.type = payload.document_type;
                tr.dataset.conf = payload.confidentiality_level;

                const empCell = tr.querySelector('.doc-emp-cell');
                const titleCell = tr.querySelector('.doc-title-cell');
                const typeCell = tr.querySelector('.doc-type-cell');
                const confCell = tr.querySelector('.doc-conf-cell');

                if (empCell) empCell.textContent = payload.employee_id;
                if (titleCell) titleCell.textContent = payload.document_title;
                if (typeCell) typeCell.textContent = payload.document_type;
                if (confCell) confCell.textContent = payload.confidentiality_level;
            }

            applyDocListFilters();
            Swal.fire({ icon: 'success', title: 'Saved', timer: 1200, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Save Changes';
            Swal.fire('Error', err.message, 'error');
        });
}

function fmtDate(v) {
    if (v == null || v === '') return '—';
    let d = null;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else {
        d = new Date(v);
    }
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