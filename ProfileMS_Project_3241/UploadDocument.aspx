<%@ Page Title="Upload Document" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="UploadDocument.aspx.cs" Inherits="BophaKhmer.UploadDocument" %>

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
            padding: 18px 22px; overflow: hidden;
        }

        .upload-layout {
            display: flex; flex-direction: column;
            height: 100%; min-height: 0;
            gap: 12px;
        }
        .page-header {
            display: flex; justify-content: space-between; align-items: center;
            flex-shrink: 0; width: 100%;
        }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .directory-form-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 20px;
            box-shadow: 0 8px 28px rgba(37, 99, 235, 0.08);
            padding: 18px 24px;
            width: 100%;
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
        }
        .card-top-row {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 14px; padding-bottom: 10px; border-bottom: 1.5px solid #e2e8f0;
            flex-wrap: wrap; gap: 10px; flex-shrink: 0;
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

        /* 2-Column Split Panels */
        .upload-panels {
            flex: 1;
            min-height: 0;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }
        .left-panel {
            display: flex;
            flex-direction: column;
            justify-content: flex-start;
            min-height: 0;
            overflow-y: auto;
            padding-right: 4px;
        }
        .right-panel {
            display: flex;
            flex-direction: column;
            min-height: 0;
            border-left: 1.5px dashed #cbd5e1;
            padding-left: 22px;
        }

        .form-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.4px; margin-bottom: 6px;
        }

        /* Keep background-color separate so dropdown arrow SVG always shows */
        .form-control, .form-select {
            border: 1.5px solid #cbd5e1;
            border-radius: 12px;
            font-size: 0.88rem;
            padding: 9px 13px;
            background-color: #ffffff;
            color: #0f172a;
            transition: 0.2s;
        }
        .form-select {
            appearance: none;
            -webkit-appearance: none;
            -moz-appearance: none;
            padding-right: 2.5rem;
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%231d4ed8' stroke-linecap='round' stroke-linejoin='round' stroke-width='2.2' d='m2 5 6 6 6-6'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 0.85rem center;
            background-size: 14px 12px;
            cursor: pointer;
        }
        .form-control:focus, .form-select:focus {
            border-color: #2563eb;
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14);
            background-color: #ffffff;
        }

        /* Drag & Drop File Upload in Right Panel */
        .file-upload-wrapper {
            position: relative;
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            border: 2px dashed #93c5fd;
            border-radius: 14px;
            padding: 20px;
            text-align: center;
            background: #f8fafc;
            transition: 0.2s;
            cursor: pointer;
        }
        .file-upload-wrapper.has-file {
            flex: 0 0 auto;
            flex-direction: row;
            gap: 10px;
            padding: 10px 14px;
        }
        .file-upload-wrapper.has-file .file-upload-icon { font-size: 1.3rem; margin-bottom: 0; }
        .file-upload-wrapper.has-file .file-upload-sub { display: none; }
        .file-upload-wrapper:hover, .file-upload-wrapper.drag-over {
            background: #eff6ff;
            border-color: #2563eb;
        }
        .file-upload-wrapper input[type="file"] {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%; opacity: 0; cursor: pointer; z-index: 2;
        }
        .file-upload-icon { font-size: 2.3rem; color: #2563eb; margin-bottom: 8px; }
        .file-upload-text { font-weight: 700; color: #0f172a; font-size: 0.9rem; }

        /* Pre-Upload File Preview Card */
        .pre-upload-preview {
            margin-top: 10px;
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            border: 1.5px solid #93c5fd;
            border-radius: 14px;
            background: #ffffff;
            padding: 12px;
            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.08);
        }
        .preview-meta-bar {
            display: flex; justify-content: space-between; align-items: center; gap: 8px; flex-wrap: wrap;
            padding-bottom: 8px; border-bottom: 1px solid #e2e8f0; margin-bottom: 10px; flex-shrink: 0;
        }
        .preview-file-badge {
            display: inline-flex; align-items: center; gap: 6px;
            background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.72rem; padding: 3px 9px; border-radius: 999px;
        }
        .preview-stage {
            flex: 1; min-height: 0; display: flex; align-items: center; justify-content: center;
            background: #f8fafc; border-radius: 10px; border: 1px solid #e2e8f0; padding: 8px; text-align: center; overflow: hidden;
        }
        .preview-stage img { max-width: 100%; max-height: 100%; border-radius: 8px; object-fit: contain; cursor: pointer; box-shadow: 0 4px 12px rgba(15, 23, 42, 0.12); }
        .preview-stage iframe { width: 100%; height: 100%; border: none; border-radius: 8px; background: #fff; }

        .card-footer-row {
            flex-shrink: 0; display: flex; justify-content: space-between; align-items: center;
            margin-top: 14px; padding-top: 12px; border-top: 1.5px solid #e2e8f0;
        }

        /* Buttons */
        .btn-back-ui {
            display: inline-flex; align-items: center; gap: 6px;
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.85rem; padding: 8px 16px; border-radius: 10px; text-decoration: none; transition: 0.15s;
        }
        .btn-back-ui:hover { background: #f8fafc; border-color: #94a3b8; color: #0f172a; }

        .btn-ui-delete {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 4px 10px; border-radius: 9px;
            background: #fef2f2; border: 1px solid #fecaca; color: #ef4444;
            font-weight: 700; font-size: 0.76rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-delete:hover { background: #ef4444; color: #fff; border-color: #ef4444; }

        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.9rem; padding: 9px 22px; border-radius: 12px;
            transition: 0.15s; text-decoration: none; display: inline-flex; align-items: center; justify-content: center;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; color: #0f172a; }

        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.9rem; padding: 9px 24px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; color: #ffffff; transform: translateY(-1px); }

        /* Confirm Popup Modal */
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
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }

        @media (max-width: 992px) {
            html, body { overflow: auto; }
            .main-content { height: auto !important; overflow: visible !important; }
            .content-area { height: auto; overflow: visible !important; }
            .page-frame { height: auto; overflow: visible; }
            .upload-layout, .directory-form-card { height: auto; }
            .upload-panels { grid-template-columns: 1fr; gap: 16px; }
            .right-panel { border-left: none; border-top: 1.5px dashed #cbd5e1; padding-left: 0; padding-top: 16px; }
            .preview-stage iframe { min-height: 260px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="upload-layout">

            <div class="page-header">
                <div>
                    <h4 class="page-title">Upload Employee Document</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">បញ្ចូលឯកសារបុគ្គលិកថ្មី</p>
                </div>
                <a href="DocumentList.aspx" class="btn-back-ui">
                    <i class="bi bi-arrow-left"></i> Back
                </a>
            </div>

            <div class="directory-form-card">
                <div class="card-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-cloud-upload-fill"></i> Document Upload
                    </span>
                    <span class="realtime-pill">
                        <span class="realtime-dot"></span> Live File Preview &amp; Validation
                    </span>
                </div>

                <!-- 2-Panel Body: Left = Info, Right = Select File & Preview -->
                <div class="upload-panels">
                    <!-- LEFT PANEL -->
                    <div class="left-panel">
                        <div class="row g-3">
                            <!-- Employee Selection -->
                            <div class="col-12">
                                <span class="form-label-pill">Select Employee <span class="text-danger">*</span></span>
                                <asp:DropDownList ID="ddlEmployee" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <!-- Document Title -->
                            <div class="col-12">
                                <span class="form-label-pill">Document Title <span class="text-danger">*</span></span>
                                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. National ID Card"></asp:TextBox>
                            </div>

                            <!-- Document Type -->
                            <div class="col-md-6">
                                <span class="form-label-pill">Document Type <span class="text-danger">*</span></span>
                                <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="">-- Select Document Type --</asp:ListItem>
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
                                    <asp:ListItem Value="Personal Document" Enabled="false">── Personal Documents ──</asp:ListItem>
                                    <asp:ListItem>CV / Resume</asp:ListItem>
                                    <asp:ListItem>National ID Card</asp:ListItem>
                                    <asp:ListItem>Health Insurance</asp:ListItem>
                                    <asp:ListItem>Degree Certificate</asp:ListItem>
                                    <asp:ListItem>Employment Contract</asp:ListItem>
                                    <asp:ListItem>Birth Certificate</asp:ListItem>
                                    <asp:ListItem Value="Other">Other</asp:ListItem>
                                </asp:DropDownList>

                                <asp:TextBox ID="txtOtherType" runat="server"
                                    CssClass="form-control mt-2"
                                    placeholder="Enter custom document type..."
                                    style="display:none;" />
                            </div>

                            <!-- Confidentiality -->
                            <div class="col-md-6">
                                <span class="form-label-pill">Confidentiality Level</span>
                                <asp:DropDownList ID="ddlConfidentiality" runat="server" CssClass="form-select">
                                    <asp:ListItem>Public</asp:ListItem>
                                    <asp:ListItem>Internal</asp:ListItem>
                                    <asp:ListItem>Confidential</asp:ListItem>
                                    <asp:ListItem>Highly Confidential</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <!-- Expiry Date -->
                            <div class="col-12">
                                <span class="form-label-pill">Expiry Date <span class="text-muted fw-normal text-lowercase">(Optional)</span></span>
                                <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <!-- RIGHT PANEL: SELECT FILE * & PREVIEW -->
                    <div class="right-panel">
                        <div class="mb-1">
                            <span class="form-label-pill">Select File <span class="text-danger">*</span></span>
                        </div>
                        <div class="file-upload-wrapper" id="dropZone">
                            <asp:FileUpload ID="fuDocument" runat="server" CssClass="form-control" accept=".pdf,.doc,.docx,.jpg,.jpeg,.png" />
                            <div class="file-upload-icon"><i class="bi bi-cloud-arrow-up-fill"></i></div>
                            <div class="file-upload-text" id="dropZoneTitle">Click to browse or drag &amp; drop file here</div>
                            <div class="text-muted small mt-1 file-upload-sub">
                                Max 10MB (PDF, JPG, PNG, DOC, DOCX). <span class="text-danger fw-semibold">Cannot upload MP3 or MP4.</span>
                            </div>
                        </div>

                        <!-- Live Pre-Upload File / Image Preview -->
                        <div class="pre-upload-preview d-none" id="uploadPreviewBox">
                            <div class="preview-meta-bar">
                                <div class="d-flex align-items-center gap-2 flex-wrap">
                                    <span class="preview-file-badge" id="previewExtBadge">FILE</span>
                                    <strong id="previewFileName" style="color:#0f172a; font-size:0.84rem;"></strong>
                                    <span class="text-muted small" id="previewFileSize"></span>
                                </div>
                                <button type="button" class="btn-ui-delete" onclick="clearSelectedUploadFile()">
                                    <i class="bi bi-x-circle"></i> Remove
                                </button>
                            </div>
                            <div class="preview-stage" id="previewStage"></div>
                        </div>
                    </div>
                </div>

                <!-- Footer Buttons -->
                <div class="card-footer-row">
                    <a href="DocumentList.aspx" class="btn-confirm-cancel">Cancel</a>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmUpload()">
                        <i class="bi bi-cloud-arrow-up me-1"></i> Upload Document
                    </button>
                    <asp:Button ID="btnUpload" runat="server" Text="Upload Document" CssClass="d-none" OnClick="btnUpload_Click" />
                </div>
            </div>

        </div>
    </div>

    <!-- CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle">
                    <svg width="32" height="32" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M19.35 10.04A7.49 7.49 0 0 0 12 4C9.11 4 6.6 5.64 5.35 8.04A5.994 5.994 0 0 0 0 14c0 3.31 2.69 6 6 6h13c2.76 0 5-2.24 5-5 0-2.64-2.05-4.78-4.65-4.96zM14 13v4h-4v-4H7l5-5 5 5h-3z"/>
                    </svg>
                </div>
                <h5 class="confirm-title">Confirm Upload Document</h5>
                <p class="confirm-desc" id="uiConfirmDesc">Are you sure you want to upload this document?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Upload</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
const BLOCKED_MEDIA_EXTS = ['.mp3', '.mp4', '.wav', '.ogg', '.avi', '.mov', '.mkv', '.webm', '.m4a', '.aac', '.flac', '.wmv', '.flv'];
const ALLOWED_DOC_EXTS = ['.pdf', '.doc', '.docx', '.jpg', '.jpeg', '.png'];
const MAX_UPLOAD_BYTES = 10 * 1024 * 1024; // 10 MB

let activePreviewObjectUrl = null;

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

function toggleOtherDocType() {
    const ddl = document.getElementById('<%= ddlType.ClientID %>');
    const txtOther = document.getElementById('<%= txtOtherType.ClientID %>');
    if (!ddl || !txtOther) return;
    const isOther = ddl.value === 'Other';
    txtOther.style.display = isOther ? 'block' : 'none';
    if (!isOther) txtOther.value = '';
}

function clearSelectedUploadFile() {
    const fu = document.getElementById('<%= fuDocument.ClientID %>');
    const dropZone = document.getElementById('dropZone');
    const dropZoneTitle = document.getElementById('dropZoneTitle');

    if (fu) fu.value = '';
    if (activePreviewObjectUrl) {
        URL.revokeObjectURL(activePreviewObjectUrl);
        activePreviewObjectUrl = null;
    }
    if (dropZone) dropZone.classList.remove('has-file');
    if (dropZoneTitle) dropZoneTitle.textContent = 'Click to browse or drag & drop file here';
    document.getElementById('previewStage').innerHTML = '';
    document.getElementById('uploadPreviewBox').classList.add('d-none');
}

function handleSelectedFile(file) {
    if (!file) {
        clearSelectedUploadFile();
        return false;
    }

    if (isBlockedMediaFile(file)) {
        clearSelectedUploadFile();
        Swal.fire({ icon: 'error', title: 'MP3 & MP4 Not Allowed', text: 'Audio and video files (.mp3, .mp4) cannot be uploaded.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    if (!isAllowedDocFile(file)) {
        clearSelectedUploadFile();
        Swal.fire({ icon: 'warning', title: 'Unsupported File Type', text: 'Only PDF, JPG, PNG, DOC, and DOCX files are allowed.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    if (file.size > MAX_UPLOAD_BYTES) {
        clearSelectedUploadFile();
        Swal.fire({ icon: 'warning', title: 'File Too Large', text: 'Maximum allowed file size is 10 MB.', heightAuto: false, scrollbarPadding: false });
        return false;
    }

    renderPreUploadPreview(file);
    return true;
}

function renderPreUploadPreview(file) {
    if (activePreviewObjectUrl) {
        URL.revokeObjectURL(activePreviewObjectUrl);
        activePreviewObjectUrl = null;
    }

    const dropZone = document.getElementById('dropZone');
    const dropZoneTitle = document.getElementById('dropZoneTitle');
    const box = document.getElementById('uploadPreviewBox');
    const stage = document.getElementById('previewStage');
    const ext = (file.name.split('.').pop() || '').toLowerCase();

    if (dropZone) dropZone.classList.add('has-file');
    if (dropZoneTitle) dropZoneTitle.textContent = 'Click or drag another file here to replace';

    document.getElementById('previewExtBadge').textContent = ext.toUpperCase();
    document.getElementById('previewFileName').textContent = file.name;
    document.getElementById('previewFileSize').textContent = '(' + formatBytes(file.size) + ')';

    stage.innerHTML = '';

    if (['jpg', 'jpeg', 'png'].includes(ext)) {
        activePreviewObjectUrl = URL.createObjectURL(file);
        const img = document.createElement('img');
        img.src = activePreviewObjectUrl;
        img.alt = file.name;
        img.title = 'Click to enlarge';
        img.onclick = function () {
            Swal.fire({ imageUrl: activePreviewObjectUrl, imageAlt: file.name, showConfirmButton: false, showCloseButton: true, width: 'auto' });
        };
        stage.appendChild(img);
    } else if (ext === 'pdf') {
        activePreviewObjectUrl = URL.createObjectURL(file);
        const iframe = document.createElement('iframe');
        iframe.src = activePreviewObjectUrl;
        iframe.title = 'PDF Preview';
        stage.appendChild(iframe);
    } else {
        const wrap = document.createElement('div');
        wrap.className = 'py-3';
        wrap.innerHTML =
            '<i class="bi bi-file-earmark-word-fill text-primary" style="font-size:3rem;"></i>' +
            '<div class="fw-bold mt-2" style="color:#0f172a;">' + escapeHtml(file.name) + '</div>' +
            '<div class="text-muted small">Word document ready to upload (' + formatBytes(file.size) + ')</div>';
        stage.appendChild(wrap);
    }

    box.classList.remove('d-none');
}

document.addEventListener('DOMContentLoaded', function () {
    const ddlType = document.getElementById('<%= ddlType.ClientID %>');
    if (ddlType) {
        ddlType.addEventListener('change', toggleOtherDocType);
        toggleOtherDocType();
    }

    const fu = document.getElementById('<%= fuDocument.ClientID %>');
    const dropZone = document.getElementById('dropZone');

    if (fu) {
        fu.addEventListener('change', function () {
            const file = this.files && this.files[0];
            handleSelectedFile(file);
        });
    }

    if (dropZone) {
        ['dragenter', 'dragover'].forEach(evt => {
            dropZone.addEventListener(evt, function (e) {
                e.preventDefault();
                dropZone.classList.add('drag-over');
            });
        });
        ['dragleave', 'drop'].forEach(evt => {
            dropZone.addEventListener(evt, function (e) {
                dropZone.classList.remove('drag-over');
            });
        });
    }

    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        document.getElementById('<%= btnUpload.ClientID %>').click();
    });
});

function validateAndConfirmUpload() {
    const emp = document.getElementById('<%= ddlEmployee.ClientID %>').value;
    const title = document.getElementById('<%= txtTitle.ClientID %>').value.trim();
    const docType = document.getElementById('<%= ddlType.ClientID %>').value;
    const otherType = document.getElementById('<%= txtOtherType.ClientID %>').value.trim();
    const fu = document.getElementById('<%= fuDocument.ClientID %>');
    const file = fu && fu.files && fu.files[0];

    if (!emp || !title || !docType || docType === 'Personal Document' || !file) {
        Swal.fire({ icon: 'warning', title: 'Missing Fields', text: 'Employee, Document Title, Document Type, and File are required.', heightAuto: false, scrollbarPadding: false });
        return;
    }

    if (docType === 'Other' && !otherType) {
        Swal.fire({ icon: 'warning', title: 'Document Type Required', text: 'Please enter a custom Document Type.', heightAuto: false, scrollbarPadding: false });
        return;
    }

    if (!handleSelectedFile(file)) return;

    document.getElementById('uiConfirmDesc').textContent =
        'Are you sure you want to upload "' + title + '" (' + file.name + ')?';
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>