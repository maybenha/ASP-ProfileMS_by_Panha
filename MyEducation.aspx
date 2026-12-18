<%@ Page Title="My Education" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyEducation.aspx.cs" Inherits="BophaKhmer.MyEducation" %>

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
        
        .education-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #2563eb; /* Blue stroke */
            overflow-y: auto;
        }
        .glass-card::-webkit-scrollbar { width: 6px; }
        .glass-card::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        .section-title {
            font-size: 1rem; font-weight: 800; color: #2563eb;
            margin-bottom: 20px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3);
            display: flex; align-items: center; gap: 8px;
        }

        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b;
        }
        .empty-icon {
            width: 100px; height: 100px; border-radius: 50%;
            background: rgba(37, 99, 235, 0.1); color: #2563eb;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; margin-bottom: 20px;
            border: 2px dashed rgba(37, 99, 235, 0.3);
        }
        .empty-state h4 { color: var(--blue-800); font-weight: 800; margin-bottom: 8px; }
        .empty-state p { font-size: 0.9rem; max-width: 400px; margin-bottom: 20px; }
        
        .edu-timeline { display: flex; flex-direction: column; gap: 16px; }
        .edu-item {
            background: rgba(255,255,255,0.7); border: 1px solid rgba(147, 197, 253, 0.4);
            border-radius: 14px; padding: 20px; display: flex; gap: 20px; align-items: flex-start;
            transition: 0.2s;
        }
        .edu-item:hover { background: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.05); border-color: #2563eb; }
        .edu-icon {
            width: 50px; height: 50px; border-radius: 12px; background: rgba(37, 99, 235, 0.15);
            color: #2563eb; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; flex-shrink: 0;
        }
        .edu-details { flex: 1; }
        .edu-details h5 { color: var(--blue-800); font-weight: 800; margin-bottom: 4px; font-size: 1.1rem; }
        .edu-details h6 { color: #0d9488; font-weight: 700; margin-bottom: 8px; font-size: 0.9rem; }
        .edu-details p { color: #64748b; font-size: 0.85rem; margin-bottom: 0; }
        .edu-date {
            font-size: 0.8rem; font-weight: 700; color: var(--blue-600);
            background: var(--blue-100); padding: 4px 12px; border-radius: 999px;
        }

        /* Form Styles */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .edu-item { flex-direction: column; gap: 12px; }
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
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#addEduModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Education
                </button>
            </div>

            <!-- Education Card -->
            <div class="glass-card">
                <h5 class="section-title"><i class="bi bi-mortarboard-fill"></i> Education History</h5>
                
                <asp:Repeater ID="rptEducation" runat="server">
                    <HeaderTemplate>
                        <div class="edu-timeline">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="edu-item">
                            <div class="edu-icon"><i class="bi bi-book"></i></div>
                            <div class="edu-details">
                                <h5><%# Eval("education_level") %></h5>
                                <h6><%# Eval("school_name") %></h6>
                                <p>Major: <%# Eval("major") %></p>
                            </div>
                            <div class="edu-date">
                                <%# Eval("start_date") != DBNull.Value ? Convert.ToDateTime(Eval("start_date")).ToString("yyyy") : "" %> 
                                - 
                                <%# Eval("end_date") != DBNull.Value ? Convert.ToDateTime(Eval("end_date")).ToString("yyyy") : "Present" %>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Empty State -->
                <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-journal-x"></i></div>
                    <h4>No Education History Found</h4>
                    <p class="khmer-text">មិនមានកំណត់ត្រាការសិក្សាសម្រាប់បុគ្គលិកនេះទេ។ សូមទាក់ទងផ្នែកធនធានមនុស្ស ដើម្បីបញ្ចូលព័ត៌មាន។</p>
                </asp:Panel>

            </div>

        </div>
    </div>

    <!-- ADD EDUCATION MODAL -->
    <div class="modal fade" id="addEduModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-mortarboard-fill me-2"></i>Add Education</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">School / Institution <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtSchool" runat="server" CssClass="form-control" placeholder="e.g. Royal University of Phnom Penh"></asp:TextBox>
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
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Major</label>
                        <asp:TextBox ID="txtMajor" runat="server" CssClass="form-control" placeholder="e.g. Computer Science"></asp:TextBox>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Start Date</label>
                            <asp:TextBox ID="txtEduStart" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">End Date</label>
                            <asp:TextBox ID="txtEduEnd" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveEdu" runat="server" Text="Save Education" CssClass="btn btn-primary" OnClick="btnSaveEdu_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>