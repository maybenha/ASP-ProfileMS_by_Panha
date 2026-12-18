<%@ Page Title="Create Department" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CreateDepartment.aspx.cs" Inherits="BophaKhmer.CreateDepartment" %>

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
        
        .form-layout { display: flex; flex-direction: column; height: 100%; align-items: center; justify-content: center; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; width: 100%; max-width: 750px; margin-bottom: 18px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Form Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 30px; width: 100%; max-width: 750px; 
            border-color: #0d9488; /* Teal stroke to match Department theme */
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
        <div class="form-layout">
            
            <div class="page-header">
                <div>
                    <h4 class="page-title">Create New Department</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">បង្កើតដេប៉ាតឺម៉ង់ថ្មី</p>
                </div>
                <a href="DepartmentList.aspx" class="btn btn-light rounded-pill px-3 py-2" style="font-size:0.85rem;">
                    <i class="bi bi-arrow-left me-1"></i> Back
                </a>
            </div>

            <div class="glass-card">
                <div class="row g-3">
                    
                    <!-- Department Code -->
                    <div class="col-md-4">
                        <label class="form-label">Code <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtCode" runat="server" CssClass="form-control" placeholder="e.g. HR"></asp:TextBox>
                    </div>

                    <!-- Department Name -->
                    <div class="col-md-8">
                        <label class="form-label">Department Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="e.g. Human Resources"></asp:TextBox>
                    </div>

                    <!-- Description -->
                    <div class="col-md-12">
                        <label class="form-label">Description <span class="text-muted fw-normal text-lowercase" style="font-size:0.65rem;">(Optional)</span></label>
                        <asp:TextBox ID="txtDesc" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Brief description about this department..."></asp:TextBox>
                    </div>

                </div>

                <!-- Footer Buttons -->
                <div class="d-flex justify-content-between mt-4">
                    <a href="DepartmentList.aspx" class="btn btn-light px-4">Cancel</a>
                    <asp:Button ID="btnSave" runat="server" Text="Save Department" CssClass="btn btn-primary px-4" OnClick="btnSave_Click" />
                </div>
            </div>

        </div>
    </div>
</asp:Content>