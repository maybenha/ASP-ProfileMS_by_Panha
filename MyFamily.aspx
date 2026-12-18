<%@ Page Title="My Family" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyFamily.aspx.cs" Inherits="BophaKhmer.MyFamily" %>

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
        
        .family-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Glass Card */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #0d9488; /* Teal stroke */
            overflow: hidden;
        }

        .section-title {
            font-size: 1rem; font-weight: 800; color: #0d9488;
            margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3);
            display: flex; align-items: center; gap: 8px; flex-shrink: 0;
        }

        /* Table Layout */
        .table-responsive {
            flex: 1; min-height: 0; overflow-y: auto; border-radius: 12px;
            border: 1px solid rgba(147, 197, 253, 0.3); background: rgba(255,255,255,0.4);
        }
        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        .table-custom { margin-bottom: 0; font-size: 0.9rem; white-space: nowrap; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700;
            font-size: 0.75rem; text-transform: uppercase; letter-spacing: 0.4px;
            border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px 16px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td {
            vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2);
            color: var(--blue-800); padding: 14px 16px;
        }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.3); }

        /* Badges */
        .badge { font-weight: 700; padding: 6px 12px; border-radius: 8px; font-size: 0.75rem; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-inactive { background-color: #64748b !important; color: #fff; }
        .badge-emergency { background-color: #ef4444 !important; color: #fff; }
        .badge-normal { background-color: #e2e8f0 !important; color: #475569; border: 1px solid #cbd5e1; }

        /* Empty State Design */
        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b;
        }
        .empty-icon {
            width: 100px; height: 100px; border-radius: 50%;
            background: rgba(13, 148, 136, 0.1); color: #0d9488;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; margin-bottom: 20px;
            border: 2px dashed rgba(13, 148, 136, 0.3);
        }
        .empty-state h4 { color: var(--blue-800); font-weight: 800; margin-bottom: 8px; }
        .empty-state p { font-size: 0.9rem; max-width: 400px; margin-bottom: 20px; }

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
            .table-responsive { max-height: 60vh; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="family-layout">
            
            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">Family Information</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ព័ត៌មានសមាជិកគ្រួសារ</p>
                </div>
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#addFamilyModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Member
                </button>
            </div>

            <!-- Family Table Card -->
            <div class="glass-card">
                <h5 class="section-title"><i class="bi bi-people-fill"></i> Family Members</h5>
                
                <asp:Panel ID="pnlTable" runat="server" CssClass="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Relationship</th>
                                <th>Full Name</th>
                                <th>Date of Birth</th>
                                <th>Status</th>
                                <th class="text-end">Emergency</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptFamily" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td><span class="badge bg-light text-dark border" style="font-size:0.8rem;"><%# Eval("relationship") %></span></td>
                                        <td class="fw-bold" style="color:var(--blue-800);"><%# Eval("full_name") %></td>
                                        <td class="text-muted"><%# Eval("date_of_birth") != DBNull.Value ? Convert.ToDateTime(Eval("date_of_birth")).ToString("dd MMM yyyy") : "N/A" %></td>
                                        <td>
                                            <span class='badge <%# Eval("life_status").ToString() == "Alive" ? "badge-active" : "badge-inactive" %>'>
                                                <%# Eval("life_status") %>
                                            </span>
                                        </td>
                                        <td class="text-end">
                                            <span class='badge <%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "badge-emergency" : "badge-normal" %>'>
                                                <%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "Yes" : "No" %>
                                            </span>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </asp:Panel>

                <!-- Empty State -->
                <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-person-x"></i></div>
                    <h4>No Family Members Found</h4>
                    <p class="khmer-text">មិនមានកំណត់ត្រាសមាជិកគ្រួសារសម្រាប់បុគ្គលិកនេះទេ។ សូមទាក់ទងផ្នែកធនធានមនុស្ស ដើម្បីបញ្ចូលព័ត៌មាន។</p>
                </asp:Panel>

            </div>

        </div>
    </div>

    <!-- ADD FAMILY MODAL -->
    <div class="modal fade" id="addFamilyModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-person-plus-fill me-2"></i>Add Family Member</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Relationship <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtRelationship" runat="server" CssClass="form-control" placeholder="e.g. Father, Mother, Spouse"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Date of Birth</label>
                        <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Life Status</label>
                        <asp:DropDownList ID="ddlLifeStatus" runat="server" CssClass="form-select">
                            <asp:ListItem>Alive</asp:ListItem>
                            <asp:ListItem>Deceased</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Current Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Current address"></asp:TextBox>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="chkEmergency" runat="server" />
                        <label class="form-check-label" for="chkEmergency">Is Emergency Contact</label>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveFamily" runat="server" Text="Save Member" CssClass="btn btn-primary" OnClick="btnSaveFamily_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>