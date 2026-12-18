<%@ Page Title="My Documents" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyDocuments.aspx.cs" Inherits="BophaKhmer.MyDocuments" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb;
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
        
        .docs-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #4f46e5; /* Indigo stroke */
            overflow-y: auto;
        }
        .glass-card::-webkit-scrollbar { width: 6px; }
        .glass-card::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        /* Document List Container */
        .doc-list { display: flex; flex-direction: column; gap: 12px; }

        /* Document Card (Like the image) */
        .doc-card {
            background: #ffffff; border: 1px solid #e2e8f0;
            border-radius: 12px; display: flex; overflow: hidden;
            transition: 0.2s; box-shadow: 0 2px 4px rgba(0,0,0,0.02);
            min-height: 85px;
        }
        .doc-card:hover { box-shadow: 0 4px 12px rgba(37, 99, 235, 0.1); border-color: var(--blue-200); transform: translateY(-2px); }
        
        /* Left Side (Text) */
        .doc-info {
            flex: 1; padding: 16px 20px; display: flex; flex-direction: column; justify-content: center;
            border-right: 1px solid #e2e8f0; cursor: pointer;
        }
        .doc-title {
            font-weight: 800; color: var(--blue-800); font-size: 1rem; margin-bottom: 4px;
            text-decoration: underline; text-decoration-color: #cbd5e1; text-underline-offset: 3px;
            word-break: break-all;
        }
        .doc-card:hover .doc-title { text-decoration-color: var(--blue-500); color: var(--blue-600); }
        .doc-meta { font-size: 0.8rem; color: #64748b; font-weight: 500; display: flex; gap: 8px; flex-wrap: wrap; }
        .doc-meta span { background: #f1f5f9; padding: 2px 8px; border-radius: 4px; font-size: 0.7rem; font-weight: 700; color: var(--blue-700); }

        /* Right Side (Preview Icon/Image) */
        .doc-preview {
            width: 120px; display: flex; align-items: center; justify-content: center;
            background: #f8fafc; flex-shrink: 0; padding: 8px;
        }
        .doc-preview img {
            width: 100%; height: 100%; object-fit: cover; border-radius: 6px;
        }
        .file-icon-svg { width: 50px; height: 50px; }

        /* Empty State Design */
        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b;
        }
        .empty-icon {
            width: 100px; height: 100px; border-radius: 50%;
            background: rgba(79, 70, 229, 0.1); color: #4f46e5;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; margin-bottom: 20px;
            border: 2px dashed rgba(79, 70, 229, 0.3);
        }
        .empty-state h4 { color: var(--blue-800); font-weight: 800; margin-bottom: 8px; }
        .empty-state p { font-size: 0.9rem; max-width: 400px; margin-bottom: 20px; }

        /* Form Styles for Modal */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }

        /* Preview Modal Styling */
        .preview-modal .modal-content { border-radius: 20px; border: 2px solid var(--blue-200); overflow: hidden; }
        .preview-modal .modal-header { background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; }
        .preview-body { padding: 0; text-align: center; background: #f8fafc; min-height: 300px; display: flex; align-items: center; justify-content: center; }
        .preview-body img { max-width: 100%; max-height: 70vh; object-fit: contain; }
        .preview-body iframe { width: 100%; height: 70vh; border: none; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .doc-card { flex-direction: column-reverse; }
            .doc-info { border-right: none; border-top: 1px solid #e2e8f0; }
            .doc-preview { width: 100%; height: 120px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="docs-layout">
            
            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Documents</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ឯកសារផ្ទាល់ខ្លួនរបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#uploadDocModal">
                    <i class="bi bi-cloud-upload-fill me-1"></i> Upload Document
                </button>
            </div>

            <!-- Documents Card -->
            <div class="glass-card">
                
                <asp:Repeater ID="rptDocs" runat="server">
                    <HeaderTemplate>
                        <div class="doc-list">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="doc-card" onclick="openPreview('<%# ResolveUrl(Eval("file_path").ToString()) %>', '<%# Eval("file_extension").ToString().ToLower().Replace(".", "") %>', '<%# Eval("original_file_name") %>');">
                            
                            <!-- Left Side: Info -->
                            <div class="doc-info">
                                <div class="doc-title"><%# Eval("document_title") %></div>
                                <div class="doc-meta">
                                    <span><%# Eval("document_type") %></span>
                                    <span><%# GetFileTypeLabel(Eval("file_extension")) %></span>
                                    <span style="background:transparent; padding:0; color:#64748b;">Expiry: <%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("dd MMM yyyy") : "No Expiry" %></span>
                                </div>
                            </div>

                            <!-- Right Side: Preview -->
                            <div class="doc-preview">
                                <asp:Literal ID="litPreview" runat="server" Text='<%# GetFilePreviewHtml(Eval("file_path"), Eval("file_extension")) %>'></asp:Literal>
                            </div>

                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Empty State -->
                <asp:Panel ID="lblEmpty" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-folder-x"></i></div>
                    <h4>No Documents Found</h4>
                    <p class="khmer-text">មិនមានឯកសារត្រូវបានផ្ទុកឡើងសម្រាប់បុគ្គលិកនេះទេ។ សូមចុច Upload Document ដើម្បីផ្ទុកឡើង។</p>
                </asp:Panel>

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
                    <div class="preview-body" id="previewContainer">
                        <!-- Content injected via JS -->
                    </div>
                </div>
                <div class="modal-footer">
                    <a id="openInNewTab" href="#" target="_blank" class="btn btn-light"><i class="bi bi-box-arrow-up-right me-1"></i> Open in New Tab</a>
                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Close</button>
                </div>
            </div>
        </div>
    </div>

    <!-- UPLOAD DOCUMENT MODAL -->
    <div class="modal fade" id="uploadDocModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-cloud-upload-fill me-2"></i>Upload Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Document Title <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtDocTitle" runat="server" CssClass="form-control" placeholder="e.g. National ID Card"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Document Type <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlDocType" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Select Type</asp:ListItem>
                            <asp:ListItem>CV / Resume</asp:ListItem>
                            <asp:ListItem>National ID</asp:ListItem>
                            <asp:ListItem>Passport</asp:ListItem>
                            <asp:ListItem>Degree Certificate</asp:ListItem>
                            <asp:ListItem>Employment Contract</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Select File <span class="text-danger">*</span></label>
                        <asp:FileUpload ID="fuDocument" runat="server" CssClass="form-control" />
                        <div class="text-muted small mt-1">Allowed: PDF, JPG, PNG, DOCX</div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnUpload" runat="server" Text="Upload File" CssClass="btn btn-primary" OnClick="btnUpload_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- PREVIEW SCRIPT -->
    <script>
// @ts-nocheck
function openPreview(filePath, fileExt, fileName) {
    var container = document.getElementById('previewContainer');
    var title = document.getElementById('previewTitle');
    var openBtn = document.getElementById('openInNewTab');

    title.innerText = fileName;
    openBtn.href = filePath;

    // If Image
    if (['jpg', 'jpeg', 'png', 'gif'].includes(fileExt)) {
        container.innerHTML = `<img src="${filePath}" alt="Preview" />`;
    }
    // If PDF
    else if (fileExt === 'pdf') {
        container.innerHTML = `<iframe src="${filePath}"></iframe>`;
    }
    // Other files (Word, Zip, etc)
    else {
        container.innerHTML = `
                    <div class="text-center p-5">
                        <i class="bi bi-file-earmark-text text-muted" style="font-size: 5rem;"></i>
                        <h4 class="mt-3">Preview not available</h4>
                        <p class="text-muted">Click "Open in New Tab" to view or download this file.</p>
                    </div>`;
    }

    // Show Modal via Bootstrap
    var modal = new bootstrap.Modal(document.getElementById('previewModal'));
    modal.show();
}
</script>
</asp:Content>