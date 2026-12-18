<%@ Page Title="My Skills" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MySkills.aspx.cs" Inherits="BophaKhmer.MySkills" %>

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

        .skills-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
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

        .filter-grid { display: grid; grid-template-columns: 1.6fr 1fr 1fr; gap: 12px; }
        .filter-label-pill {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700; margin-bottom: 6px;
        }
        .filter-input, .filter-select {
            width: 100%; height: 40px; border: 1.5px solid #cbd5e1;
            border-radius: 10px; padding: 0 12px; font-size: 0.85rem; color: #0f172a; background-color: #fff;
        }
        .filter-input:focus, .filter-select:focus {
            outline: none; border-color: #2563eb; box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.14);
        }
        .search-wrap { position: relative; }
        .search-wrap i { position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b; }
        .search-wrap .filter-input { padding-left: 34px; }

        /* Skills Container Card */
        .directory-body-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            padding: 20px;
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow-y: auto;
        }
        .directory-body-card::-webkit-scrollbar { width: 6px; }
        .directory-body-card::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .skills-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(290px, 1fr)); gap: 16px; }
        .skill-item {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 16px;
            padding: 18px;
            display: flex; flex-direction: column; gap: 10px;
            transition: 0.2s; cursor: pointer;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.03);
        }
        .skill-item:hover { border-color: #3b82f6; box-shadow: 0 8px 20px rgba(37, 99, 235, 0.10); transform: translateY(-2px); }

        .skill-header { display: flex; justify-content: space-between; align-items: center; gap: 8px; }
        .skill-name { font-weight: 800; color: #0f172a; font-size: 1.04rem; }
        .skill-years {
            font-size: 0.75rem; font-weight: 700; color: #1d4ed8;
            background: #dbeafe; padding: 3px 10px; border-radius: 999px;
        }
        .skill-level { font-size: 0.8rem; font-weight: 700; color: #2563eb; }

        .progress { height: 8px; border-radius: 999px; background: #e2e8f0; overflow: hidden; }
        .progress-bar { background: linear-gradient(90deg, #3b82f6, #1d4ed8); height: 100%; }

        .cert-badge {
            display: inline-flex; align-items: center; gap: 5px;
            background: #fef3c7; color: #b45309; border: 1px solid #fcd34d;
            padding: 4px 10px; border-radius: 8px; font-size: 0.74rem; font-weight: 700; width: fit-content;
        }

        /* Sample UI 2: Action Buttons */
        .skill-actions {
            display: flex; gap: 8px; margin-top: auto; padding-top: 10px;
            border-top: 1px dashed #e2e8f0;
        }
        .btn-ui-edit {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #eff6ff; border: 1px solid #93c5fd; color: #2563eb;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-edit:hover { background: #2563eb; color: #fff; border-color: #2563eb; }

        .btn-ui-delete {
            display: inline-flex; align-items: center; gap: 5px;
            padding: 5px 12px; border-radius: 9px;
            background: #fef2f2; border: 1px solid #fecaca; color: #ef4444;
            font-weight: 700; font-size: 0.78rem; transition: 0.15s; cursor: pointer;
        }
        .btn-ui-delete:hover { background: #ef4444; color: #fff; border-color: #ef4444; }

        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b; padding: 30px;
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
            box-shadow: 0 20px 50px rgba(15, 23, 42, 0.25);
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
        .form-control, .form-select { border: 1.5px solid #bfdbfe; border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; color: #0f172a; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); }

        /* View / Edit modal */
        #skillModal .modal-content { border-radius: 22px; border: 2px solid #93c5fd; overflow: hidden; box-shadow: 0 20px 60px rgba(11,26,74,0.28); }
        #skillModal .modal-header { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-bottom: none; }
        #skillModal .modal-header .btn-close { filter: invert(1) brightness(2); }
        #skillModal .modal-body { padding: 0; display: flex; flex-wrap: wrap; }
        .s-avatar {
            flex: 0 0 220px; background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%);
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 28px 20px; color: #fff; text-align: center;
        }
        .s-avatar .avatar-circle {
            width: 90px; height: 90px; border-radius: 50%;
            background: rgba(255,255,255,0.15); border: 3px solid rgba(255,255,255,0.4);
            display: flex; align-items: center; justify-content: center; margin-bottom: 14px;
        }
        .s-avatar .avatar-circle i { font-size: 2.6rem; color: #fff; }
        .s-avatar .sname { font-weight: 800; font-size: 1.05rem; margin: 0; word-break: break-word; }
        .s-avatar .slevel { font-size: 0.78rem; opacity: 0.9; margin-top: 4px; }
        .s-details { flex: 1 1 340px; padding: 22px; background: #f8fafc; max-height: 60vh; overflow-y: auto; }
        .s-details h6 { color: #1d4ed8; font-weight: 800; font-size: 1rem; margin-bottom: 14px; padding-bottom: 8px; border-bottom: 2px solid #bfdbfe; }
        .s-row { display: flex; justify-content: space-between; padding: 8px 0; border-bottom: 1px dashed #e2e8f0; font-size: 0.85rem; }
        .s-row:last-child { border-bottom: none; }
        .s-row .lbl { color: #64748b; font-weight: 600; text-transform: uppercase; font-size: 0.7rem; }
        .s-row .val { color: #0f172a; font-weight: 600; text-align: right; word-break: break-word; max-width: 60%; }
        .s-cert-preview { margin-top: 12px; padding: 8px; background: #fff; border: 1px solid #bfdbfe; border-radius: 10px; text-align: center; }
        .s-cert-preview img { max-width: 100%; max-height: 220px; border-radius: 8px; cursor: pointer; }
        .s-footer { padding: 14px 22px; background: #fff; border-top: 1px solid #e2e8f0; display: flex; gap: 10px; justify-content: flex-end; flex-wrap: wrap; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
            .filter-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="skills-layout">

            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Skills &amp; Certifications</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ជំនាញ និងវិញ្ញាបនបត្ររបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#addSkillModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Skill
                </button>
            </div>

            <!-- Sample UI 2: Filter Card -->
            <div class="directory-filter-card">
                <div class="filter-top-row">
                    <span class="directory-pill">
                        <i class="bi bi-award-fill"></i> Skills Directory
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
                            <input type="text" id="skillSearchInput" class="filter-input" placeholder="Skill name, certificate..." />
                        </div>
                    </div>
                    <div>
                        <span class="filter-label-pill">Proficiency</span>
                        <select id="skillLevelFilter" class="filter-select">
                            <option value="">All Levels</option>
                            <option value="Beginner">Beginner</option>
                            <option value="Intermediate">Intermediate</option>
                            <option value="Advanced">Advanced</option>
                            <option value="Expert">Expert</option>
                        </select>
                    </div>
                    <div>
                        <span class="filter-label-pill">Sort By</span>
                        <select id="skillSortBy" class="filter-select">
                            <option value="exp">Experience (High → Low)</option>
                            <option value="az">Skill Name (A → Z)</option>
                            <option value="za">Skill Name (Z → A)</option>
                        </select>
                    </div>
                </div>
            </div>

            <!-- Skills Grid Card -->
            <div class="directory-body-card">
                <asp:Repeater ID="rptSkills" runat="server">
                    <HeaderTemplate>
                        <div class="skills-grid" id="skillsGrid">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="skill-item"
                             data-skill-id='<%# Eval("skill_id") %>'
                             data-name='<%# HttpUtility.HtmlAttributeEncode(Eval("skill_name").ToString()) %>'
                             data-level='<%# HttpUtility.HtmlAttributeEncode(Eval("proficiency_level").ToString()) %>'
                             data-cert='<%# HttpUtility.HtmlAttributeEncode(Eval("certificate_name") != DBNull.Value ? Eval("certificate_name").ToString() : "") %>'
                             data-years='<%# Eval("years_of_experience") != DBNull.Value ? Eval("years_of_experience") : "0" %>'
                             onclick="openSkill(this, false);">
                            <div class="skill-header">
                                <div class="skill-name"><%# Eval("skill_name") %></div>
                                <div class="skill-years"><%# Eval("years_of_experience") != DBNull.Value ? Eval("years_of_experience") + " yrs" : "0 yrs" %></div>
                            </div>
                            <div class="skill-level">Proficiency: <%# Eval("proficiency_level") %></div>

                            <div class="progress">
                                <div class="progress-bar" data-width='<%# GetProficiencyPercent(Eval("proficiency_level")) %>'></div>
                            </div>

                            <%# Eval("certificate_name") != DBNull.Value && !string.IsNullOrEmpty(Eval("certificate_name").ToString())
                                ? "<div class='cert-badge'><i class='bi bi-patch-check-fill'></i>" + HttpUtility.HtmlEncode(Eval("certificate_name").ToString()) + "</div>"
                                : "" %>

                            <div class="skill-actions" onclick="event.stopPropagation();">
                                <button type="button" class="btn-ui-edit" onclick="openSkill(this.closest('.skill-item'), true)">
                                    <i class="bi bi-pencil-square"></i> Edit
                                </button>
                                <button type="button" class="btn-ui-delete" onclick="deleteSkillCard(this.closest('.skill-item'))">
                                    <i class="bi bi-trash"></i> Delete
                                </button>
                            </div>
                        </div>
                    </ItemTemplate>
                    <FooterTemplate>
                        </div>
                    </FooterTemplate>
                </asp:Repeater>

                <!-- Empty State -->
                <asp:Panel ID="pnlEmptyState" runat="server" Visible="false" CssClass="empty-state">
                    <div class="empty-icon"><i class="bi bi-award"></i></div>
                    <h4 style="color:#0f172a; font-weight:800;">No Skills Found</h4>
                    <p class="khmer-text mb-0">មិនមានកំណត់ត្រាជំនាញ ឬវិញ្ញាបនបត្រសម្រាប់បុគ្គលិកនេះទេ។ សូមចុច Add Skill ដើម្បីបន្ថែម។</p>
                </asp:Panel>
            </div>
        </div>
    </div>

    <!-- ADD SKILL MODAL -->
    <div class="modal fade" id="addSkillModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-award-fill me-2"></i>Add Skill</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label">Skill Name <span class="text-danger">*</span></label>
                        <asp:TextBox ID="txtSkillName" runat="server" CssClass="form-control" placeholder="e.g. C#, Project Management"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Proficiency Level <span class="text-danger">*</span></label>
                        <asp:DropDownList ID="ddlProficiency" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Select Proficiency</asp:ListItem>
                            <asp:ListItem>Beginner</asp:ListItem>
                            <asp:ListItem>Intermediate</asp:ListItem>
                            <asp:ListItem>Advanced</asp:ListItem>
                            <asp:ListItem>Expert</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Years of Experience</label>
                        <asp:TextBox ID="txtYears" runat="server" CssClass="form-control" TextMode="Number" placeholder="e.g. 3"></asp:TextBox>
                    </div>

                    <hr style="border-color:#dbeafe;" />
                    <p class="mb-2" style="font-size:0.78rem;font-weight:700;color:#1d4ed8;text-transform:uppercase;">Certificate (Optional)</p>
                    <div class="mb-3">
                        <label class="form-label">Certificate Name</label>
                        <asp:TextBox ID="txtCertificateName" runat="server" CssClass="form-control" placeholder="e.g. Microsoft Certified: Azure Fundamentals"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Certificate Issued Date</label>
                        <asp:TextBox ID="txtCertificateDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="mb-2">
                        <label class="form-label">Certificate Image (JPG/PNG/GIF/WEBP, max 2MB)</label>
                        <asp:FileUpload ID="fuCertificate" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.gif,.webp" />
                        <div class="text-muted small mt-1">MP3 and MP4 audio/video files are not allowed.</div>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" onclick="validateAndConfirmAddSkill()">Save Skill</button>
                    <asp:Button ID="btnSaveSkill" runat="server" Text="Save Skill" CssClass="d-none" OnClick="btnSaveSkill_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- VIEW / EDIT MODAL -->
    <div class="modal fade" id="skillModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-award me-2"></i><span id="sTitle">Skill Record</span></h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    <div class="s-avatar">
                        <div class="avatar-circle"><i class="bi bi-award-fill"></i></div>
                        <p class="sname" id="sAvatarName">—</p>
                        <div class="slevel" id="sAvatarLevel">—</div>
                    </div>
                    <div class="s-details" id="sDetails">
                        <h6>Skill Details</h6>
                        <div class="text-muted small">Loading…</div>
                    </div>
                </div>
                <div class="s-footer">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn-ui-delete px-3 py-2" id="sDeleteBtn">
                        <i class="bi bi-trash me-1"></i> Delete
                    </button>
                    <button type="button" class="btn-ui-edit px-3 py-2" id="sEditBtn">
                        <i class="bi bi-pencil-square me-1"></i> Edit
                    </button>
                    <button type="button" class="btn-confirm-ok d-none" id="sSaveBtn">
                        <i class="bi bi-check2-circle me-1"></i> Update
                    </button>
                    <button type="button" class="btn-confirm-cancel d-none" id="sCancelBtn">Cancel</button>
                </div>
            </div>
        </div>
    </div>

    <!-- SAMPLE UI 1: REUSABLE CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle" id="uiConfirmIconWrap">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/>
                    </svg>
                </div>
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
const BLOCKED_MEDIA_EXTS = ['.mp3', '.mp4', '.wav', '.ogg', '.avi', '.mov', '.mkv', '.webm', '.m4a', '.aac', '.flac', '.wmv', '.flv'];
const ALLOWED_IMAGE_EXTS = ['.jpg', '.jpeg', '.png', '.gif', '.webp'];

const CONFIRM_ICONS = {
    save: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/></svg>',
    update: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M3 17.25V21h3.75L17.81 9.94l-3.75-3.75L3 17.25zM20.71 7.04a1.003 1.003 0 0 0 0-1.42l-2.34-2.34a1.003 1.003 0 0 0-1.42 0l-1.83 1.83 3.75 3.75 1.84-1.82z"/></svg>',
    delete: '<svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true"><path d="M6 19c0 1.1.9 2 2 2h8c1.1 0 2-.9 2-2V7H6v12zM19 4h-3.5l-1-1h-5l-1 1H5v2h14V4z"/></svg>'
};

let currentSkill = null;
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

function isBlockedMediaFile(file) {
    if (!file) return false;
    const name = (file.name || '').toLowerCase();
    const type = (file.type || '').toLowerCase();
    if (type.startsWith('audio/') || type.startsWith('video/')) return true;
    return BLOCKED_MEDIA_EXTS.some(ext => name.endsWith(ext));
}

function isAllowedImageFile(file) {
    if (!file) return false;
    const name = (file.name || '').toLowerCase();
    return ALLOWED_IMAGE_EXTS.some(ext => name.endsWith(ext));
}

document.addEventListener("DOMContentLoaded", function () {
    document.querySelectorAll('.progress-bar[data-width]').forEach(function (bar) {
        bar.style.width = bar.getAttribute('data-width') + '%';
    });

    document.getElementById('uiConfirmYesBtn').addEventListener('click', function () {
        bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
        if (confirmCallback) {
            const cb = confirmCallback;
            confirmCallback = null;
            cb();
        }
    });

    const fuAdd = document.getElementById('<%= fuCertificate.ClientID %>');
    if (fuAdd) {
        fuAdd.addEventListener('change', function () {
            const file = this.files && this.files[0];
            if (!file) return;
            if (isBlockedMediaFile(file)) {
                this.value = '';
                Swal.fire('Invalid File Type', 'MP3 and MP4 audio/video files cannot be uploaded.', 'error');
                return;
            }
            if (!isAllowedImageFile(file)) {
                this.value = '';
                Swal.fire('Invalid Image', 'Only JPG, JPEG, PNG, GIF, or WEBP images are allowed.', 'warning');
            }
        });
    }

    ['skillSearchInput', 'skillLevelFilter', 'skillSortBy'].forEach(id => {
        const el = document.getElementById(id);
        if (el) {
            el.addEventListener('input', applySkillFilters);
            el.addEventListener('change', applySkillFilters);
        }
    });
});

function applySkillFilters() {
    const grid = document.getElementById('skillsGrid');
    if (!grid) return;

    const q = (document.getElementById('skillSearchInput')?.value || '').trim().toLowerCase();
    const levelVal = document.getElementById('skillLevelFilter')?.value || '';
    const sortVal = document.getElementById('skillSortBy')?.value || 'exp';

    const items = Array.from(grid.querySelectorAll('.skill-item'));
    items.sort((a, b) => {
        const na = (a.dataset.name || '').toLowerCase();
        const nb = (b.dataset.name || '').toLowerCase();
        if (sortVal === 'az') return na.localeCompare(nb);
        if (sortVal === 'za') return nb.localeCompare(na);
        return (parseInt(b.dataset.years || '0', 10)) - (parseInt(a.dataset.years || '0', 10));
    });
    items.forEach(item => grid.appendChild(item));

    items.forEach(item => {
        const name = (item.dataset.name || '').toLowerCase();
        const cert = (item.dataset.cert || '').toLowerCase();
        const level = item.dataset.level || '';
        const matchQ = !q || name.includes(q) || cert.includes(q);
        const matchLevel = !levelVal || level.toLowerCase() === levelVal.toLowerCase();
        item.style.display = (matchQ && matchLevel) ? '' : 'none';
    });
}

function validateAndConfirmAddSkill() {
    const name = document.getElementById('<%= txtSkillName.ClientID %>').value.trim();
    const level = document.getElementById('<%= ddlProficiency.ClientID %>').value;
    const fu = document.getElementById('<%= fuCertificate.ClientID %>');
    const file = fu && fu.files && fu.files[0];

    if (!name || !level) {
        Swal.fire('Missing fields', 'Skill Name and Proficiency Level are required.', 'warning');
        return;
    }
    if (file) {
        if (isBlockedMediaFile(file)) {
            fu.value = '';
            Swal.fire('Invalid File Type', 'MP3 and MP4 audio/video files cannot be uploaded.', 'error');
            return;
        }
        if (!isAllowedImageFile(file)) {
            fu.value = '';
            Swal.fire('Invalid Image', 'Only JPG, JPEG, PNG, GIF, or WEBP images are allowed.', 'warning');
            return;
        }
    }

    showUiConfirm({
        title: 'Confirm Save Skill',
        message: 'Are you sure you want to add "' + name + '" to your skills?',
        confirmText: 'Yes, Save',
        iconType: 'save',
        danger: false,
        onConfirm: function () {
            document.getElementById('<%= btnSaveSkill.ClientID %>').click();
        }
    });
}

function openSkill(el, startInEdit) {
    const skillId = el.getAttribute('data-skill-id');
    if (!skillId) return;

    editing = false;
    document.getElementById('sTitle').textContent = 'Skill Record';
    document.getElementById('sAvatarName').textContent = '—';
    document.getElementById('sAvatarLevel').textContent = '—';
    document.getElementById('sDetails').innerHTML = '<h6>Skill Details</h6><div class="text-muted small">Loading…</div>';
    toggleEditUI(false);

    bootstrap.Modal.getOrCreateInstance(document.getElementById('skillModal')).show();

    fetch(window.location.pathname + '?metaId=' + encodeURIComponent(skillId), { credentials: 'same-origin' })
        .then(r => { if (!r.ok) throw new Error('Failed to load skill details'); return r.json(); })
        .then(data => {
            currentSkill = data;
            renderSkill(data);
            if (startInEdit) {
                renderEditMode(data);
                toggleEditUI(true);
            }
        })
        .catch(err => {
            document.getElementById('sDetails').innerHTML =
                '<div class="text-danger small"><i class="bi bi-exclamation-triangle me-1"></i>' + escapeHtml(err.message) + '</div>';
        });
}

function renderSkill(d) {
    document.getElementById('sTitle').textContent = d.skill_name + ' — Details';
    document.getElementById('sAvatarName').textContent = d.skill_name || '—';
    document.getElementById('sAvatarLevel').textContent = d.proficiency_level || '—';
    renderViewMode(d);
    toggleEditUI(false);
}

function renderViewMode(d) {
    const rows = [
        ['Skill ID', d.skill_id],
        ['Skill Name', d.skill_name],
        ['Proficiency', d.proficiency_level],
        ['Years of Experience', d.years_of_experience != null ? d.years_of_experience + ' yrs' : '—'],
        ['Certificate Name', d.certificate_name || '—'],
        ['Certificate Issued', fmtDate(d.certificate_issued_date)],
        ['Last Updated', fmtDate(d.updated_at)]
    ];
    let html = '<h6><i class="bi bi-info-circle me-1"></i>Skill Details</h6>';
    rows.forEach(([label, value]) => {
        html += '<div class="s-row"><span class="lbl">' + escapeHtml(label) +
            '</span><span class="val">' + escapeHtml(value == null ? '—' : String(value)) + '</span></div>';
    });

    if (d.certificate_image_path) {
        html += '<div class="s-cert-preview">' +
            '<div class="text-muted small mb-1"><i class="bi bi-image me-1"></i>Certificate Image</div>' +
            '<img src="' + escapeHtml(d.certificate_image_path) + '" alt="Certificate" onclick="previewImage(this.src)" />' +
            '</div>';
    } else {
        html += '<div class="s-cert-preview text-muted small"><i class="bi bi-image me-1"></i>No certificate image uploaded</div>';
    }

    document.getElementById('sDetails').innerHTML = html;
}

function renderEditMode(d) {
    const levels = ['Beginner', 'Intermediate', 'Advanced', 'Expert'];
    let levelOpts = levels.map(lv =>
        '<option value="' + lv + '"' + ((d.proficiency_level || '').toLowerCase() === lv.toLowerCase() ? ' selected' : '') + '>' + lv + '</option>'
    ).join('');

    const html =
        '<h6><i class="bi bi-pencil-square me-1"></i>Edit Skill</h6>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Skill Name</label>' +
        '<input class="form-control form-control-sm" id="es_skill_name" value="' + escapeHtml(d.skill_name || '') + '"></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Proficiency Level</label>' +
        '<select class="form-select form-select-sm" id="es_proficiency_level">' + levelOpts + '</select></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Years of Experience</label>' +
        '<input type="number" class="form-control form-control-sm" id="es_years_of_experience" value="' + (d.years_of_experience != null ? d.years_of_experience : '') + '" min="0" max="70"></div>' +
        '<hr style="border-color:#bfdbfe;margin:12px 0;" />' +
        '<p class="mb-2" style="font-size:0.75rem;font-weight:700;color:#1d4ed8;text-transform:uppercase;">Certificate</p>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Certificate Name</label>' +
        '<input class="form-control form-control-sm" id="es_certificate_name" value="' + escapeHtml(d.certificate_name || '') + '"></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Certificate Issued Date</label>' +
        '<input type="date" class="form-control form-control-sm" id="es_certificate_issued_date" value="' + toInputDate(d.certificate_issued_date) + '"></div>' +
        '<div class="mb-2"><label class="lbl d-block mb-1">Replace Certificate Image</label>' +
        '<input type="file" class="form-control form-control-sm" id="es_certificate_image" accept=".jpg,.jpeg,.png,.gif,.webp">' +
        '<small class="text-muted">MP3 &amp; MP4 are blocked. Leave blank to keep existing image.</small></div>';

    document.getElementById('sDetails').innerHTML = html;

    const esFile = document.getElementById('es_certificate_image');
    if (esFile) {
        esFile.addEventListener('change', function () {
            const file = this.files && this.files[0];
            if (!file) return;
            if (isBlockedMediaFile(file)) {
                this.value = '';
                Swal.fire('Invalid File Type', 'MP3 and MP4 audio/video files cannot be uploaded.', 'error');
                return;
            }
            if (!isAllowedImageFile(file)) {
                this.value = '';
                Swal.fire('Invalid Image', 'Only JPG, JPEG, PNG, GIF, or WEBP images are allowed.', 'warning');
            }
        });
    }
}

function toggleEditUI(on) {
    editing = on;
    document.getElementById('sEditBtn').classList.toggle('d-none', on);
    document.getElementById('sDeleteBtn').classList.toggle('d-none', on);
    document.getElementById('sSaveBtn').classList.toggle('d-none', !on);
    document.getElementById('sCancelBtn').classList.toggle('d-none', !on);
}

function deleteSkillCard(cardEl) {
    if (!cardEl) return;
    const skillId = cardEl.dataset.skillId;
    const skillName = cardEl.dataset.name || 'this skill';
    confirmAndDeleteSkill(skillId, skillName, false);
}

function confirmAndDeleteSkill(skillId, skillName, closeModal) {
    showUiConfirm({
        title: 'Confirm Delete Skill',
        message: 'Are you sure you want to delete "' + skillName + '"? This action cannot be undone.',
        confirmText: 'Yes, Delete',
        iconType: 'delete',
        danger: true,
        onConfirm: function () {
            fetch(window.location.pathname + '?deleteId=' + encodeURIComponent(skillId), {
                method: 'POST',
                credentials: 'same-origin'
            })
                .then(res => res.json())
                .then(j => {
                    if (j.error) throw new Error(j.error);
                    const card = document.querySelector('.skill-item[data-skill-id="' + skillId + '"]');
                    if (card) card.remove();
                    if (closeModal) {
                        bootstrap.Modal.getOrCreateInstance(document.getElementById('skillModal')).hide();
                    }
                    Swal.fire({ icon: 'success', title: 'Deleted', timer: 1200, showConfirmButton: false });
                })
                .catch(err => Swal.fire('Error', err.message, 'error'));
        }
    });
}

document.addEventListener('DOMContentLoaded', function () {
    document.getElementById('sEditBtn').addEventListener('click', function () {
        if (!currentSkill) return;
        renderEditMode(currentSkill);
        toggleEditUI(true);
    });

    document.getElementById('sCancelBtn').addEventListener('click', function () {
        if (!currentSkill) return;
        renderViewMode(currentSkill);
        toggleEditUI(false);
    });

    document.getElementById('sSaveBtn').addEventListener('click', function () {
        if (!currentSkill) return;

        const payload = {
            skill_id: parseInt(currentSkill.skill_id, 10),
            skill_name: document.getElementById('es_skill_name').value.trim(),
            proficiency_level: document.getElementById('es_proficiency_level').value,
            years_of_experience: document.getElementById('es_years_of_experience').value || null,
            certificate_name: document.getElementById('es_certificate_name').value.trim() || null,
            certificate_issued_date: document.getElementById('es_certificate_issued_date').value || null,
            new_certificate_data_url: null
        };

        if (!payload.skill_name || !payload.proficiency_level) {
            Swal.fire('Missing fields', 'Skill Name and Proficiency are required.', 'warning');
            return;
        }

        const fileInput = document.getElementById('es_certificate_image');
        const file = fileInput && fileInput.files && fileInput.files[0];

        if (file) {
            if (isBlockedMediaFile(file)) {
                fileInput.value = '';
                Swal.fire('Invalid File Type', 'MP3 and MP4 audio/video files cannot be uploaded.', 'error');
                return;
            }
            if (!isAllowedImageFile(file)) {
                fileInput.value = '';
                Swal.fire('Invalid Image', 'Only JPG, JPEG, PNG, GIF, or WEBP images are allowed.', 'warning');
                return;
            }
            if (file.size > 2 * 1024 * 1024) {
                Swal.fire('Too large', 'Certificate image must be under 2 MB.', 'warning');
                return;
            }
        }

        showUiConfirm({
            title: 'Confirm Update Skill',
            message: "Are you sure you want to update this skill's information?",
            confirmText: 'Yes, Update',
            iconType: 'update',
            danger: false,
            onConfirm: function () {
                if (file) {
                    const reader = new FileReader();
                    reader.onload = function (ev) {
                        payload.new_certificate_data_url = ev.target.result;
                        saveSkill(payload);
                    };
                    reader.readAsDataURL(file);
                } else {
                    saveSkill(payload);
                }
            }
        });
    });

    document.getElementById('sDeleteBtn').addEventListener('click', function () {
        if (!currentSkill) return;
        confirmAndDeleteSkill(currentSkill.skill_id, currentSkill.skill_name, true);
    });
});

function saveSkill(payload) {
    const btn = document.getElementById('sSaveBtn');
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

            if (j.certificate_image_path) {
                currentSkill.certificate_image_path = j.certificate_image_path;
            }
            currentSkill = Object.assign({}, currentSkill, {
                skill_name: payload.skill_name,
                proficiency_level: payload.proficiency_level,
                years_of_experience: payload.years_of_experience,
                certificate_name: payload.certificate_name,
                certificate_issued_date: payload.certificate_issued_date
            });
            currentSkill.updated_at = '/Date(' + Date.now() + ')/';

            renderViewMode(currentSkill);
            document.getElementById('sTitle').textContent = payload.skill_name + ' — Details';
            document.getElementById('sAvatarName').textContent = payload.skill_name;
            document.getElementById('sAvatarLevel').textContent = payload.proficiency_level;
            toggleEditUI(false);

            const card = document.querySelector('.skill-item[data-skill-id="' + currentSkill.skill_id + '"]');
            if (card) {
                card.dataset.name = payload.skill_name;
                card.dataset.level = payload.proficiency_level;
                card.dataset.years = payload.years_of_experience || '0';
                card.dataset.cert = payload.certificate_name || '';

                const n = card.querySelector('.skill-name');
                const y = card.querySelector('.skill-years');
                const lv = card.querySelector('.skill-level');
                const bar = card.querySelector('.progress-bar');
                if (n) n.textContent = payload.skill_name;
                if (y) y.textContent = (payload.years_of_experience || '0') + ' yrs';
                if (lv) lv.textContent = 'Proficiency: ' + payload.proficiency_level;
                if (bar) {
                    const pct = { 'beginner': 25, 'intermediate': 50, 'advanced': 75, 'expert': 100 }[(payload.proficiency_level || '').toLowerCase()] || 40;
                    bar.style.width = pct + '%';
                }
            }

            Swal.fire({ icon: 'success', title: 'Updated!', timer: 1200, showConfirmButton: false });
        })
        .catch(err => {
            btn.disabled = false;
            btn.innerHTML = '<i class="bi bi-check2-circle me-1"></i> Update';
            Swal.fire('Error', err.message, 'error');
        });
}

function previewImage(url) {
    Swal.fire({ imageUrl: url, imageAlt: 'Certificate', showConfirmButton: false, showCloseButton: true, width: 'auto', padding: '1rem' });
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