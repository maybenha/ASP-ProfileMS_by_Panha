<%@ Page Title="General Document" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyDocuments.aspx.cs" Inherits="BophaKhmer.MyDocuments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
            --blue-border: #93c5fd;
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

        .docs-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; flex-wrap: wrap; gap: 10px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Filter Card */
        .directory-filter-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 14px 18px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            flex-shrink: 0;
        }
        .filter-top-row {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 10px; flex-wrap: wrap; gap: 10px;
        }
        .directory-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 4px 12px; border-radius: 10px;
            border: 1.5px solid #3b82f6; color: #1d4ed8;
            font-weight: 700; font-size: 0.82rem; background: #ffffff;
        }
        .realtime-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 12px; border-radius: 999px;
            background: #ecfdf5; border: 1px solid #a7f3d0;
            color: #059669; font-weight: 700; font-size: 0.76rem;
        }
        .realtime-dot { width: 7px; height: 7px; border-radius: 50%; background: #10b981; display: inline-block; }

        .filter-grid { display: grid; grid-template-columns: 1.5fr 1fr 1fr 1fr; gap: 12px; }
        .filter-label-pill, .form-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.7rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.35px; margin-bottom: 5px;
        }

        .filter-input, .filter-select {
            width: 100%; height: 38px; border: 1.5px solid #cbd5e1;
            border-radius: 10px; padding: 0 12px; font-size: 0.84rem; color: #0f172a;
            background-color: #ffffff; transition: 0.2s;
        }
        .filter-select {
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            padding-right: 2.3rem;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%231d4ed8' stroke-linecap='round' stroke-linejoin='round' stroke-width='2.2' d='m2 5 6 6 6-6'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 0.75rem center;
            background-size: 13px 11px;
            cursor: pointer;
        }
        .filter-input:focus, .filter-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.14);
            background-color: #ffffff;
        }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b; }
        .search-wrap .filter-input { padding-left: 34px; }

        /* Left & Right Split Panels */
        .docs-panels-grid {
            flex: 1;
            min-height: 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .directory-table-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            display: flex;
            flex-direction: column;
            min-height: 0;
            min-width: 0;
            overflow: hidden;
        }
        .section-card-header {
            padding: 12px 16px;
            background: #f8fafc;
            border-bottom: 1.5px solid #e2e8f0;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 10px;
            flex-shrink: 0;
        }
        .section-header-left { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; min-width: 0; }
        .section-count-right { white-space: nowrap; flex-shrink: 0; }
        .section-title-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 10px; border-radius: 10px;
            background: #eff6ff; border: 1.5px solid #93c5fd;
            color: #1d4ed8; font-weight: 800; font-size: 0.78rem;
            white-space: nowrap;
        }
        .section-title-pill.is-dept {
            background: #ecfeff; border-color: #99f6e4; color: #0f766e;
        }
        .dept-name-badge {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 9px; border-radius: 999px;
            background: #e0f2fe; color: #0369a1; font-weight: 700; font-size: 0.72rem;
            white-space: nowrap;
        }
        .access-badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 3px 9px; border-radius: 999px;
            font-weight: 700; font-size: 0.7rem;
            white-space: nowrap;
        }
        .access-badge.owner { background: #dcfce7; color: #15803d; border: 1px solid #bbf7d0; }
        .access-badge.readonly { background: #f1f5f9; color: #475569; border: 1px solid #cbd5e1; }

        /* Table inside each panel (fits cleanly without horizontal scroll) */
        .table-scroll {
            flex: 1;
            min-height: 0;
            overflow-y: auto;
            overflow-x: hidden;
            padding: 0 12px;
        }
        .table-scroll::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-scroll::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .doc-table { width: 100%; border-collapse: collapse; table-layout: auto; }
        .doc-table thead th {
            position: sticky; top: 0; background: #ffffff; z-index: 2;
            font-size: 0.68rem; font-weight: 800; color: #1d4ed8;
            text-transform: uppercase; letter-spacing: 0.04em;
            padding: 11px 6px 9px; border-bottom: 1.5px solid #93c5fd; text-align: left;
            white-space: nowrap;
        }
        .doc-table tbody tr { border-bottom: 1px solid #f1f5f9; transition: background 0.15s; }
        .doc-table tbody tr:hover { background: #f8fafc; }
        .doc-table tbody td { padding: 10px 6px; vertical-align: middle; font-size: 0.8rem; color: #334155; }

        .doc-title-row { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
        .code-pill {
            display: inline-block; background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.66rem; padding: 2px 7px;
            border-radius: 999px; text-transform: uppercase; flex-shrink: 0;
        }
        .doc-title-link {
            font-weight: 800; color: #0f172a; cursor: pointer; text-decoration: none;
            font-size: 0.83rem; word-break: break-word; line-height: 1.3;
        }
        .doc-title-link:hover { color: #2563eb; text-decoration: underline; }
        .doc-sub {
            font-size: 0.7rem;
            color: #64748b;
            margin-top: 3px;
            font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace;
            letter-spacing: 0.2px;
            word-break: break-all;
        }

        .type-badge {
            display: inline-flex; align-items: center; gap: 4px;
            padding: 3px 8px; border-radius: 999px;
            background: #dcfce7; color: #15803d; font-size: 0.7rem; font-weight: 700;
            white-space: normal; line-height: 1.25;
        }
        .expiry-sub { font-size: 0.7rem; color: #64748b; margin-top: 4px; white-space: nowrap; }

        .owner-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 2px 8px; border-radius: 8px;
            background: #f1f5f9; border: 1px solid #cbd5e1;
            color: #0f172a; font-size: 0.72rem; font-weight: 700; margin-top: 4px;
            max-width: 100%;
        }

        /* Single-Row Preview Cell */
        .preview-col-cell { width: 86px; min-width: 82px; }
        .doc-row-preview {
            width: 82px;
            height: 48px;
            border-radius: 10px;
            background: #f8fafc;
            border: 1.5px solid #cbd5e1;
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            cursor: pointer;
            transition: border-color 0.15s, transform 0.15s;
        }
        .doc-row-preview:hover { border-color: #2563eb; transform: scale(1.02); }
        .doc-row-preview img { width: 100%; height: 100%; object-fit: cover; display: block; }
        .row-preview-file {
            width: 100%; height: 100%;
            display: flex; align-items: center; justify-content: center; gap: 5px;
            padding: 0 6px; color: #1e293b; font-size: 0.7rem; font-weight: 700;
        }
        .file-icon-svg { width: 20px; height: 20px; flex-shrink: 0; }

        /* Action Buttons: Left Panel (2x2) & Right Panel (2 stacked rows: Preview top, Download below) */
        .action-group {
            display: grid;
            grid-template-columns: repeat(2, 82px);
            gap: 5px;
            justify-content: end;
            margin-left: auto;
        }
        .action-group-vertical {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 6px;
            margin-left: auto;
        }
        .btn-ui-view, .btn-ui-edit, .btn-ui-download, .btn-ui-delete {
            width: 82px;
            height: 28px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 4px;
            padding: 0 6px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 0.71rem;
            transition: 0.15s;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
            box-sizing: border-box;
        }
        .action-group-vertical .btn-ui-view,
        .action-group-vertical .btn-ui-download {
            width: 96px;
            height: 29px;
            font-size: 0.73rem;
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
            padding: 10px 16px; border-top: 1px solid #f1f5f9;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 0.78rem; color: #64748b; background: #fff; flex-shrink: 0;
        }
        .page-badge {
            width: 26px; height: 26px; border-radius: 7px;
            background: #2563eb; color: #fff; font-weight: 700; font-size: 0.76rem;
            display: inline-flex; align-items: center; justify-content: center;
        }

        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            height: 42px; padding: 0 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
            display: inline-flex; align-items: center; justify-content: center; gap: 6px;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        .empty-state {
            flex: 1;
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            text-align: center; color: #64748b; padding: 28px;
        }
        .empty-icon {
            width: 72px; height: 72px; border-radius: 50%;
            background: #eff6ff; color: #2563eb;
            display: flex; align-items: center; justify-content: center;
            font-size: 2rem; margin-bottom: 12px; border: 2px dashed #93c5fd;
        }

        /* Clean Modal Inputs + Crisp Dropdown Arrows */
        #editDocModal .form-control, #editDocModal .form-select,
        #uploadDocModal .form-control, #uploadDocModal .form-select {
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background-color: #ffffff;
            color: #0f172a;
        }
        #editDocModal .form-select, #uploadDocModal .form-select {
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            padding-right: 2.5rem;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%231d4ed8' stroke-linecap='round' stroke-linejoin='round' stroke-width='2.2' d='m2 5 6 6 6-6'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 0.85rem center;
            background-size: 13px 11px;
            cursor: pointer;
        }
        #editDocModal .form-control:focus, #editDocModal .form-select:focus,
        #uploadDocModal .form-control:focus, #uploadDocModal .form-select:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14);
            background-color: #ffffff;
        }

        /* Drag & Drop + Pre-Upload Preview */
        .file-upload-wrapper {
            position: relative;
            border: 2px dashed #93c5fd;
            border-radius: 14px;
            padding: 18px;
            text-align: center;
            background: #f8fafc;
            transition: 0.2s;
            cursor: pointer;
        }
        .file-upload-wrapper:hover, .file-upload-wrapper.drag-over {
            background: #eff6ff;
            border-color: #2563eb;
        }
        .file-upload-wrapper input[type="file"] {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%; opacity: 0; cursor: pointer; z-index: 2;
        }
        .pre-upload-preview {
            margin-top: 12px;
            border: 1.5px solid #93c5fd;
            border-radius: 14px;
            background: #ffffff;
            padding: 12px;
        }
        .preview-meta-bar {
            display: flex; justify-content: space-between; align-items: center;
            gap: 8px; flex-wrap: wrap;
            padding-bottom: 8px; border-bottom: 1px solid #e2e8f0; margin-bottom: 10px;
        }
        .preview-meta-bar .btn-ui-delete { width: 98px; }
        .preview-file-badge {
            background: #dbeafe; color: #1d4ed8; font-weight: 800;
            font-size: 0.72rem; padding: 3px 10px; border-radius: 999px;
        }
        .preview-stage {
            background: #f8fafc; border-radius: 10px; border: 1px solid #e2e8f0;
            padding: 10px; text-align: center;
        }
        .preview-stage img { max-width: 100%; max-height: 180px; border-radius: 8px; object-fit: contain; cursor: pointer; }
        .preview-stage iframe { width: 100%; height: 220px; border: none; border-radius: 8px; background: #fff; }

        /* Confirm Popup Modal */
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

        /* Equal-Width Modal Footer Buttons */
        .btn-confirm-cancel, .btn-confirm-ok {
            width: 150px;
            height: 42px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            font-weight: 700;
            font-size: 0.88rem;
            padding: 0 14px;
            border-radius: 12px;
            transition: 0.15s;
            cursor: pointer;
            text-decoration: none;
            white-space: nowrap;
        }
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; color: #0f172a; }
        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35);
        }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); color: #fff; }
        .btn-confirm-ok.is-danger { background: #ef4444; box-shadow: 0 8px 20px rgba(239, 68, 68, 0.35); }
        .btn-confirm-ok.is-danger:hover { background: #dc2626; }

        .preview-modal .modal-content { border-radius: 20px; border: 2px solid #93c5fd; overflow: hidden; }
        .preview-modal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; }
        .preview-body { padding: 0; text-align: center; background: #f8fafc; min-height: 300px; display: flex; align-items: center; justify-content: center; }
        .preview-body img { max-width: 100%; max-height: 70vh; object-fit: contain; }
        .preview-body iframe { width: 100%; height: 70vh; border: none; }

        @media (max-width: 1100px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
            .docs-panels-grid { grid-template-columns: 1fr; }
            .directory-table-card { min-height: 320px; }
            .table-scroll { overflow-x: auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="docs-layout">

            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">General Documents</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ឯកសារទូទៅ និងឯកសារក្នុងផ្នែកដូចគ្នា</p>
                </div>
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#uploadDocModal">
                    <i class="bi bi-cloud-upload-fill"></i> Upload Document
                </button>
            </div>

            <!-- Filter Bar -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-folder2-open"></i> General Document Directory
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
                            <input type="text" id="docSearchInput" class="filter-input" placeholder="Title, file code, owner..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Document Type</span>
                        <select id="docTypeFilter" class="filter-select">
                            <option value="">All Types</option>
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
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Format</span>
                        <select id="docFormatFilter" class="filter-select">
                            <option value="">All Formats</option>
                            <option value="PDF Document">PDF Document</option>
                            <option value="Image">Image</option>
                            <option value="Word Document">Word Document</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="docSortBy" class="filter-select">
                            <option value="newest">Newest First</option>
                            <option value="az">Title (A → Z)</option>
                            <option value="za">Title (Z → A)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- LEFT & RIGHT PANELS -->
            <div class="docs-panels-grid">

                <!-- LEFT PANEL: MY GENERAL DOCUMENTS (Edit & Delete Allowed) -->
                <div class="directory-table-card">
                    <div class="section-card-header">
                        <div class="section-header-left">
                            <span class="section-title-pill">
                                <i class="bi bi-person-lines-fill"></i> My General Documents
                            </span>
                            <span class="access-badge owner">
                                <i class="bi bi-check-circle-fill"></i> Edit &amp; Delete
                            </span>
                        </div>
                        <span class="text-muted small fw-semibold section-count-right" id="myDocCountBadge">0 documents</span>
                    </div>

                    <asp:Repeater ID="rptDocs" runat="server">
                        <HeaderTemplate>
                            <div class="table-scroll">
                                <table class="doc-table" id="myDocTable">
                                    <thead>
                                        <tr>
                                            <th>Document</th>
                                            <th>Type &amp; Expiry</th>
                                            <th>Preview</th>
                                            <th style="text-align:right;">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="myDocTableBody">
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="doc-row my-doc-row"
                                data-doc-id='<%# Eval("document_id") %>'
                                data-title='<%# HttpUtility.HtmlAttributeEncode(Eval("document_title").ToString()) %>'
                                data-filename='<%# HttpUtility.HtmlAttributeEncode(GetMaskedFileName(Eval("document_id"), Eval("original_file_name"), Eval("file_extension"))) %>'
                                data-owner=''
                                data-type='<%# HttpUtility.HtmlAttributeEncode(Eval("document_type").ToString()) %>'
                                data-format='<%# HttpUtility.HtmlAttributeEncode(GetFileTypeLabel(Eval("file_extension"))) %>'
                                data-path='<%# HttpUtility.HtmlAttributeEncode(GetPreviewUrl(Eval("document_id"))) %>'
                                data-ext='<%# HttpUtility.HtmlAttributeEncode(Eval("file_extension").ToString().ToLower().Replace(".", "")) %>'
                                data-expiry='<%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("yyyy-MM-dd") : "" %>'
                                data-order='<%# Container.ItemIndex %>'>
                                <td>
                                    <div class="doc-title-row">
                                        <span class="code-pill doc-ext-pill"><%# Eval("file_extension").ToString().ToUpper().Replace(".", "") %></span>
                                        <a href="javascript:void(0)" class="doc-title-link" onclick="openPreviewFromRow(this)">
                                            <%# Eval("document_title") %>
                                        </a>
                                    </div>
                                    <div class="doc-sub"><%# GetMaskedFileName(Eval("document_id"), Eval("original_file_name"), Eval("file_extension")) %></div>
                                </td>
                                <td>
                                    <span class="type-badge doc-type-badge"><%# Eval("document_type") %></span>
                                    <div class="expiry-sub doc-expiry-cell">
                                        <%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("dd MMM yyyy") : "No Expiry" %>
                                    </div>
                                </td>
                                <td class="preview-col-cell">
                                    <div class="doc-row-preview doc-thumb" onclick="openPreviewFromRow(this)" title="Click to preview">
                                        <asp:Literal ID="litPreview" runat="server" Text='<%# GetFilePreviewHtml(Eval("document_id"), Eval("file_extension")) %>'></asp:Literal>
                                    </div>
                                </td>
                                <td>
                                    <div class="action-group">
                                        <button type="button" class="btn-ui-view" onclick="openPreviewFromRow(this)">
                                            <i class="bi bi-eye"></i> Preview
                                        </button>
                                        <button type="button" class="btn-ui-edit" onclick="openEditDocModal(this)">
                                            <i class="bi bi-pencil-square"></i> Edit
                                        </button>
                                        <a class="btn-ui-download doc-download-link" href='<%# GetDownloadUrl(Eval("document_id")) %>'>
                                            <i class="bi bi-download"></i> Download
                                        </a>
                                        <button type="button" class="btn-ui-delete" onclick="confirmDeleteDoc(this)">
                                            <i class="bi bi-trash"></i> Delete
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                        <tr class="no-filter-match d-none" id="myNoMatchRow">
                                            <td colspan="4" class="text-center text-muted py-4">No matching general documents found.</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="lblEmpty" runat="server" Visible="false" CssClass="empty-state">
                        <div class="empty-icon"><i class="bi bi-folder-x"></i></div>
                        <h5 style="color:#0f172a; font-weight:800;">No General Documents Found</h5>
                        <p class="khmer-text mb-0 small">មិនទាន់មានឯកសារទូទៅត្រូវបានផ្ទុកឡើងសម្រាប់អ្នកទេ។</p>
                    </asp:Panel>

                    <div class="table-footer">
                        <span id="docCountText">Showing 0 documents</span>
                        <span class="page-badge">1</span>
                    </div>
                </div>

                <!-- RIGHT PANEL: SAME DEPARTMENT DOCUMENTS (View Only, Stacked Preview + Download, Owner Name Only) -->
                <div class="directory-table-card">
                    <div class="section-card-header">
                        <div class="section-header-left">
                            <span class="section-title-pill is-dept">
                                <i class="bi bi-building"></i> Department Documents
                            </span>
                            <span class="dept-name-badge">
                                <i class="bi bi-diagram-3-fill"></i>
                                <asp:Literal ID="litDeptName" runat="server" Text="Department"></asp:Literal>
                            </span>
                            <span class="access-badge readonly">
                                <i class="bi bi-lock-fill"></i> View Only
                            </span>
                        </div>
                        <span class="text-muted small fw-semibold section-count-right" id="deptDocCountBadge">0 documents</span>
                    </div>

                    <asp:Repeater ID="rptDeptDocs" runat="server">
                        <HeaderTemplate>
                            <div class="table-scroll">
                                <table class="doc-table" id="deptDocTable">
                                    <thead>
                                        <tr>
                                            <th>Document &amp; Owner</th>
                                            <th>Type &amp; Expiry</th>
                                            <th>Preview</th>
                                            <th style="text-align:right;">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody id="deptDocTableBody">
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="doc-row dept-doc-row"
                                data-doc-id='<%# Eval("document_id") %>'
                                data-title='<%# HttpUtility.HtmlAttributeEncode(Eval("document_title").ToString()) %>'
                                data-filename='<%# HttpUtility.HtmlAttributeEncode(GetMaskedFileName(Eval("document_id"), Eval("original_file_name"), Eval("file_extension"))) %>'
                                data-owner='<%# HttpUtility.HtmlAttributeEncode(Eval("owner_name").ToString()) %>'
                                data-type='<%# HttpUtility.HtmlAttributeEncode(Eval("document_type").ToString()) %>'
                                data-format='<%# HttpUtility.HtmlAttributeEncode(GetFileTypeLabel(Eval("file_extension"))) %>'
                                data-path='<%# HttpUtility.HtmlAttributeEncode(GetPreviewUrl(Eval("document_id"))) %>'
                                data-ext='<%# HttpUtility.HtmlAttributeEncode(Eval("file_extension").ToString().ToLower().Replace(".", "")) %>'
                                data-order='<%# Container.ItemIndex %>'>
                                <td>
                                    <div class="doc-title-row">
                                        <span class="code-pill"><%# Eval("file_extension").ToString().ToUpper().Replace(".", "") %></span>
                                        <a href="javascript:void(0)" class="doc-title-link" onclick="openPreviewFromRow(this)">
                                            <%# Eval("document_title") %>
                                        </a>
                                    </div>
                                    <div class="doc-sub"><%# GetMaskedFileName(Eval("document_id"), Eval("original_file_name"), Eval("file_extension")) %></div>
                                    <span class="owner-pill">
                                        <i class="bi bi-person-fill text-primary"></i> <%# Eval("owner_name") %>
                                    </span>
                                </td>
                                <td>
                                    <span class="type-badge"><%# Eval("document_type") %></span>
                                    <div class="expiry-sub">
                                        <%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("dd MMM yyyy") : "No Expiry" %>
                                    </div>
                                </td>
                                <td class="preview-col-cell">
                                    <div class="doc-row-preview" onclick="openPreviewFromRow(this)" title="Click to preview">
                                        <asp:Literal ID="litDeptPreview" runat="server" Text='<%# GetFilePreviewHtml(Eval("document_id"), Eval("file_extension")) %>'></asp:Literal>
                                    </div>
                                </td>
                                <td>
                                    <div class="action-group-vertical">
                                        <button type="button" class="btn-ui-view" onclick="openPreviewFromRow(this)">
                                            <i class="bi bi-eye"></i> Preview
                                        </button>
                                        <a class="btn-ui-download" href='<%# GetDownloadUrl(Eval("document_id")) %>'>
                                            <i class="bi bi-download"></i> Download
                                        </a>
                                    </div>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                                        <tr class="no-filter-match d-none" id="deptNoMatchRow">
                                            <td colspan="4" class="text-center text-muted py-4">No matching department documents found.</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>
                        </FooterTemplate>
                    </asp:Repeater>

                    <asp:Panel ID="lblDeptEmpty" runat="server" Visible="false" CssClass="empty-state">
                        <div class="empty-icon"><i class="bi bi-people"></i></div>
                        <h5 style="color:#0f172a; font-weight:800;">No Department Documents</h5>
                        <p class="khmer-text mb-0 small">មិនទាន់មានឯកសាររបស់បុគ្គលិកផ្សេងទៀតក្នុងផ្នែកតែមួយទេ។</p>
                    </asp:Panel>

                    <div class="table-footer">
                        <span id="deptDocCountText">Showing 0 department documents</span>
                        <span class="page-badge">1</span>
                    </div>
                </div>

            </div>
        </div>
    </div>

    <!-- PREVIEW MODAL -->
    <div class="modal fade preview-modal" id="previewModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="previewTitle">File Preview</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-0">
                    <div class="preview-body" id="previewContainer"></div>
                </div>
                <div class="modal-footer">
                    <a id="openInNewTab" href="#" target="_blank" class="btn-confirm-cancel"><i class="bi bi-box-arrow-up-right"></i> Open Tab</a>
                    <button type="button" class="btn-confirm-ok" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <!-- UPLOAD DOCUMENT MODAL -->
    <div class="modal fade" id="uploadDocModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-cloud-upload-fill me-2"></i>Upload General Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row g-3">
                        <div class="col-md-12">
                            <span class="form-label-pill">Document Title <span class="text-danger">*</span></span>
                            <asp:TextBox ID="txtDocTitle" runat="server" CssClass="form-control" placeholder="e.g. Department Notice"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Document Type <span class="text-danger">*</span></span>
                            <asp:DropDownList ID="ddlDocType" runat="server" CssClass="form-select">
                                <asp:ListItem Value="">Select Document Type</asp:ListItem>
                                <asp:ListItem>Official Announcement</asp:ListItem>
                                <asp:ListItem>Advertisement / Promotion</asp:ListItem>
                                <asp:ListItem>Official Letter</asp:ListItem>
                                <asp:ListItem>Internal Memorandum</asp:ListItem>
                                <asp:ListItem>Department Notice</asp:ListItem>
                                <asp:ListItem>Meeting Invitation</asp:ListItem>
                                <asp:ListItem>Event Information</asp:ListItem>
                                <asp:ListItem>Policy / Guidelines</asp:ListItem>
                                <asp:ListItem>Report / Publication</asp:ListItem>
                                <asp:ListItem>Circular / Notification</asp:ListItem>
                                <asp:ListItem>Public Information</asp:ListItem>
                                <asp:ListItem>Other Supporting Documents</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Expiry Date <span class="text-muted fw-normal text-lowercase">(optional)</span></span>
                            <input type="date" id="txtUploadExpiry" name="uploadExpiryDate" class="form-control" />
                        </div>
                        <div class="col-md-12">
                            <span class="form-label-pill">Select File <span class="text-danger">*</span></span>
                            <div class="file-upload-wrapper" id="uploadDropZone">
                                <asp:FileUpload ID="fuDocument" runat="server" CssClass="form-control" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" />
                                <div style="font-size:1.8rem; color:#2563eb;"><i class="bi bi-cloud-arrow-up-fill"></i></div>
                                <div class="fw-bold" style="color:#0f172a; font-size:0.88rem;">Click to browse or drag &amp; drop file here</div>
                                <div class="text-muted small mt-1">
                                    Max 10MB (PDF, JPG, PNG, DOC, DOCX). <span class="text-danger fw-semibold">Cannot upload MP3 or MP4.</span>
                                </div>
                            </div>

                            <div class="pre-upload-preview d-none" id="uploadPrePreviewBox">
                                <div class="preview-meta-bar">
                                    <div class="d-flex align-items-center gap-2 flex-wrap">
                                        <span class="preview-file-badge" id="uploadPreExtBadge">FILE</span>
                                        <strong id="uploadPreFileName" style="color:#0f172a; font-size:0.84rem; font-family:monospace;"></strong>
                                        <span class="text-muted small" id="uploadPreFileSize"></span>
                                    </div>
                                    <button type="button" class="btn-ui-delete" onclick="clearUploadSelection()">
                                        <i class="bi bi-x-circle"></i> Remove
                                    </button>
                                </div>
                                <div class="preview-stage" id="uploadPreStage"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmUpload()">
                        <i class="bi bi-cloud-arrow-up"></i> Upload File
                    </button>
                    <asp:Button ID="btnUpload" runat="server" Text="Upload File" CssClass="d-none" OnClick="btnUpload_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- EDIT DOCUMENT MODAL (Own Documents Only) -->
    <div class="modal fade" id="editDocModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-pencil-square me-2"></i>Edit General Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <input type="hidden" id="ed_document_id" />
                    <div class="row g-3">
                        <div class="col-md-12">
                            <span class="form-label-pill">Document Title <span class="text-danger">*</span></span>
                            <input type="text" id="ed_document_title" class="form-control" placeholder="e.g. Department Notice" />
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Document Type <span class="text-danger">*</span></span>
                            <select id="ed_document_type" class="form-select">
                                <option value="">Select Document Type</option>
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
                            </select>
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Expiry Date <span class="text-muted fw-normal text-lowercase">(optional)</span></span>
                            <input type="date" id="ed_expiry_date" class="form-control" />
                        </div>
                        <div class="col-md-12">
                            <span class="form-label-pill">Replace File <span class="text-muted fw-normal text-lowercase">(optional)</span></span>
                            <div class="file-upload-wrapper" id="editDropZone">
                                <input type="file" id="ed_file" class="form-control" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" />
                                <div style="font-size:1.6rem; color:#2563eb;"><i class="bi bi-cloud-arrow-up-fill"></i></div>
                                <div class="fw-bold" style="color:#0f172a; font-size:0.86rem;">Click to browse or drag &amp; drop replacement file</div>
                                <div class="text-muted small mt-1" id="ed_current_file">Current file: —</div>
                                <div class="text-muted small">
                                    Max 10MB (PDF, DOC, DOCX, JPG, PNG). <span class="text-danger fw-semibold">Cannot upload MP3 or MP4.</span>
                                </div>
                            </div>

                            <div class="pre-upload-preview d-none" id="edPrePreviewBox">
                                <div class="preview-meta-bar">
                                    <div class="d-flex align-items-center gap-2 flex-wrap">
                                        <span class="preview-file-badge" id="edPreExtBadge">FILE</span>
                                        <strong id="edPreFileName" style="color:#0f172a; font-size:0.84rem; font-family:monospace;"></strong>
                                        <span class="text-muted small" id="edPreFileSize"></span>
                                    </div>
                                    <button type="button" class="btn-ui-delete" onclick="clearEditSelection()">
                                        <i class="bi bi-x-circle"></i> Remove
                                    </button>
                                </div>
                                <div class="preview-stage" id="edPreStage"></div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="ed_save_btn" onclick="validateAndConfirmEditDoc()">
                        <i class="bi bi-check2-circle"></i> Save Changes
                    </button>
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
const BLOCKED_MEDIA_EXTS = ['.mp3', '.mp4', '.wav', '.ogg', '.avi', '.mov', '.mkv', '.webm', '.m4a', '.aac', '.flac', '.wmv', '.flv'];
const ALLOWED_DOC_EXTS = ['.pdf', '.doc', '.docx', '.jpg', '.jpeg', '.png'];
const MAX_UPLOAD_BYTES = 10 * 1024 * 1024;

const CONFIRM_ICONS = {
    save: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/></svg>',
    upload: '<svg width="32" height="32" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M19.35 10.04A7.49 7.49 0 0 0 12 4C9.11 4 6.6 5.64 5.35 8.04A5.994 5.994 0 0 0 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.65-4.96zM14 13v4h-4v-4H7l5-5 5 5h-3z"/></svg>',
    trash: '<svg width="28" height="28" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>'
};

let confirmCallback = null;
let uploadObjUrl = null;
let editObjUrl = null;

function fakeEncryptFileName(originalName) {
    const clean = String(originalName || 'file').split(/[\\/]/).pop();
    const dotIdx = clean.lastIndexOf('.');
    const ext = dotIdx > -1 ? clean.slice(dotIdx).toLowerCase() : '';
    let h1 = 0x811c9dc5;
    let h2 = 0x9e3779b9;
    for (let i = 0; i < clean.length; i++) {
        const ch = clean.charCodeAt(i);
        h1 ^= ch;
        h1 = Math.imul(h1, 0x01000193) >>> 0;
        h2 = Math.imul(h2 ^ ch, 0x85ebca6b) >>> 0;
    }
    const hex = h1.toString(16).toUpperCase().padStart(8, '0').slice(0, 4) +
        h2.toString(16).toUpperCase().padStart(8, '0').slice(0, 4);
    return 'ENC-' + hex + ext;
}

function showUiConfirm({ title, message, confirmText, iconType, danger, onConfirm }) {
    const iconWrap = document.getElementById('uiConfirmIconWrap');
    document.getElementById('uiConfirmTitle').textContent = title || 'Confirm Action';
    document.getElementById('uiConfirmDesc').textContent = message || 'Are you sure you want to continue?';
    const yesBtn = document.getElementById('uiConfirmYesBtn');
    yesBtn.textContent = confirmText || 'Yes, Confirm';
    iconWrap.innerHTML = CONFIRM_ICONS[iconType] || CONFIRM_ICONS.save;

    iconWrap.classList.toggle('is-danger', !!danger);
    yesBtn.classList.toggle('is-danger', !!danger);

    confirmCallback = typeof onConfirm === 'function' ? onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

function isBlockedMediaFile(file) {
    if (!file) return false;
    const name = (file.name || '').toLowerCase();
    const type = (file.type || '').toLowerCase();
    if (type.startsWith('audio/') || type.startsWith('video/')) return true;
    return BLOCKED_MEDIA_EXTS.some(ext => name.endsWith(ext));
}

function isAllowedDocFile(file) {
    if (!file) return false;
    const name = (file.name || '').toLowerCase();
    return ALLOWED_DOC_EXTS.some(ext => name.endsWith(ext));
}

function formatBytes(bytes) {
    if (bytes < 1024) return bytes + ' B';
    if (bytes < 1024 * 1024) return (bytes / 1024).toFixed(1) + ' KB';
    return (bytes / (1024 * 1024)).toFixed(2) + ' MB';
}

function clearUploadSelection() {
    const fu = document.getElementById('<%= fuDocument.ClientID %>');
    if (fu) fu.value = '';
    if (uploadObjUrl) { URL.revokeObjectURL(uploadObjUrl); uploadObjUrl = null; }
    document.getElementById('uploadPreStage').innerHTML = '';
    document.getElementById('uploadPrePreviewBox').classList.add('d-none');
}

function clearEditSelection() {
    const fu = document.getElementById('ed_file');
    if (fu) fu.value = '';
    if (editObjUrl) { URL.revokeObjectURL(editObjUrl); editObjUrl = null; }
    document.getElementById('edPreStage').innerHTML = '';
    document.getElementById('edPrePreviewBox').classList.add('d-none');
}

function validateAndPreviewSelectedFile(file, mode) {
    const clearFn = mode === 'upload' ? clearUploadSelection : clearEditSelection;
    if (!file) { clearFn(); return true; }

    if (isBlockedMediaFile(file)) {
        clearFn();
        Swal.fire('MP3 & MP4 Not Allowed', 'Audio and video files (.mp3, .mp4) cannot be uploaded.', 'error');
        return false;
    }
    if (!isAllowedDocFile(file)) {
        clearFn();
        Swal.fire('Unsupported File Type', 'Only PDF, DOC, DOCX, JPG, JPEG, and PNG files are allowed.', 'warning');
        return false;
    }
    if (file.size > MAX_UPLOAD_BYTES) {
        clearFn();
        Swal.fire('File Too Large', 'Maximum allowed file size is 10 MB.', 'warning');
        return false;
    }

    const box = document.getElementById(mode === 'upload' ? 'uploadPrePreviewBox' : 'edPrePreviewBox');
    const stage = document.getElementById(mode === 'upload' ? 'uploadPreStage' : 'edPreStage');
    const extBadge = document.getElementById(mode === 'upload' ? 'uploadPreExtBadge' : 'edPreExtBadge');
    const nameEl = document.getElementById(mode === 'upload' ? 'uploadPreFileName' : 'edPreFileName');
    const sizeEl = document.getElementById(mode === 'upload' ? 'uploadPreFileSize' : 'edPreFileSize');

    const maskedName = fakeEncryptFileName(file.name);
    const ext = (file.name.split('.').pop() || '').toLowerCase();
    extBadge.textContent = ext.toUpperCase();
    nameEl.textContent = maskedName;
    sizeEl.textContent = '(' + formatBytes(file.size) + ')';
    stage.innerHTML = '';

    if (mode === 'upload' && uploadObjUrl) { URL.revokeObjectURL(uploadObjUrl); uploadObjUrl = null; }
    if (mode === 'edit' && editObjUrl) { URL.revokeObjectURL(editObjUrl); editObjUrl = null; }

    if (['jpg', 'jpeg', 'png'].includes(ext)) {
        const url = URL.createObjectURL(file);
        if (mode === 'upload') uploadObjUrl = url; else editObjUrl = url;
        const img = document.createElement('img');
        img.src = url;
        img.alt = maskedName;
        img.onclick = () => Swal.fire({ imageUrl: url, imageAlt: maskedName, showConfirmButton: false, showCloseButton: true, width: 'auto' });
        stage.appendChild(img);
    } else if (ext === 'pdf') {
        const url = URL.createObjectURL(file);
        if (mode === 'upload') uploadObjUrl = url; else editObjUrl = url;
        const iframe = document.createElement('iframe');
        iframe.src = url;
        iframe.title = 'PDF Preview';
        stage.appendChild(iframe);
    } else {
        stage.innerHTML =
            '<div class="py-2"><i class="bi bi-file-earmark-word-fill text-primary" style="font-size:2.4rem;"></i>' +
            '<div class="fw-bold mt-1" style="color:#0f172a;">' + escapeHtml(maskedName) + '</div>' +
            '<div class="text-muted small">Word document ready (' + formatBytes(file.size) + ')</div></div>';
    }

    box.classList.remove('d-none');
    return true;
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

    const fuUpload = document.getElementById('<%= fuDocument.ClientID %>');
    const fuEdit = document.getElementById('ed_file');

    if (fuUpload) {
        fuUpload.addEventListener('change', function () {
            validateAndPreviewSelectedFile(this.files && this.files[0], 'upload');
        });
    }
    if (fuEdit) {
        fuEdit.addEventListener('change', function () {
            validateAndPreviewSelectedFile(this.files && this.files[0], 'edit');
        });
    }

    ['uploadDropZone', 'editDropZone'].forEach(id => {
        const dz = document.getElementById(id);
        if (!dz) return;
        ['dragenter', 'dragover'].forEach(evt => dz.addEventListener(evt, e => { e.preventDefault(); dz.classList.add('drag-over'); }));
        ['dragleave', 'drop'].forEach(evt => dz.addEventListener(evt, () => dz.classList.remove('drag-over')));
    });

    ['docSearchInput', 'docTypeFilter', 'docFormatFilter', 'docSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyDocFilters);
            el.addEventListener('change', applyDocFilters);
        }
    });

    applyDocFilters();
});

function validateAndConfirmUpload() {
    const title = document.getElementById('<%= txtDocTitle.ClientID %>').value.trim();
    const docType = document.getElementById('<%= ddlDocType.ClientID %>').value;
    const fu = document.getElementById('<%= fuDocument.ClientID %>');
    const file = fu && fu.files && fu.files[0];

    if (!title || !docType || !file) {
        Swal.fire('Missing Information', 'Document Title, Document Type, and File are required.', 'warning');
        return;
    }
    if (!validateAndPreviewSelectedFile(file, 'upload')) return;

    showUiConfirm({
        title: 'Confirm Upload Document',
        message: 'Are you sure you want to upload "' + title + '"?',
        confirmText: 'Yes, Upload',
        iconType: 'upload',
        danger: false,
        onConfirm: function () {
            document.getElementById('<%= btnUpload.ClientID %>').click();
        }
    });
}

function openEditDocModal(btn) {
    const row = btn.closest('tr.my-doc-row');
    if (!row) return;
    const docId = row.dataset.docId;

    document.getElementById('ed_document_id').value = docId;
    document.getElementById('ed_document_title').value = row.dataset.title || '';
    document.getElementById('ed_document_type').value = row.dataset.type || '';
    document.getElementById('ed_expiry_date').value = row.dataset.expiry || '';
    clearEditSelection();
    document.getElementById('ed_current_file').textContent = 'Current file: ' + (row.dataset.filename || '—');

    bootstrap.Modal.getOrCreateInstance(document.getElementById('editDocModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(docId), { credentials: 'same-origin' })
        .then(r => r.ok ? r.json() : null)
        .then(d => {
            if (!d || d.error) return;
            document.getElementById('ed_document_title').value = d.document_title || '';
            document.getElementById('ed_document_type').value = d.document_type || '';
            document.getElementById('ed_expiry_date').value = d.expiry_date || '';
            document.getElementById('ed_current_file').textContent = 'Current file: ' + (d.masked_file_name || '—');
        })
        .catch(() => { });
}

function validateAndConfirmEditDoc() {
    const docId = document.getElementById('ed_document_id').value;
    const title = document.getElementById('ed_document_title').value.trim();
    const docType = document.getElementById('ed_document_type').value;
    const expiry = document.getElementById('ed_expiry_date').value;
    const fileInput = document.getElementById('ed_file');
    const file = fileInput && fileInput.files && fileInput.files[0];

    if (!docId || !title || !docType) {
        Swal.fire('Missing Information', 'Document Title and Document Type are required.', 'warning');
        return;
    }
    if (file && !validateAndPreviewSelectedFile(file, 'edit')) return;

    showUiConfirm({
        title: 'Confirm Update Document',
        message: "Are you sure you want to update this document's information?",
        confirmText: 'Yes, Update',
        iconType: 'save',
        danger: false,
        onConfirm: function () {
            saveDocumentChanges({ docId, title, docType, expiry, file });
        }
    });
}

function saveDocumentChanges({ docId, title, docType, expiry, file }) {
    const btn = document.getElementById('ed_save_btn');
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Updating…';

    const fd = new FormData();
    fd.append('document_id', docId);
    fd.append('document_title', title);
    fd.append('document_type', docType);
    fd.append('expiry_date', expiry || '');
    if (file) fd.append('file', file);

    fetch(window.location.pathname + '?saveId=1', {
        method: 'POST',
        credentials: 'same-origin',
        body: fd
    })
        .then(r => r.json().then(j => ({ ok: r.ok, j })))
        .then(({ ok, j }) => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle"></i> Save Changes';
            if (!ok || j.error) throw new Error(j.error || 'Update failed');

            const row = document.querySelector('tr.my-doc-row[data-doc-id="' + docId + '"]');
            if (row) {
                row.dataset.title = j.document_title;
                row.dataset.type = j.document_type;
                row.dataset.expiry = j.expiry_date || '';
                row.dataset.filename = j.masked_file_name;
                row.dataset.path = j.preview_url;
                row.dataset.ext = j.file_ext;
                row.dataset.format = j.format_label;

                const extPill = row.querySelector('.doc-ext-pill');
                const titleLink = row.querySelector('.doc-title-link');
                const sub = row.querySelector('.doc-sub');
                const typeBadge = row.querySelector('.doc-type-badge');
                const expiryCell = row.querySelector('.doc-expiry-cell');
                const thumb = row.querySelector('.doc-thumb');
                const dlLink = row.querySelector('.doc-download-link');

                if (extPill) extPill.textContent = (j.file_ext || '').toUpperCase();
                if (titleLink) titleLink.textContent = j.document_title;
                if (sub) sub.textContent = j.masked_file_name;
                if (typeBadge) typeBadge.textContent = j.document_type;
                if (expiryCell) expiryCell.textContent = j.expiry_display || 'No Expiry';
                if (thumb && j.preview_html) thumb.innerHTML = j.preview_html;
                if (dlLink && j.download_url) dlLink.href = j.download_url;
            }

            bootstrap.Modal.getOrCreateInstance(document.getElementById('editDocModal')).hide();
            applyDocFilters();
            Swal.fire({ icon: 'success', title: 'Updated!', text: 'Document updated successfully.', timer: 1400, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle"></i> Save Changes';
            Swal.fire('Error', err.message, 'error');
        });
}

function filterTableBody(tbodyId, countTextId, badgeId, noMatchId, noun) {
    const tbody = document.getElementById(tbodyId);
    const countText = document.getElementById(countTextId);
    const badge = document.getElementById(badgeId);
    const noMatchRow = document.getElementById(noMatchId);

    if (!tbody) {
        if (countText) countText.textContent = 'Showing 0 ' + noun + 's';
        if (badge) badge.textContent = '0 ' + noun + 's';
        return;
    }

    const q = (document.getElementById('docSearchInput')?.value || '').trim().toLowerCase();
    const typeVal = document.getElementById('docTypeFilter')?.value || '';
    const formatVal = document.getElementById('docFormatFilter')?.value || '';
    const sortVal = document.getElementById('docSortBy')?.value || 'newest';

    const rows = Array.from(tbody.querySelectorAll('tr.doc-row'));
    rows.sort((a, b) => {
        const ta = (a.dataset.title || '').toLowerCase();
        const tb = (b.dataset.title || '').toLowerCase();
        if (sortVal === 'az') return ta.localeCompare(tb);
        if (sortVal === 'za') return tb.localeCompare(ta);
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));
    if (noMatchRow) tbody.appendChild(noMatchRow);

    let visible = 0;
    rows.forEach(r => {
        const title = (r.dataset.title || '').toLowerCase();
        const fname = (r.dataset.filename || '').toLowerCase();
        const owner = (r.dataset.owner || '').toLowerCase();
        const rType = r.dataset.type || '';
        const rFormat = r.dataset.format || '';

        const matchQ = !q || title.includes(q) || fname.includes(q) || owner.includes(q);
        const matchType = !typeVal || rType === typeVal;
        const matchFormat = !formatVal || rFormat === formatVal;

        const show = matchQ && matchType && matchFormat;
        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (noMatchRow) {
        noMatchRow.classList.toggle('d-none', !(rows.length > 0 && visible === 0));
    }

    const label = visible + ' of ' + rows.length + ' ' + noun + (rows.length === 1 ? '' : 's');
    if (countText) countText.textContent = 'Showing ' + label;
    if (badge) badge.textContent = visible + ' ' + noun + (visible === 1 ? '' : 's');
}

function applyDocFilters() {
    filterTableBody('myDocTableBody', 'docCountText', 'myDocCountBadge', 'myNoMatchRow', 'document');
    filterTableBody('deptDocTableBody', 'deptDocCountText', 'deptDocCountBadge', 'deptNoMatchRow', 'document');
}

function openPreviewFromRow(el) {
    const row = el.closest('tr.doc-row');
    if (!row) return;
    openPreview(row.dataset.path, row.dataset.ext, row.dataset.title + ' (' + row.dataset.filename + ')');
}

function openPreview(fileUrl, fileExt, displayTitle) {
    const container = document.getElementById('previewContainer');
    const title = document.getElementById('previewTitle');
    const openBtn = document.getElementById('openInNewTab');

    title.innerText = displayTitle || 'File Preview';
    openBtn.href = fileUrl;

    if (['jpg', 'jpeg', 'png', 'gif', 'webp'].includes(fileExt)) {
        container.innerHTML = '';
        const img = document.createElement('img');
        img.src = fileUrl;
        img.alt = 'Preview';
        container.appendChild(img);
    } else if (fileExt === 'pdf') {
        container.innerHTML = '';
        const iframe = document.createElement('iframe');
        iframe.src = fileUrl;
        container.appendChild(iframe);
    } else {
        container.innerHTML = `
            <div class="text-center p-5">
                <i class="bi bi-file-earmark-text text-muted" style="font-size: 5rem;"></i>
                <h4 class="mt-3">Preview not available</h4>
                <p class="text-muted">Click "Open Tab" to download or open this document.</p>
            </div>`;
    }

    bootstrap.Modal.getOrCreateInstance(document.getElementById('previewModal')).show();
}

function confirmDeleteDoc(btn) {
    const row = btn.closest('tr.my-doc-row');
    if (!row) return;
    const docId = row.dataset.docId;
    const title = row.dataset.title || 'this document';

    showUiConfirm({
        title: 'Confirm Delete Document',
        message: 'Are you sure you want to delete "' + title + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'trash',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(docId), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(r => r.json().then(j => ({ ok: r.ok, j })))
                .then(({ ok, j }) => {
                    if (!ok || j.error) throw new Error(j.error || 'Delete failed');
                    row.remove();
                    applyDocFilters();
                    Swal.fire({ icon: 'success', title: 'Deleted!', timer: 1200, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>