<%@ Page Title="Employee Details" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EmployeeDetails.aspx.cs" Inherits="BophaKhmer.EmployeeDetails" %>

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

        .details-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .btn-primary {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700));
            border: none; color: #fff; font-weight: 700; font-size: 0.85rem; padding: 8px 20px;
            border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s;
        }
        .btn-primary:hover { background: linear-gradient(135deg, var(--blue-600), var(--blue-800)); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.85rem; padding: 8px 20px; border-radius: 10px; color: #475569; }
        .btn-light:hover { background: #f8fafc; }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; display: flex; flex-direction: column; min-height: 0;
        }
        .glass-card.dept-stroke { border-color: #4f46e5; }
        .glass-card.emp-stroke { border-color: #0d9488; }
        .glass-card.contact-stroke { border-color: #d97706; }
        .glass-card.family-stroke { border-color: #e11d48; flex-shrink: 0; }   /* NOT flex:1 — family stays short */

        /* Profile header card */
        .profile-header {
            display: flex; align-items: center; gap: 16px;
            padding-bottom: 8px; border-bottom: 1px solid rgba(147, 197, 253, 0.2);
        }
        .profile-header h4 { font-size: 1.05rem; margin-bottom: 2px; }
        .details-pic {
            width: 64px; height: 64px; border-radius: 50%; object-fit: cover;
            border: 3px solid #fff; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.2);
        }

        /* BIGGER info grid — takes more vertical space */
        .info-grid {
            display: grid; grid-template-columns: repeat(3, 1fr); gap: 14px;
            flex: 1; min-height: 0;          /* now GROWS, family shrinks */
        }
        .info-grid .glass-card { padding: 16px 18px; overflow-y: auto; }
        .info-grid .glass-card h5 { font-size: 0.95rem !important; margin-bottom: 10px !important; }
        .info-grid .detail-row { padding: 6px 0; line-height: 1.3; }
        .info-grid .detail-label { font-size: 0.72rem; letter-spacing: 0.2px; }
        .info-grid .detail-value {
            font-size: 0.85rem; max-width: 60%;
            overflow: hidden; text-overflow: ellipsis; white-space: nowrap;
        }

        /* Default row styles */
        .detail-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px dashed rgba(147, 197, 253, 0.3); }
        .detail-row:last-child { border-bottom: none; }
        .detail-label { color: #64748b; font-weight: 600; font-size: 0.8rem; text-transform: uppercase; letter-spacing: 0.3px; }
        .detail-value { font-weight: 600; color: var(--blue-800); text-align: right; font-size: 0.9rem; }

        /* Shorter family table — fixed height with scroll */
        .family-scroll {
            max-height: 220px;
            overflow-y: auto;
            border-radius: 10px;
            background: rgba(255,255,255,0.4);
        }

        .table-custom { margin-bottom: 0; font-size: 0.83rem; }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.85); color: var(--blue-700); font-weight: 700; font-size: 0.72rem;
            text-transform: uppercase; border-bottom: 2px solid rgba(147, 197, 253, 0.5);
            padding: 8px 10px; position: sticky; top: 0; z-index: 10; backdrop-filter: blur(4px);
        }
        .table-custom tbody td { vertical-align: middle; border-bottom: 1px solid rgba(147, 197, 253, 0.2); color: var(--blue-800); padding: 8px 10px; }
        .table-custom tbody tr:hover td { background: rgba(219, 234, 254, 0.2); }

        .badge { font-weight: 600; padding: 4px 9px; border-radius: 8px; font-size: 0.7rem; }
        .badge-active { background-color: #10b981 !important; color: #fff; }
        .badge-inactive { background-color: #64748b !important; color: #fff; }
        .badge-emergency { background-color: #ef4444 !important; color: #fff; }
        .badge-normal { background-color: #e2e8f0 !important; color: #475569; border: 1px solid #cbd5e1; }

        .family-scroll::-webkit-scrollbar { width: 6px; height: 6px; }
        .family-scroll::-webkit-scrollbar-thumb { background: #fda4af; border-radius: 10px; }

        @media (max-width: 992px) {
            .info-grid { grid-template-columns: 1fr; }
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="details-layout">

            <!-- Top Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">Employee Details</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ព័ត៌មានលម្អិតរបស់បុគ្គលិក</p>
                </div>
                <div>
                    <a href='<%: "EditEmployeePersonal.aspx?id=" + Request.QueryString["id"] %>' class="btn btn-primary me-2">
                        <i class="bi bi-pencil me-1"></i> Edit
                    </a>
                    <a href="EmployeeList.aspx" class="btn btn-light">Back</a>
                </div>
            </div>

            <!-- Profile Header Card -->
            <div class="glass-card" style="padding: 12px 18px; flex-shrink: 0; border-color: #4f46e5;">
                <div class="profile-header">
                    <img id="imgProfile" runat="server" class="details-pic" />
                    <div>
                        <h4 class="fw-bold mb-1" style="color:var(--blue-800);"><asp:Label ID="lblFullName" runat="server"></asp:Label></h4>
                        <p class="text-muted mb-1" style="font-size:0.8rem;"><i class="bi bi-person-badge me-1"></i><asp:Label ID="lblEmpId" runat="server"></asp:Label></p>
                        <span class="badge badge-active"><asp:Label ID="lblProfileStatus" runat="server"></asp:Label></span>
                    </div>
                </div>
            </div>

            <!-- BIGGER Info Grid -->
            <div class="info-grid">
                <!-- Personal Info -->
                <div class="glass-card dept-stroke">
                    <h5 class="fw-bold" style="color:#4f46e5;"><i class="bi bi-person-vcard me-2"></i>Personal Info</h5>
                    <div class="detail-row"><span class="detail-label">Gender</span><span class="detail-value"><asp:Label ID="lblGender" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Date of Birth</span><span class="detail-value"><asp:Label ID="lblDOB" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Marital Status</span><span class="detail-value"><asp:Label ID="lblMarital" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Nationality</span><span class="detail-value"><asp:Label ID="lblNationality" runat="server"></asp:Label></span></div>
                </div>

                <!-- Employment Info -->
                <div class="glass-card emp-stroke">
                    <h5 class="fw-bold" style="color:#0d9488;"><i class="bi bi-briefcase me-2"></i>Employment</h5>
                    <div class="detail-row"><span class="detail-label">Position</span><span class="detail-value"><asp:Label ID="lblPosition" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Department</span><span class="detail-value"><asp:Label ID="lblDept" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Emp. Type</span><span class="detail-value"><asp:Label ID="lblEmpType" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Status</span><span class="detail-value"><asp:Label ID="lblEmpStatus" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Start Date</span><span class="detail-value"><asp:Label ID="lblStartDate" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Team</span><span class="detail-value"><asp:Label ID="lblTeam" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Work Location</span><span class="detail-value"><asp:Label ID="lblWorkLocation" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Contract End</span><span class="detail-value"><asp:Label ID="lblContractEnd" runat="server"></asp:Label></span></div>
                </div>

                <!-- Contact Info -->
                <div class="glass-card contact-stroke">
                    <h5 class="fw-bold" style="color:#d97706;"><i class="bi bi-telephone me-2"></i>Contact</h5>
                    <div class="detail-row"><span class="detail-label">Work Email</span><span class="detail-value"><asp:Label ID="lblWEmail" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Personal Email</span><span class="detail-value"><asp:Label ID="lblPEmail" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Phone</span><span class="detail-value"><asp:Label ID="lblPhone" runat="server"></asp:Label></span></div>
                    <div class="detail-row"><span class="detail-label">Address</span><span class="detail-value"><asp:Label ID="lblAddress" runat="server"></asp:Label></span></div>
                </div>
            </div>

            <!-- Shorter Family Table with Contact columns -->
            <div class="glass-card family-stroke">
                <h5 class="fw-bold mb-2" style="color:#e11d48; font-size:1rem;">
                    <i class="bi bi-people-fill me-2"></i>Family Members
                </h5>
                <div class="family-scroll">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Relation</th>
                                <th>Name</th>
                                <th>DOB</th>
                                <th>Phone</th>
                                <th>Social</th>
                                <th>Status</th>
                                <th class="text-end">Emergency</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptFamily" runat="server">
                                <ItemTemplate>
                                    <tr>
                                        <td class="fw-medium" style="color:var(--blue-700);"><%# Eval("relationship") %></td>
                                        <td><%# Eval("full_name") %></td>
                                        <td class="text-muted"><%# Eval("date_of_birth") != DBNull.Value ? Convert.ToDateTime(Eval("date_of_birth")).ToString("dd MMM yyyy") : "N/A" %></td>
                                        <td>
                                            <%# Eval("phone_number") != DBNull.Value && !string.IsNullOrEmpty(Eval("phone_number").ToString())
                                                ? "<a href='tel:" + Eval("phone_number") + "' class='text-decoration-none'><i class='bi bi-telephone-fill me-1 text-success'></i>" + Eval("phone_number") + "</a>"
                                                : "<span class='text-muted'>—</span>" %>
                                        </td>
                                        <td>
                                            <%# Eval("social_contact") != DBNull.Value && !string.IsNullOrEmpty(Eval("social_contact").ToString())
                                                ? "<span class='text-primary'><i class='bi bi-chat-dots-fill me-1'></i>" + Eval("social_contact") + "</span>"
                                                : "<span class='text-muted'>—</span>" %>
                                        </td>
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
                </div>
            </div>

        </div>
    </div>
</asp:Content>