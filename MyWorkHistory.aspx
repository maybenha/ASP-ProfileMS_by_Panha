<%@ Page Title="My Work History" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyWorkHistory.aspx.cs" Inherits="BophaKhmer.MyWorkHistory" %>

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
        
        .history-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #d97706; /* Amber stroke */
            overflow-y: auto;
        }
        .glass-card::-webkit-scrollbar { width: 6px; }
        .glass-card::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        .section-title {
            font-size: 1rem; font-weight: 800; color: #d97706;
            margin-bottom: 20px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3);
            display: flex; align-items: center; gap: 8px;
        }

        /* Empty State Design */
        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b;
        }
        .empty-icon {
            width: 100px; height: 100px; border-radius: 50%;
            background: rgba(217, 119, 6, 0.1); color: #d97706;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; margin-bottom: 20px;
            border: 2px dashed rgba(217, 119, 6, 0.3);
        }
        .empty-state h4 { color: var(--blue-800); font-weight: 800; margin-bottom: 8px; }
        .empty-state p { font-size: 0.9rem; max-width: 400px; margin-bottom: 20px; }
        
        /* Actual List Design */
        .history-list { display: flex; flex-direction: column; gap: 16px; }
        .history-item {
            background: rgba(255,255,255,0.7); border: 1px solid rgba(147, 197, 253, 0.4);
            border-radius: 14px; padding: 20px; display: flex; gap: 20px; align-items: flex-start;
            transition: 0.2s;
        }
        .history-item:hover { background: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.05); border-color: #d97706; }
        .history-icon {
            width: 50px; height: 50px; border-radius: 12px; background: rgba(217, 119, 6, 0.15);
            color: #d97706; display: flex; align-items: center; justify-content: center; font-size: 1.5rem; flex-shrink: 0;
        }
        .history-details { flex: 1; }
        .history-details h5 { color: var(--blue-800); font-weight: 800; margin-bottom: 4px; font-size: 1.1rem; }
        .history-details h6 { color: #0d9488; font-weight: 700; margin-bottom: 8px; font-size: 0.9rem; }
        .history-details p { color: #64748b; font-size: 0.85rem; margin-bottom: 0; }
        .history-date {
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
            .history-item { flex-direction: column; gap: 12px; }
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
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#addWorkModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Work
                </button>
            </div>

            <!-- Work History Card -->
            <div class="glass-card">
                <h5 class="section-title"><i class="bi bi-hourglass-split"></i> Previous Employment</h5>
                
                <asp:Repeater ID="rptWorkHistory" runat="server">
                    <HeaderTemplate>
                        <div class="history-list">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="history-item">
                            <div class="history-icon"><i class="bi bi-building"></i></div>
                            <div class="history-details">
                                <h5><%# Eval("position") %></h5>
                                <h6><%# Eval("organization_name") %></h6>
                                <p><%# Eval("reason_for_leaving") %></p>
                            </div>
                            <div class="history-date">
                                <%# Eval("start_date") != DBNull.Value ? Convert.ToDateTime(Eval("start_date")).ToString("MMM yyyy") : "" %> 
                                - 
                                <%# Eval("end_date") != DBNull.Value ? Convert.ToDateTime(Eval("end_date")).ToString("MMM yyyy") : "Present" %>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Empty State -->
                <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-folder-x"></i></div>
                    <h4>No Work History Found</h4>
                    <p class="khmer-text">មិនមានកំណត់ត្រាប្រវត្តិការងារពីមុនសម្រាប់បុគ្គលិកនេះទេ។ សូមទាក់ទងផ្នែកធនធានមនុស្ស ដើម្បីបញ្ចូលព័ត៌មាន។</p>
                </asp:Panel>

            </div>

        </div>
    </div>

    <!-- ADD WORK MODAL -->
    <div class="modal fade" id="addWorkModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-briefcase-fill me-2"></i>Add Work History</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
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
                    <div class="mb-3">
                        <label class="form-label">Reason for Leaving</label>
                        <asp:TextBox ID="txtReason" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="e.g. Better opportunity"></asp:TextBox>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveWork" runat="server" Text="Save Record" CssClass="btn btn-primary" OnClick="btnSaveWork_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>