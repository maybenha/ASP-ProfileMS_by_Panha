<%@ Page Title="Upload Document" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="UploadDocument.aspx.cs" Inherits="BophaKhmer.UploadDocument" %>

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
        
        .upload-layout { display: flex; flex-direction: column; height: 100%; align-items: center; justify-content: center; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; width: 100%; max-width: 750px; margin-bottom: 18px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Form Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 30px; width: 100%; max-width: 750px; 
            border-color: #4f46e5; /* Indigo stroke */
        }

        /* Form Elements */
        .form-label {
            font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px;
            color: var(--blue-700); margin-bottom: 6px;
        }
        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 12px;
            font-size: 0.9rem;
            padding: 10px 14px;
            background: rgba(255, 255, 255, 0.8);
            color: var(--blue-800);
            transition: 0.2s;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            background: #fff;
        }

        /* File Upload Style */
        .file-upload-wrapper {
            position: relative;
            border: 2px dashed rgba(147, 197, 253, 0.8);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            background: rgba(255, 255, 255, 0.5);
            transition: 0.2s;
            cursor: pointer;
        }
        .file-upload-wrapper:hover {
            background: rgba(255, 255, 255, 0.8);
            border-color: var(--blue-500);
        }
        .file-upload-wrapper input[type="file"] {
            position: absolute; top: 0; left: 0; width: 100%; height: 100%; opacity: 0; cursor: pointer;
        }
        .file-upload-icon { font-size: 2rem; color: var(--blue-500); margin-bottom: 10px; }
        .file-upload-text { font-weight: 600; color: var(--blue-700); font-size: 0.9rem; }

        /* Buttons */
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 700; font-size: 0.95rem; padding: 12px 24px;
            border-radius: 12px;
            box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4); transition: 0.3s;
        }
        .btn-primary:hover {
            background: linear-gradient(135deg, #1e3a8a, #0b1a4a);
            color: #fff; transform: translateY(-2px);
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.5);
        }
        .btn-light {
            background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.95rem;
            padding: 12px 24px; border-radius: 12px; color: #475569;
        }
        .btn-light:hover { background: #f8fafc; }

        /* Responsive */
        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .glass-card { padding: 20px; }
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
                <a href="DocumentList.aspx" class="btn btn-light rounded-pill px-3 py-2" style="font-size:0.85rem;">
                    <i class="bi bi-arrow-left me-1"></i> Back
                </a>
            </div>

            <div class="glass-card">
                <div class="row g-3">
                    
                    <!-- Employee Selection -->
                    <div class="col-md-12">
                        <label class="form-label">Select Employee <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlEmployee" runat="server" CssClass="form-select"></asp:DropDownList>
                    </div>

                    <!-- Document Title -->
                    <div class="col-md-12">
                        <label class="form-label">Document Title <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="e.g. National ID Card"></asp:TextBox>
                    </div>

                    <!-- Document Type -->
                    <div class="col-md-6">
                        <label class="form-label">Document Type</label>
                        <asp:DropDownList ID="ddlType" runat="server" CssClass="form-select">
                            <asp:ListItem>CV / Resume</asp:ListItem>
                            <asp:ListItem>National ID</asp:ListItem>
                            <asp:ListItem>Passport</asp:ListItem>
                            <asp:ListItem>Degree Certificate</asp:ListItem>
                            <asp:ListItem>Employment Contract</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Confidentiality -->
                    <div class="col-md-6">
                        <label class="form-label">Confidentiality Level</label>
                        <asp:DropDownList ID="ddlConfidentiality" runat="server" CssClass="form-select">
                            <asp:ListItem>Public</asp:ListItem>
                            <asp:ListItem>Internal</asp:ListItem>
                            <asp:ListItem>Confidential</asp:ListItem>
                            <asp:ListItem>Highly Confidential</asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <!-- Expiry Date -->
                    <div class="col-md-12">
                        <label class="form-label">Expiry Date <span class="text-muted fw-normal text-lowercase" style="font-size:0.65rem;">(Optional)</span></label>
                        <asp:TextBox ID="txtExpiry" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>

                    <!-- File Upload -->
                    <div class="col-md-12">
                        <label class="form-label">Select File <span class="text-danger">*</span></label>
                        <div class="file-upload-wrapper">
                            <asp:FileUpload ID="fuDocument" runat="server" CssClass="form-control" style="position:absolute; opacity:0; width:100%; height:100%; left:0; top:0; cursor:pointer;" />
                            <div class="file-upload-icon"><i class="bi bi-cloud-arrow-up-fill"></i></div>
                            <div class="file-upload-text">Click to browse or drag & drop file here</div>
                            <div class="text-muted small mt-1">Max 10MB (PDF, JPG, PNG, DOCX)</div>
                        </div>
                    </div>

                </div>

                <!-- Footer Buttons -->
                <div class="d-flex justify-content-between mt-4">
                    <a href="DocumentList.aspx" class="btn btn-light px-4">Cancel</a>
                    <asp:Button ID="btnUpload" runat="server" Text="Upload Document" CssClass="btn btn-primary px-4" OnClick="btnUpload_Click" />
                </div>
            </div>

        </div>
    </div>
</asp:Content>