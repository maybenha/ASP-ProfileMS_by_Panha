<%@ Page Title="My Family" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyFamily.aspx.cs" Inherits="BophaKhmer.MyFamily" %>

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
            padding: 20px; overflow: hidden;
        }

        .family-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Sample UI 2: Filter Card */
        .directory-filter-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 16px 20px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            flex-shrink: 0;
        }
        .filter-top-row {
            display: flex; justify-content: space-between; align-items: center;
            margin-bottom: 14px; flex-wrap: wrap; gap: 10px;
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

        .filter-grid { display: grid; grid-template-columns: 1.5fr 1fr 1fr 1fr; gap: 12px; }
        .filter-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700; margin-bottom: 6px;
        }
        .filter-input, .filter-select {
            width: 100%; height: 40px; border: 1.5px solid #cbd5e1;
            border-radius: 10px; padding: 0 12px; font-size: 0.85rem; color: #0f172a; background: #fff;
        }
        .filter-input:focus, .filter-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.14);
        }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b; }
        .search-wrap .filter-input { padding-left: 34px; }

        /* Sample UI 2: Directory Table Card */
        .directory-table-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow: hidden;
        }
        .table-responsive { flex: 1; min-height: 0; overflow-y: auto; padding: 0 20px; }
        .table-responsive::-webkit-scrollbar { width: 6px; height: 6px; }
        .table-responsive::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .table-custom { width: 100%; margin-bottom: 0; font-size: 0.86rem; white-space: nowrap; border-collapse: collapse; }
        .table-custom thead th {
            position: sticky; top: 0; background: #ffffff; z-index: 2;
            font-size: 0.72rem; font-weight: 800; color: #1d4ed8;
            text-transform: uppercase; letter-spacing: 0.04em;
            padding: 16px 10px 12px; border-bottom: 1.5px solid #93c5fd; text-align: left;
        }
        .table-custom tbody tr { border-bottom: 1px solid #f1f5f9; cursor: pointer; transition: background 0.15s; }
        .table-custom tbody tr:hover td { background: #f8fafc; }
        .table-custom tbody td { vertical-align: middle; color: #334155; padding: 14px 10px; }

        .rel-pill {
            display: inline-block; background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.74rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-status-alive {
            display: inline-block; background: #dcfce7; color: #15803d;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-status-deceased {
            display: inline-block; background: #f1f5f9; color: #475569;
            font-weight: 700; font-size: 0.75rem; padding: 4px 12px; border-radius: 999px;
        }
        .badge-emergency {
            display: inline-block; background: #fee2e2; color: #dc2626;
            border: 1px solid #fecaca; font-weight: 700; font-size: 0.74rem; padding: 4px 10px; border-radius: 999px;
        }
        .badge-normal {
            display: inline-block; background: #f8fafc; color: #64748b;
            border: 1px solid #e2e8f0; font-weight: 700; font-size: 0.74rem; padding: 4px 10px; border-radius: 999px;
        }

        /* Sample UI 2: Action Buttons */
        .action-group { display: flex; justify-content: flex-end; gap: 6px; flex-wrap: wrap; }
        .btn-ui-view, .btn-ui-edit {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-view:hover, .btn-ui-edit:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        .btn-ui-delete {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #fef2f2; border: 1px solid #fecaca; color: #ef4444;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-delete:hover { background: #ef4444; color: #fff; border-color: #ef4444; }

        .table-footer {
            padding: 12px 20px; border-top: 1px solid #f1f5f9;
            display: flex; justify-content: space-between; align-items: center;
            font-size: 0.82rem; color: #64748b; background: #fff;
        }
        .page-badge {
            width: 30px; height: 30px; border-radius: 8px;
            background: #2563eb; color: #fff; font-weight: 700;
            display: inline-flex; align-items: center; justify-content: center;
        }

        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b; padding: 36px;
        }
        .empty-icon {
            width: 90px; height: 90px; border-radius: 50%;
            background: #eff6ff; color: #2563eb;
            display: flex; align-items: center; justify-content: center;
            font-size: 2.6rem; margin-bottom: 16px; border: 2px dashed #93c5fd;
        }

        /* Sample UI 1: Confirm Popup Modal */
        #uiConfirmModal {
            z-index: 1080 !important;
            background: rgba(15, 23, 42, 0.45);
            backdrop-filter: blur(2px);
        }
        #uiConfirmModal .modal-dialog { max-width: 440px; }
        #uiConfirmModal .modal-content {
            border-radius: 24px;
            border: 2px solid #3b82f6;
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.28);
            padding: 28px 24px 24px;
            text-align: center;
            background: #ffffff;
        }
        .confirm-icon-circle {
            width: 72px; height: 72px; border-radius: 50%;
            background: #dbeafe; color: #2563eb;
            display: inline-flex; align-items: center; justify-content: center;
            margin: 0 auto 18px;
        }
        .confirm-icon-circle.is-danger { background: #fee2e2; color: #ef4444; }
        .confirm-title { font-size: 1.35rem; font-weight: 800; color: #0f172a; margin-bottom: 8px; }
        .confirm-desc { font-size: 0.94rem; color: #64748b; margin-bottom: 24px; line-height: 1.5; }
        .confirm-actions { display: flex; justify-content: center; gap: 12px; }
        .btn-confirm-cancel {
            background: #ffffff; border: 1.5px solid #cbd5e1; color: #0f172a;
            font-weight: 700; font-size: 0.92rem; padding: 10px 24px; border-radius: 12px;
            transition: 0.15s; min-width: 115px;
        }
        .btn-confirm-cancel:hover { background: #f8fafc; border-color: #94a3b8; }
        .btn-confirm-ok {
            background: #2563eb; border: none; color: #ffffff;
            font-weight: 700; font-size: 0.92rem; padding: 10px 26px; border-radius: 12px;
            box-shadow: 0 8px 20px rgba(37, 99, 235, 0.35); transition: 0.15s; min-width: 130px;
        }
        .btn-confirm-ok:hover { background: #1d4ed8; transform: translateY(-1px); }
        .btn-confirm-ok.is-danger { background: #ef4444; box-shadow: 0 8px 20px rgba(239, 68, 68, 0.35); }
        .btn-confirm-ok.is-danger:hover { background: #dc2626; }

        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid #bfdbfe; border-radius: 10px; font-size: 0.85rem; padding: 9px 12px; color: #0f172a; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); }

        /* View / Edit modal */
        #memberModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.28); }
        #memberModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #memberModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #memberModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .m-avatar {
            flex: 0 0 220px; background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 28px 20px; color: #fff; text-align: center;
        }
        .m-avatar .avatar-circle {
            width: 90px; height: 90px; border-radius: 50%;
            background: rgba(255,255,255,0.15); border: 3px solid rgba(255,255,255,0.4);
            display: flex; align-items: center; justify-content: center; margin-bottom: 14px;
        }
        .m-avatar .avatar-circle i { font-size: 2.6rem; color: #fff; }
        .m-avatar .mname { font-weight: 800; font-size: 1.05rem; margin: 0; word-break: break-word; }
        .m-avatar .mrel { font-size: 0.78rem; opacity: 0.9; margin-top: 4px; }
        .m-details { flex: 1 1 340px; padding: 22px; background: #f8fafc; max-height: 60vh; overflow-y: auto; }
        .m-details h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 14px; padding-bottom: 8px; border-bottom: 2px solid #bfdbfe; }
        .m-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; }
        .m-row:last-child { border-bottom: none; }
        .m-row .lbl { color: #64748b; font-weight: 600; text-transform: uppercase; font-size: 0.7rem; }
        .m-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 60%; }
        .m-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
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
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#addFamilyModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Member
                </button>
            </div>

            <!-- Sample UI 2: Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-people-fill"></i> Family Directory
                    </span>
                    <span class="realtime-pill">
                        <span class="realtime-dot"></span> Real-Time Filter
                    </span>
                </div>
                <div class="filter-grid">
                    <div>
                        <span class="filter-label-pill"><i class="bi bi-search"></i> Search</span>
                        <div class="search-wrap">
                            <i class="bi bi-search"></i>
                            <input type="text" id="famSearchInput" class="filter-input" placeholder="Full name, relationship, phone..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Life Status</span>
                        <select id="famStatusFilter" class="filter-select">
                            <option value="">All Status</option>
                            <option value="Alive">Alive</option>
                            <option value="Deceased">Deceased</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Emergency Contact</span>
                        <select id="famEmergencyFilter" class="filter-select">
                            <option value="">All Contacts</option>
                            <option value="yes">Emergency Only</option>
                            <option value="no">Normal Only</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="famSortBy" class="filter-select">
                            <option value="newest">Newest First</option>
                            <option value="az">Full Name (A → Z)</option>
                            <option value="rel_az">Relationship (A → Z)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Sample UI 2: Directory Table -->
            <div class="directory-table-card">
                <asp:Panel ID="pnlTable" runat="server" CssClass="table-responsive">
                    <table class="table table-custom align-middle" id="famTable">
                        <thead>
                            <tr>
                                <th>Relationship</th>
                                <th>Full Name</th>
                                <th>DOB</th>
                                <th>Phone</th>
                                <th>Social</th>
                                <th>Status</th>
                                <th>Emergency</th>
                                <th style="text-align:right;">Actions</th>
                            </tr>
                        </thead>
                        <tbody id="famTableBody">
                            <asp:Repeater ID="rptFamily" runat="server">
                                <ItemTemplate>
                                    <tr class="fam-row"
                                        data-fam-id='<%# Eval("family_id") %>'
                                        data-rel='<%# HttpUtility.HtmlAttributeEncode(Eval("relationship").ToString()) %>'
                                        data-name='<%# HttpUtility.HtmlAttributeEncode(Eval("full_name").ToString()) %>'
                                        data-phone='<%# HttpUtility.HtmlAttributeEncode(Eval("phone_number") != DBNull.Value ? Eval("phone_number").ToString() : "") %>'
                                        data-social='<%# HttpUtility.HtmlAttributeEncode(Eval("social_contact") != DBNull.Value ? Eval("social_contact").ToString() : "") %>'
                                        data-status='<%# HttpUtility.HtmlAttributeEncode(Eval("life_status").ToString()) %>'
                                        data-emergency='<%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "yes" : "no" %>'
                                        data-order='<%# Container.ItemIndex %>'
                                        onclick="openMember(this, false);">
                                        <td><span class="rel-pill fam-rel-pill"><%# Eval("relationship") %></span></td>
                                        <td class="fw-bold fam-name-cell" style="color:#0f172a;"><%# Eval("full_name") %></td>
                                        <td class="text-muted fam-dob-cell"><%# Eval("date_of_birth") != DBNull.Value ? Convert.ToDateTime(Eval("date_of_birth")).ToString("dd MMM yyyy") : "N/A" %></td>
                                        <td class="fam-phone-cell">
                                            <%# Eval("phone_number") != DBNull.Value && !string.IsNullOrEmpty(Eval("phone_number").ToString())
                                                ? "<a href='tel:" + HttpUtility.HtmlAttributeEncode(Eval("phone_number").ToString()) + "' class='text-decoration-none' onclick='event.stopPropagation();'><i class='bi bi-telephone-fill me-1 text-success'></i>" + HttpUtility.HtmlEncode(Eval("phone_number").ToString()) + "</a>"
                                                : "<span class='text-muted'>—</span>" %>
                                        </td>
                                        <td class="fam-social-cell">
                                            <%# Eval("social_contact") != DBNull.Value && !string.IsNullOrEmpty(Eval("social_contact").ToString())
                                                ? "<span class='text-primary'><i class='bi bi-chat-dots-fill me-1'></i>" + HttpUtility.HtmlEncode(Eval("social_contact").ToString()) + "</span>"
                                                : "<span class='text-muted'>—</span>" %>
                                        </td>
                                        <td class="fam-status-cell">
                                            <span class='<%# Eval("life_status").ToString() == "Alive" ? "badge-status-alive" : "badge-status-deceased" %>'>
                                                <%# Eval("life_status") %>
                                            </span>
                                        </td>
                                        <td class="fam-em-cell">
                                            <span class='<%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "badge-emergency" : "badge-normal" %>'>
                                                <%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "Yes" : "No" %>
                                            </span>
                                        </td>
                                        <td onclick="event.stopPropagation();">
                                            <div class="action-group">
                                                <button type="button" class="btn-ui-view" onclick="openMember(this.closest('tr.fam-row'), false)">
                                                    <i class="bi bi-eye"></i> View
                                                </button>
                                                <button type="button" class="btn-ui-edit" onclick="openMember(this.closest('tr.fam-row'), true)">
                                                    <i class="bi bi-pencil-square"></i> Edit
                                                </button>
                                                <button type="button" class="btn-ui-delete" onclick="deleteMemberRow(this.closest('tr.fam-row'))">
                                                    <i class="bi bi-trash"></i> Delete
                                                </button>
                                            </div>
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
                    <h4 style="color:#0f172a; font-weight:800;">No Family Members Found</h4>
                    <p class="khmer-text mb-0">មិនមានកំណត់ត្រាសមាជិកគ្រួសារសម្រាប់បុគ្គលិកនេះទេ។ សូមចុច Add Member ដើម្បីបន្ថែម។</p>
                </asp:Panel>

                <div class="table-footer">
                    <span id="famCountText">Showing 0 members</span>
                    <span class="page-badge">1</span>
                </div>
            </div>
        </div>
    </div>

    <!-- ADD FAMILY MODAL -->
    <div class="modal fade" id="addFamilyModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-person-plus-fill me-2"></i>Add Family Member</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label">Relationship <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtRelationship" runat="server" CssClass="form-control" placeholder="e.g. Father, Mother, Spouse"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Full Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Enter full name"></asp:TextBox>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Date of Birth</label>
                            <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Life Status</label>
                            <asp:DropDownList ID="ddlLifeStatus" runat="server" CssClass="form-select">
                                <asp:ListItem>Alive</asp:ListItem>
                                <asp:ListItem>Deceased</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Phone Number</label>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="e.g. 012 345 678"></asp:TextBox>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Social Contact</label>
                            <asp:TextBox ID="txtSocial" runat="server" CssClass="form-control" placeholder="e.g. @telegram / @facebook"></asp:TextBox>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Current Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Current address"></asp:TextBox>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="checkbox" id="chkEmergency" runat="server" />
                        <label class="form-check-label" for="<%= chkEmergency.ClientID %>">Is Emergency Contact</label>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmAddMember()">Save Member</button>
                    <asp:Button ID="btnSaveFamily" runat="server" Text="Save Member" CssClass="d-none" OnClick="btnSaveFamily_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- VIEW / EDIT MODAL -->
    <div class="modal fade" id="memberModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-person-vcard me-2"></i><span id="mTitle">Family Member</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="m-avatar">
                        <div class="avatar-circle"><i class="bi bi-person-fill"></i></div>
                        <p class="mname" id="mAvatarName">—</p>
                        <div class="mrel" id="mAvatarRel">—</div>
                    </div>
                    <div class="m-details" id="mDetails">
                        <h6>Member Details</h6>
                        <div class="text-muted small">Loading…</div>
                    </div>
                </div>
                <div class="m-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-delete px-3 py-2" id="mDeleteBtn">
                        <i class="bi bi-trash me-1"></i> Delete
                    </button>
                    <button type="button" class="btn-ui-edit px-3 py-2" id="mEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-confirm-ok d-none" id="mSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Update
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="mCancelBtn">Cancel</button>
                </div>
            </div>
        </div>
    </div>

    <!-- SAMPLE UI 1: REUSABLE CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle" id="uiConfirmIconWrap"></div>
                <h5 class="confirm-title" id="uiConfirmTitle">Confirm Action</h5>
                <p class="confirm-desc" id="uiConfirmDesc">Are you sure you want to proceed?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Confirm</button>
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
const CONFIRM_ICONS = {
    save: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/></svg>',
    trash: '<svg width="28" height="28" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>'
};

let currentMember = null;
let editing = false;
let confirmCallback = null;

function showUiConfirm({ title, message, confirmText, iconType, danger, onConfirm }) {
    const iconWrap = document.getElementById('uiConfirmIconWrap');
    const titleEl = document.getElementById('uiConfirmTitle');
    const descEl = document.getElementById('uiConfirmDesc');
    const yesBtn = document.getElementById('uiConfirmYesBtn');

    titleEl.textContent = title || 'Confirm Action';
    descEl.textContent = message || 'Are you sure you want to continue?';
    yesBtn.textContent = confirmText || 'Yes, Confirm';
    iconWrap.innerHTML = CONFIRM_ICONS[iconType] || CONFIRM_ICONS.save;

    iconWrap.classList.toggle('is-danger', !!danger);
    yesBtn.classList.toggle('is-danger', !!danger);

    confirmCallback = typeof onConfirm === 'function' ? onConfirm : null;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (confirmCallback) {
            const cb = confirmCallback;
            confirmCallback = null;
            cb();
        }
    });

    ['famSearchInput', 'famStatusFilter', 'famEmergencyFilter', 'famSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applyFamFilters);
            el.addEventListener('change', applyFamFilters);
        }
    });

    applyFamFilters();
});

function applyFamFilters() {
    const tbody = document.getElementById('famTableBody');
    const countText = document.getElementById('famCountText');
    if (!tbody) {
        if (countText) countText.textContent = 'Showing 0 members';
        return;
    }

    const q = (document.getElementById('famSearchInput')?.value || '').trim().toLowerCase();
    const statusVal = document.getElementById('famStatusFilter')?.value || '';
    const emVal = document.getElementById('famEmergencyFilter')?.value || '';
    const sortVal = document.getElementById('famSortBy')?.value || 'newest';

    const rows = Array.from(tbody.querySelectorAll('tr.fam-row'));
    rows.sort((a, b) => {
        if (sortVal === 'az') return (a.dataset.name || '').toLowerCase().localeCompare((b.dataset.name || '').toLowerCase());
        if (sortVal === 'rel_az') return (a.dataset.rel || '').toLowerCase().localeCompare((b.dataset.rel || '').toLowerCase());
        return parseInt(a.dataset.order || '0', 10) - parseInt(b.dataset.order || '0', 10);
    });
    rows.forEach(r => tbody.appendChild(r));

    let visible = 0;
    rows.forEach(r => {
        const name = (r.dataset.name || '').toLowerCase();
        const rel = (r.dataset.rel || '').toLowerCase();
        const phone = (r.dataset.phone || '').toLowerCase();
        const social = (r.dataset.social || '').toLowerCase();
        const status = r.dataset.status || '';
        const em = r.dataset.emergency || '';

        const matchQ = !q || name.includes(q) || rel.includes(q) || phone.includes(q) || social.includes(q);
        const matchStatus = !statusVal || status === statusVal;
        const matchEm = !emVal || em === emVal;
        const show = matchQ && matchStatus && matchEm;

        r.style.display = show ? '' : 'none';
        if (show) visible++;
    });

    if (countText) {
        countText.textContent = 'Showing ' + visible + ' of ' + rows.length + ' member' + (rows.length === 1 ? '' : 's');
    }
}

function validateAndConfirmAddMember() {
    const rel = document.getElementById('<%= txtRelationship.ClientID %>').value.trim();
    const name = document.getElementById('<%= txtFullName.ClientID %>').value.trim();
    const phone = document.getElementById('<%= txtPhone.ClientID %>').value.trim();

    if (!rel || !name) {
        Swal.fire('Missing fields', 'Relationship and Full Name are required.', 'warning');
        return;
    }
    if (phone && !/^[0-9+\-\s()]{7,20}$/.test(phone)) {
        Swal.fire('Invalid Phone', 'Please enter a valid phone number (7–20 digits/symbols).', 'warning');
        return;
    }

    showUiConfirm({
        title: 'Confirm Save Member',
        message: 'Are you sure you want to add "' + name + '" (' + rel + ')?',
        confirmText: 'Yes, Save',
        iconType: 'save',
        danger: false,
        onConfirm: function () {
            document.getElementById('<%= btnSaveFamily.ClientID %>').click();
        }
    });
}

function openMember(row, startInEdit) {
    if (!row) return;
    const famId = row.getAttribute('data-fam-id');
    if (!famId) return;

    editing = false;
    document.getElementById('mTitle').textContent = 'Family Member';
    document.getElementById('mAvatarName').textContent = '—';
    document.getElementById('mAvatarRel').textContent = '—';
    document.getElementById('mDetails').innerHTML = '<h6>Member Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('memberModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(famId), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load member details'); return r.json(); })
        .then(data => {
            currentMember = data;
            renderMember(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('mDetails').innerHTML =
                '<div class="text-danger small"><i class="bi bi-exclamation-triangle me-1"></i>' + escapeHtml(err.message) + '</div>';
        });
}

function renderMember(d) {
    document.getElementById('mTitle').textContent = d.full_name + ' — Details';
    document.getElementById('mAvatarName').textContent = d.full_name || '—';
    document.getElementById('mAvatarRel').textContent = d.relationship || '—';
    renderViewMode(d);
    toggleEditUI(false);
}

function renderViewMode(d) {
    const rows = [
        ['Family ID', d.family_id],
        ['Relationship', d.relationship],
        ['Full Name', d.full_name],
        ['Date of Birth', fmtDate(d.date_of_birth)],
        ['Life Status', d.life_status],
        ['Phone Number', d.phone_number || '—'],
        ['Social Contact', d.social_contact || '—'],
        ['Address', d.current_address || '—'],
        ['Emergency Contact', d.is_emergency_contact ? 'Yes' : 'No'],
        ['Last Updated', fmtDate(d.updated_at)]
    ];
    let html = '<h6><i class="bi bi-info-circle me-1"></i>Member Details</h6>';
    rows.forEach(([label, value]) => {
        html += '<div class="m-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + escapeHtml(value == null ? '—' : String(value)) + '</span></div>';
    });
    document.getElementById('mDetails').innerHTML = html;
}

function renderEditMode(d) {
    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit Family Member</h6>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Relationship</label>' +
        '<input class="form-control form-control-sm" id="em_relationship" value="' + escapeHtml(d.relationship || '') + '"></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Full Name</label>' +
        '<input class="form-control form-control-sm" id="em_full_name" value="' + escapeHtml(d.full_name || '') + '"></div>' +
        '<div class="row"><div class="col-6 mb-2"><label class="lbl d-block mb-1">Date of Birth</label>' +
        '<input type="date" class="form-control form-control-sm" id="em_date_of_birth" value="' + toInputDate(d.date_of_birth) + '"></div>' +
        '<div class="col-6 mb-2"><label class="lbl d-block mb-1">Life Status</label>' +
        '<select class="form-select form-select-sm" id="em_life_status">' +
        selOpt('Alive', d.life_status) + selOpt('Deceased', d.life_status) +
        '</select></div></div>' +
        '<div class="row"><div class="col-6 mb-2"><label class="lbl d-block mb-1">Phone Number</label>' +
        '<input class="form-control form-control-sm" id="em_phone_number" value="' + escapeHtml(d.phone_number || '') + '"></div>' +
        '<div class="col-6 mb-2"><label class="lbl d-block mb-1">Social Contact</label>' +
        '<input class="form-control form-control-sm" id="em_social_contact" value="' + escapeHtml(d.social_contact || '') + '"></div></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Address</label>' +
        '<textarea class="form-control form-control-sm" id="em_current_address" rows="2">' + escapeHtml(d.current_address || '') + '</textarea></div>' +
        '<div class="form-check mt-2"><input class="form-check-input" type="checkbox" id="em_is_emergency" ' + (d.is_emergency_contact ? 'checked' : '') + '>' +
        '<label class="form-check-label" for="em_is_emergency" style="font-size:0.85rem;font-weight:600;">Emergency Contact</label></div>';
    document.getElementById('mDetails').innerHTML = html;
}

function selOpt(val, current) {
    const v = (current == null ? '' : String(current)).toLowerCase();
    const s = (val.toLowerCase() === v) ? ' selected' : '';
    return '<option value="' + val + '"' + s + '>' + val + '</option>';
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('mEditBtn').classList.toggle('d-none', on);
    document.getElementById('mDeleteBtn').classList.toggle('d-none', on);
    document.getElementById('mSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('mCancelBtn').classList.toggle('d-none', !on);
}

function deleteMemberRow(rowEl) {
    if (!rowEl) return;
    const famId = rowEl.dataset.famId;
    const name = rowEl.dataset.name || 'this member';
    confirmAndDeleteMember(famId, name, false);
}

function confirmAndDeleteMember(famId, memberName, closeModal) {
    showUiConfirm({
        title: 'Confirm Delete Member',
        message: 'Are you sure you want to delete "' + memberName + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'trash',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(famId), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(res => res.json())
                .then(j => {
                    if (j.error) throw new Error(j.error);
                    const tr = document.querySelector('tr.fam-row[data-fam-id="' + famId + '"]');
                    if (tr) tr.remove();
                    applyFamFilters();
                    if (closeModal) {
                        bootstrap.Modal.getOrCreateInstance(document.getElementById('memberModal')).hide();
                    }
                    Swal.fire({ icon: 'success', title: 'Deleted!', timer: 1200, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('mEditBtn').addEventListener('click', function () {
        if (!currentMember) return;
        renderEditMode(currentMember);
        toggleEditUI(true);
    });

    document.getElementById('mCancelBtn').addEventListener('click', function () {
        if (!currentMember) return;
        renderViewMode(currentMember);
        toggleEditUI(false);
    });

    document.getElementById('mSaveBtn').addEventListener('click', function () {
        if (!currentMember) return;

        const payload = {
            family_id: parseInt(currentMember.family_id, 10),
            relationship: document.getElementById('em_relationship').value.trim(),
            full_name: document.getElementById('em_full_name').value.trim(),
            date_of_birth: document.getElementById('em_date_of_birth').value || null,
            life_status: document.getElementById('em_life_status').value,
            phone_number: document.getElementById('em_phone_number').value.trim() || null,
            social_contact: document.getElementById('em_social_contact').value.trim() || null,
            current_address: document.getElementById('em_current_address').value.trim() || null,
            is_emergency_contact: document.getElementById('em_is_emergency').checked
        };

        if (!payload.relationship || !payload.full_name) {
            Swal.fire('Missing fields', 'Relationship and Full Name are required.', 'warning');
            return;
        }
        if (payload.phone_number && !/^[0-9+\-\s()]{7,20}$/.test(payload.phone_number)) {
            Swal.fire('Invalid Phone', 'Please enter a valid phone number (7–20 digits/symbols).', 'warning');
            return;
        }

        showUiConfirm({
            title: 'Confirm Update Member',
            message: "Are you sure you want to update this family member's information?",
            confirmText: 'Yes, Update',
            iconType: 'save',
            danger: false,
            onConfirm: function () {
                saveMemberChanges(payload);
            }
        });
    });

    document.getElementById('mDeleteBtn').addEventListener('click', function () {
        if (!currentMember) return;
        confirmAndDeleteMember(currentMember.family_id, currentMember.full_name, true);
    });
});

function saveMemberChanges(payload) {
    const btn = document.getElementById('mSaveBtn');
    btn.disabled = true;
    btn.innerHTML = '<span class="spinner-border spinner-border-sm me-1"></span>Updating…';

    fetch(window.location.pathname + '?saveId=1', {
        method: 'POST',
        credentials: 'same-origin',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(payload)
    })
        .then(r => r.json().then(j => ({ ok: r.ok, j })))
        .then(({ ok, j }) => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Update';
            if (!ok || j.error) throw new Error(j.error || 'Save failed');

            currentMember = Object.assign({}, currentMember, payload);
            currentMember.updated_at = '/Date(' + Date.now() + ')/';
            renderViewMode(currentMember);
            document.getElementById('mTitle').textContent = payload.full_name + ' — Details';
            document.getElementById('mAvatarName').textContent = payload.full_name;
            document.getElementById('mAvatarRel').textContent = payload.relationship;
            toggleEditUI(false);

            const tr = document.querySelector('tr.fam-row[data-fam-id="' + currentMember.family_id + '"]');
            if (tr) {
                tr.dataset.rel = payload.relationship;
                tr.dataset.name = payload.full_name;
                tr.dataset.phone = payload.phone_number || '';
                tr.dataset.social = payload.social_contact || '';
                tr.dataset.status = payload.life_status;
                tr.dataset.emergency = payload.is_emergency_contact ? 'yes' : 'no';

                const relPill = tr.querySelector('.fam-rel-pill');
                const nameCell = tr.querySelector('.fam-name-cell');
                const dobCell = tr.querySelector('.fam-dob-cell');
                const phoneCell = tr.querySelector('.fam-phone-cell');
                const socialCell = tr.querySelector('.fam-social-cell');
                const statusCell = tr.querySelector('.fam-status-cell');
                const emCell = tr.querySelector('.fam-em-cell');

                if (relPill) relPill.textContent = payload.relationship;
                if (nameCell) nameCell.textContent = payload.full_name;
                if (dobCell) dobCell.textContent = payload.date_of_birth ? fmtDisplayDob(payload.date_of_birth) : 'N/A';
                if (phoneCell) {
                    phoneCell.innerHTML = payload.phone_number
                        ? '<a href="tel:' + escapeHtml(payload.phone_number) + '" class="text-decoration-none" onclick="event.stopPropagation();"><i class="bi bi-telephone-fill me-1 text-success"></i>' + escapeHtml(payload.phone_number) + '</a>'
                        : '<span class="text-muted">—</span>';
                }
                if (socialCell) {
                    socialCell.innerHTML = payload.social_contact
                        ? '<span class="text-primary"><i class="bi bi-chat-dots-fill me-1"></i>' + escapeHtml(payload.social_contact) + '</span>'
                        : '<span class="text-muted">—</span>';
                }
                if (statusCell) {
                    statusCell.innerHTML = '<span class="' + (payload.life_status === 'Alive' ? 'badge-status-alive' : 'badge-status-deceased') + '">' + escapeHtml(payload.life_status) + '</span>';
                }
                if (emCell) {
                    emCell.innerHTML = '<span class="' + (payload.is_emergency_contact ? 'badge-emergency' : 'badge-normal') + '">' + (payload.is_emergency_contact ? 'Yes' : 'No') + '</span>';
                }
            }

            applyFamFilters();
            Swal.fire({ icon: 'success', title: 'Updated!', timer: 1200, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Update';
            Swal.fire('Error', err.message, 'error');
        });
}

function toInputDate(v) {
    if (!v) return '';
    let d;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else { d = new Date(v); }
    if (!d || isNaN(d.getTime())) return '';
    return d.getFullYear() + '-' + String(d.getMonth() + 1).padStart(2, '0') + '-' + String(d.getDate()).padStart(2, '0');
}

function fmtDisplayDob(v) {
    const d = new Date(v);
    if (isNaN(d.getTime())) return 'N/A';
    const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return String(d.getDate()).padStart(2, '0') + ' ' + months[d.getMonth()] + ' ' + d.getFullYear();
}

function fmtDate(v) {
    if (v == null || v === '') return '—';
    let d = null;
    if (typeof v === 'string') {
        const m = v.match(/\/Date\((-?\d+)(?:[+-]\d{4})?\)\//);
        d = m ? new Date(parseInt(m[1], 10)) : new Date(v);
    } else { d = new Date(v); }
    if (!d || isNaN(d.getTime())) return String(v);
    return String(d.getDate()).padStart(2, '0') + '/' + String(d.getMonth() + 1).padStart(2, '0') + '/' + d.getFullYear();
}

function escapeHtml(s) {
    return String(s == null ? '' : s)
        .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
}
</script>
</asp:Content>