<%@ Page Title="Reports" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="BophaKhmer.Reports" %>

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
        
        /* Outer stroked frame */
        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }
        
        .reports-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Grid for the two report cards */
        .report-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
            flex: 1;
            min-height: 0;
        }

        /* Glass Cards */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; display: flex; flex-direction: column; min-height: 0;
        }
        .card-dept { border-color: #4f46e5; } /* Indigo stroke */
        .card-status { border-color: #0d9488; } /* Teal stroke */

        .report-header {
            font-weight: 700;
            font-size: 1.05rem;
            margin-bottom: 14px;
            color: var(--blue-700);
            display: flex;
            align-items: center;
            flex-shrink: 0;
        }
        .report-header i { font-size: 1.2rem; margin-right: 8px; }
        .hdr-indigo { color: #4f46e5; }
        .hdr-teal { color: #0d9488; }

        /* Table */
        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; border-radius: 12px; border: 1px solid rgba(147, 197, 253, 0.3); background: rgba(255,255,255,0.4); }
        .table-custom { margin-bottom: 0; font-size: 0.85rem; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700; font-size: 0.75rem;
            text-transform: uppercase; letter-spacing: 0.4px; border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 12px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2); color: var(--blue-800); padding: 12px; }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.3); }

        /* Badges */
        .badge { font-weight: 600; padding: 5px 10px; border-radius: 8px; font-size: 0.75rem; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-inactive { background-color: #64748b !important; color: #fff; }
        .badge-suspended { background-color: #f59e0b !important; color: #fff; }
        .badge-count { background: #e0e7ff; color: #3730a3; border: 1px solid #c7d2fe; font-weight: 700; }

        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        /* Responsive */
        @media (max-width: 992px) {
            .report-grid { grid-template-columns: 1fr; }
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .glass-card { min-height: 300px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="reports-layout">
            
            <div class="page-header">
                <div>
                    <h4 class="page-title">Reports</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">របាយការណ៍សង្ខេបព័ត៌មានបុគ្គលិក</p>
                </div>
            </div>

            <div class="report-grid">
                
                <!-- Employee Summary by Department -->
                <div class="glass-card card-dept">
                    <div class="report-header hdr-indigo">
                        <i class="bi bi-diagram-3-fill"></i> Employee Summary by Department
                    </div>
                    <div class="table-responsive">
                        <table class="table table-custom align-middle">
                            <thead>
                                <tr>
                                    <th>Department</th>
                                    <th class="text-end">Total Employees</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptDeptSummary" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="fw-medium"><%# Eval("department_name") %></td>
                                            <td class="text-end"><span class="badge badge-count"><%# Eval("count") %></span></td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Employment Status Summary -->
                <div class="glass-card card-status">
                    <div class="report-header hdr-teal">
                        <i class="bi bi-pie-chart-fill"></i> Employment Status Summary
                    </div>
                    <div class="table-responsive">
                        <table class="table table-custom align-middle">
                            <thead>
                                <tr>
                                    <th>Status</th>
                                    <th class="text-end">Count</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptStatusSummary" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td>
                                                <span class='badge <%# GetStatusClass(Eval("employment_status")) %>'>
                                                    <%# Eval("employment_status") %>
                                                </span>
                                            </td>
                                            <td class="text-end"><span class="badge badge-count"><%# Eval("count") %></span></td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>

            </div>
        </div>
    </div>
</asp:Content>