<%@ Page Title="Documents" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="DocumentList.aspx.cs" Inherits="BophaKhmer.DocumentList" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* ... keep all your existing CSS for documents ... */
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a;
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
        
        .doc-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); color: #fff; transform: translateY(-1px); }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #d97706;
        }

        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; border-radius: 12px; border: 1px solid rgba(147, 197, 253, 0.3); background: rgba(255,255,255,0.4); }
        .table-custom { margin-bottom: 0; font-size: 0.85rem; white-space: nowrap; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700; font-size: 0.75rem;
            text-transform: uppercase; border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2); color: var(--blue-800); padding: 12px; }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.3); }

        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .badge-type { background: #e0e7ff; color: #3730a3; border: 1px solid #c7d2fe; }
        
        .btn-action {
            width: 32px; height: 32px; padding: 0; display: inline-flex; align-items: center; justify-content: center;
            border-radius: 8px; border: 1px solid rgba(0,0,0,0.05); background: #fff; transition: 0.2s;
        }
        .btn-action:hover { transform: translateY(-2px); box-shadow: 0 4px 8px rgba(0,0,0,0.1); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="doc-layout">
            <div class="page-header">
                <h4 class="page-title">All Employee Documents</h4>
                <a href="UploadDocument.aspx" class="btn btn-primary rounded-pill">
                    <i class="bi bi-upload me-2"></i>Upload Document
                </a>
            </div>

            <div class="glass-card">
                <div class="table-responsive">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Employee ID</th>
                                <th>Title</th>
                                <th>Type</th>
                                <th>Expiry Date</th>
                                <th>Confidentiality</th>
                                <th class="text-end">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptDocs" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-bold"><%# Eval("employee_id") %></td>
                                        <td><%# Eval("document_title") %></td>
                                        <td><span class="badge badge-type"><%# Eval("document_type") %></span></td>
                                        <td><%# Eval("expiry_date") != DBNull.Value ? Convert.ToDateTime(Eval("expiry_date")).ToString("dd MMM yyyy") : "N/A" %></td>
                                        <td><%# Eval("confidentiality_level") %></td>
                                        <td class="text-end">
                                            <asp:LinkButton ID="btnDownload" runat="server" CssClass="btn btn-action text-primary" 
                                                CommandName="Download" CommandArgument='<%# Eval("document_id") %>' 
                                                OnClientClick="return confirmDownload(this);" OnItemCommand="rptDocs_ItemCommand" title="Download">
                                                <i class="bi bi-download"></i>
                                            </asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
    
    <script>
// @ts-nocheck
function confirmDownload(btn) {
    Swal.fire({
        title: 'Download Document?',
        text: "Are you sure you want to download this file?",
        icon: 'question',
        showCancelButton: true,
        confirmButtonColor: '#2563eb',
        cancelButtonColor: '#64748b',
        confirmButtonText: 'Yes, download'
    }).then((result) => {
        if (result.isConfirmed) {
            __doPostBack(btn.name, '');
        }
    });
    return false;
}
</script>
</asp:Content>