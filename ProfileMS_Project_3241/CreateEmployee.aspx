<%@ Page Title="Create Employee" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CreateEmployee.aspx.cs" Inherits="BophaKhmer.CreateEmployee" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --glass-bg: rgba(219, 234, 254, 0.40);
            --glass-border: rgba(147, 197, 253, 0.60);
            --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur: blur(14px);
            --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb; --blue-100: #dbeafe;
        }
        
        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow: hidden;
        }
        
        .form-layout { display: flex; flex-direction: column; height: 100%; min-height: 0; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #4f46e5; 
        }

        .nav-tabs {
            border-bottom: none;
            display: flex;
            flex-wrap: wrap;
            gap: 0;
            flex-shrink: 0;
            margin-bottom: 20px;
            overflow: visible;
            padding: 0;
        }
        .nav-tabs .nav-item {
            flex: 1 1 auto;
        }
        .nav-tabs .nav-link {
            width: 100%;
            text-align: center;
            margin-bottom: 0;
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            color: var(--blue-600);
            font-weight: 600;
            font-size: 0.85rem;
            padding: 8px 14px;
            border-radius: 999px;
            background: rgba(255,255,255,0.6);
            transition: 0.2s;
        }
        .nav-tabs .nav-link.active {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700));
            color: #fff;
            border-color: transparent;
            box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
        }

        .tab-content { flex: 1; min-height: 0; overflow-y: auto; padding-right: 8px; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); }

        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }

        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 10px;
            font-size: 0.85rem;
            padding: 8px 12px;
            background-color: rgba(255,255,255,0.8);
            color: var(--blue-800);
            transition: 0.2s;
        }
        .form-select {
            padding-right: 2.25rem;
            background-position: right 0.75rem center;
            background-size: 16px 12px;
            cursor: pointer;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            background-color: #fff;
        }
        .form-control[readonly] {
            background-color: rgba(226, 232, 240, 0.75);
            cursor: not-allowed;
        }

        .timestamp-badge {
            font-size: 0.68rem;
            font-weight: 600;
            color: var(--blue-700);
            background: rgba(219, 234, 254, 0.9);
            border: 1px solid rgba(147, 197, 253, 0.8);
            border-radius: 999px;
            padding: 2px 8px;
            text-transform: none;
        }

        .dynamic-row { background: rgba(255, 255, 255, 0.6); border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 12px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }
        .btn-add { border: 1.5px dashed var(--blue-500); color: var(--blue-600); border-radius: 999px; font-size: 0.8rem; font-weight: 600; padding: 6px 14px; background: transparent; transition: 0.2s; }
        .btn-add:hover { background: var(--blue-100); color: var(--blue-800); }

        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; }
        .btn-primary { background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, var(--blue-600), var(--blue-800)); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }
                .contract-row-wrap {
            display: flex;
            align-items: stretch;
            gap: 10px;
        }
        .contract-row-wrap .contract-date-input {
            flex: 1 1 auto;
            min-width: 0;
        }
        .contract-year-group {
            display: flex;
            align-items: stretch;
            flex: 0 0 auto;
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 10px;
            background-color: rgba(255, 255, 255, 0.8);
            transition: 0.2s;
            position: relative;
        }
        .contract-year-group:focus-within {
            border-color: var(--blue-500);
            box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15);
            background-color: #fff;
        }
        .contract-year-input {
            width: 96px;
            border: none !important;
            outline: none !important;
            box-shadow: none !important;
            background: transparent !important;
            padding: 8px 10px;
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--blue-800);
            text-align: center;
            border-radius: 8.5px 0 0 8.5px;
        }
        .contract-year-input::placeholder {
            color: #94a3b8;
            font-weight: 500;
        }
        .btn-select-year {
            background: linear-gradient(135deg, var(--blue-500), var(--blue-700));
            border: none;
            border-left: 1.5px solid rgba(147, 197, 253, 0.45);
            color: #fff;
            font-weight: 700;
            font-size: 0.82rem;
            padding: 8px 14px;
            border-radius: 0 8.5px 8.5px 0;
            transition: 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            white-space: nowrap;
        }
        .btn-select-year:hover,
        .btn-select-year:focus,
        .btn-select-year.show {
            background: linear-gradient(135deg, var(--blue-600), var(--blue-800));
            color: #fff;
        }
        .contract-year-menu {
            border: 1.5px solid rgba(147, 197, 253, 0.7);
            border-radius: 12px;
            box-shadow: 0 10px 28px rgba(30, 64, 175, 0.16);
            padding: 6px;
            background: #ffffff;
            min-width: 170px;
        }
        .contract-year-menu .dropdown-item {
            border-radius: 8px;
            font-size: 0.84rem;
            font-weight: 600;
            color: var(--blue-800);
            padding: 7px 12px;
            transition: 0.15s;
        }
        .contract-year-menu .dropdown-item:hover {
            background: var(--blue-100);
            color: var(--blue-700);
        }
        .contract-year-menu .dropdown-item.text-danger:hover {
            background: #fee2e2;
            color: #dc2626 !important;
        }
        @media (max-width: 576px) {
            .contract-row-wrap {
                flex-wrap: wrap;
            }
            .contract-year-group {
                width: 100%;
            }
            .contract-year-input {
                flex: 1 1 auto;
            }
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="form-layout">
            <div class="page-header">
                <div>
                    <h4 class="page-title">Create New Employee</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">បង្កើតព័ត៌មានបុគ្គលិកថ្មី</p>
                </div>
                <a href="EmployeeList.aspx" class="btn btn-light rounded-pill px-3 py-2"><i class="bi bi-arrow-left me-1"></i> Back to List</a>
            </div>

            <div class="glass-card">
                <ul class="nav nav-tabs" id="empTabs" role="tablist">
                    <li class="nav-item"><button class="nav-link active" data-bs-toggle="tab" data-bs-target="#tabPersonal" type="button">Personal</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabFamily" type="button">Family</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabEmployment" type="button">Employment <span class="text-danger">*</span></button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabWork" type="button">Work History</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabEducation" type="button">Education</button></li>
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabSkills" type="button">Skills</button></li>
                </ul>

                <div class="tab-content" id="empTabsContent">
                    <!-- 1. Personal Info -->
                    <div class="tab-pane fade show active" id="tabPersonal">
                        <h5 class="section-title">Personal Information</h5>
                        <div class="row g-3">
                            <div class="col-md-4"><label class="form-label">First Name <span class="text-danger">*</span></label><asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" placeholder="Enter first name"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Last Name <span class="text-danger">*</span></label><asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" placeholder="Enter last name"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Gender</label><asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select"><asp:ListItem Value="">Select Gender</asp:ListItem><asp:ListItem>Male</asp:ListItem><asp:ListItem>Female</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
                            <div class="col-md-4"><label class="form-label">Date of Birth (Must be 18+)</label><asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Nationality</label><asp:TextBox ID="txtNationality" runat="server" CssClass="form-control" placeholder="e.g. Cambodian"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Ethnicity</label><asp:TextBox ID="txtEthnicity" runat="server" CssClass="form-control" placeholder="e.g. Khmer"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Personal Email</label><asp:TextBox ID="txtPersonalEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@gmail.com"></asp:TextBox></div>
                            <div class="col-md-6">
                                <label class="form-label">Work Email (Used for Employee Login) <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtWorkEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="employee@bophakhmer.com"></asp:TextBox>
                            </div>
                            <div class="col-md-6"><label class="form-label">Personal Phone</label><asp:TextBox ID="txtPersonalPhone" runat="server" CssClass="form-control" placeholder="e.g. 0123456789"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Marital Status</label><asp:DropDownList ID="ddlMarital" runat="server" CssClass="form-select"><asp:ListItem Value="">Select Status</asp:ListItem><asp:ListItem>Single</asp:ListItem><asp:ListItem>Married</asp:ListItem><asp:ListItem>Divorced</asp:ListItem><asp:ListItem>Widowed</asp:ListItem></asp:DropDownList></div>
                            <div class="col-md-12"><label class="form-label">Current Address</label><asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Enter full address"></asp:TextBox></div>
                            <div class="col-md-12">
                                <label class="form-label">Profile Picture (Upload or URL — Images Only, No MP3/MP4)</label>
                                <div class="input-group">
                                    <asp:TextBox ID="txtProfilePicUrl" runat="server" CssClass="form-control" placeholder="Paste image URL here..."></asp:TextBox>
                                    <asp:FileUpload ID="fuProfilePic" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.gif,.webp" />
                                    <button type="button" class="btn btn-outline-danger" onclick="confirmClearProfilePicture()" title="Clear Profile Picture"><i class="bi bi-trash"></i></button>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 2. Family Info -->
                    <div class="tab-pane fade" id="tabFamily">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Family Members</h5><button type="button" class="btn-add" onclick="confirmAddFamilyRow()"><i class="bi bi-plus-lg"></i> Add Member</button></div>
                        <div id="familyContainer"></div>
                    </div>

                    <!-- 3. Employment Info -->
                    <div class="tab-pane fade" id="tabEmployment">
                        <div class="d-flex justify-content-between align-items-center mb-3 pb-2" style="border-bottom: 2px solid rgba(147, 197, 253, 0.3);">
                            <h5 class="section-title mb-0 border-0 pb-0">Employment Record</h5>
                            <span id="liveTodayTimestamp" class="timestamp-badge">Today: --</span>
                        </div>
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Position <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" placeholder="e.g. Software Engineer"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Department (Generates Employee ID) <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">Employment Type</label>
                                <asp:DropDownList ID="ddlEmpType" runat="server" CssClass="form-select">
                                    <asp:ListItem>Full-Time</asp:ListItem>
                                    <asp:ListItem>Part-Time</asp:ListItem>
                                    <asp:ListItem>Contract</asp:ListItem>
                                    <asp:ListItem>Internship</asp:ListItem>
                                    <asp:ListItem>Temporary</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Status</label>
                                <asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="form-select">
                                    <asp:ListItem>Active</asp:ListItem>
                                    <asp:ListItem>Inactive</asp:ListItem>
                                    <asp:ListItem>On Leave</asp:ListItem>
                                    <asp:ListItem>Resigned</asp:ListItem>
                                    <asp:ListItem>Terminated</asp:ListItem>
                                </asp:DropDownList>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Start Date (Today) <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>

                            <div class="col-md-4">
                                <label class="form-label">
                                    End Date <span id="endDateAutoBadge" class="timestamp-badge ms-1" style="display:none;">Auto</span>
                                </label>
                                <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                           <div class="col-md-8">
                                <label class="form-label">
                                    Contract End Date &amp; Contract Year <span id="contractReqStar" class="text-danger" style="display:none;">*</span>
                                    <span id="contractEndAutoBadge" class="timestamp-badge ms-1" style="display:none;">Auto</span>
                                </label>
                                <div class="contract-row-wrap">
                                    <asp:TextBox ID="txtContractEnd" runat="server" CssClass="form-control contract-date-input" TextMode="Date"></asp:TextBox>
                                    <div class="contract-year-group">
                                        <input type="number" id="txtContractYears" class="contract-year-input" min="1" max="50" step="1" placeholder="Year" />
                                        <button class="btn-select-year dropdown-toggle" type="button" data-bs-toggle="dropdown" aria-expanded="false">
                                            Select Year
                                        </button>
                                        <ul class="dropdown-menu dropdown-menu-end contract-year-menu">
                                            <li><a class="dropdown-item" href="javascript:void(0)" onclick="confirmApplyContractYear(1)">1 Year (+1 Yr)</a></li>
                                            <li><a class="dropdown-item" href="javascript:void(0)" onclick="confirmApplyContractYear(2)">2 Years (+2 Yrs)</a></li>
                                            <li><a class="dropdown-item" href="javascript:void(0)" onclick="confirmApplyContractYear(3)">3 Years (+3 Yrs)</a></li>
                                            <li><a class="dropdown-item" href="javascript:void(0)" onclick="confirmApplyContractYear(4)">4 Years (+4 Yrs)</a></li>
                                            <li><a class="dropdown-item" href="javascript:void(0)" onclick="confirmApplyContractYear(5)">5 Years (+5 Yrs)</a></li>
                                            <li><hr class="dropdown-divider my-1" /></li>
                                            <li><a class="dropdown-item text-danger" href="javascript:void(0)" onclick="confirmClearContractDates()"><i class="bi bi-x-circle me-1"></i>Clear Dates</a></li>
                                        </ul>
                                    </div>
                                </div>
                                <small class="text-muted" style="font-size:0.72rem;">End Date and Contract End Date stay blank until you select/type a year (1–5) or choose a date manually.</small>
                            </div>

                            <div class="col-md-4"><label class="form-label">Team</label><asp:TextBox ID="txtTeam" runat="server" CssClass="form-control" placeholder="e.g. Alpha Team"></asp:TextBox></div>
                            <div class="col-md-8"><label class="form-label">Work Location</label><asp:TextBox ID="txtWorkLocation" runat="server" CssClass="form-control" placeholder="e.g. Phnom Penh"></asp:TextBox></div>
                        </div>
                    </div>

                    <!-- 4. Work History -->
                    <div class="tab-pane fade" id="tabWork">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Previous Work History</h5><button type="button" class="btn-add" onclick="confirmAddWorkRow()"><i class="bi bi-plus-lg"></i> Add Work</button></div>
                        <div id="workContainer"></div>
                    </div>

                    <!-- 5. Education -->
                    <div class="tab-pane fade" id="tabEducation">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Education History</h5><button type="button" class="btn-add" onclick="confirmAddEduRow()"><i class="bi bi-plus-lg"></i> Add Education</button></div>
                        <div id="eduContainer"></div>
                    </div>

                    <!-- 6. Skills -->
                    <div class="tab-pane fade" id="tabSkills">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Skills &amp; Certifications</h5><button type="button" class="btn-add" onclick="confirmAddSkillRow()"><i class="bi bi-plus-lg"></i> Add Skill</button></div>
                        <div id="skillContainer"></div>
                    </div>
                </div>

                <div class="form-footer d-flex justify-content-end align-items-center">
                    <div>
                        <a href="EmployeeList.aspx" class="btn btn-light me-2">Cancel</a>
                        <asp:Button ID="btnSave" runat="server" Text="Save Employee" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return handleSaveEmployee();" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <asp:HiddenField ID="hfFamilyCount" runat="server" Value="0" />
    <asp:HiddenField ID="hfWorkCount" runat="server" Value="0" />
    <asp:HiddenField ID="hfEduCount" runat="server" Value="0" />
    <asp:HiddenField ID="hfSkillCount" runat="server" Value="0" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
        // @ts-nocheck
        let familyIndex = 0, workIndex = 0, eduIndex = 0, skillIndex = 0;
        let isSaveConfirmed = false;
        let previousEmpType = '';
        let appliedContractYears = '';

        function formatDateYYYYMMDD(dateObj) {
            var yyyy = dateObj.getFullYear();
            var mm = String(dateObj.getMonth() + 1).padStart(2, '0');
            var dd = String(dateObj.getDate()).padStart(2, '0');
            return yyyy + '-' + mm + '-' + dd;
        }

        function formatTimestampNow() {
            var now = new Date();
            var datePart = formatDateYYYYMMDD(now);
            var hh = String(now.getHours()).padStart(2, '0');
            var mi = String(now.getMinutes()).padStart(2, '0');
            var ss = String(now.getSeconds()).padStart(2, '0');
            return datePart + ' ' + hh + ':' + mi + ':' + ss;
        }

        function addYearsToDateStr(dateStr, years) {
            var parts = dateStr.split('-');
            var y = parseInt(parts[0], 10);
            var m = parseInt(parts[1], 10) - 1;
            var d = parseInt(parts[2], 10);
            var targetYear = y + years;
            var result = new Date(targetYear, m, d);
            if (result.getMonth() !== m) {
                result = new Date(targetYear, m + 1, 0);
            }
            return formatDateYYYYMMDD(result);
        }

        function updateLiveTimestamp() {
            var badge = document.getElementById('liveTodayTimestamp');
            if (badge) {
                badge.textContent = 'Today: ' + formatTimestampNow();
            }
        }

        document.addEventListener('DOMContentLoaded', function () {
            // Set max selectable DOB to 18 years ago
            var dobInput = document.getElementById('<%= txtDOB.ClientID %>');
            if (dobInput) {
                var today = new Date();
                var maxDate = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
                dobInput.setAttribute('max', formatDateYYYYMMDD(maxDate));
            }

            // Initialize Start Date to real-time today; leave End Date & Contract End Date blank until Year is selected
            var todayStr = formatDateYYYYMMDD(new Date());
            var startInput = document.getElementById('<%= txtStartDate.ClientID %>');
            var endInput = document.getElementById('<%= txtEndDate.ClientID %>');
            var contractEndInput = document.getElementById('<%= txtContractEnd.ClientID %>');

            if (startInput && !startInput.value) startInput.value = todayStr;

            updateLiveTimestamp();
            setInterval(updateLiveTimestamp, 1000);

            var empTypeSelect = document.getElementById('<%= ddlEmpType.ClientID %>');
            var contractYearsInput = document.getElementById('txtContractYears');

            if (empTypeSelect) {
                previousEmpType = empTypeSelect.value;
                updateContractRequiredStar(empTypeSelect.value === 'Contract');

                empTypeSelect.addEventListener('change', function () {
                    var newType = this.value;
                    var hasContractValues = (endInput && endInput.value) || (contractEndInput && contractEndInput.value) || appliedContractYears;

                    if (previousEmpType === 'Contract' && newType !== 'Contract' && hasContractValues) {
                        var selectEl = this;
                        Swal.fire({
                            icon: 'question',
                            title: 'Update Employment Type?',
                            text: 'Switching away from Contract will clear the auto-calculated End Date and Contract End Date.',
                            showCancelButton: true,
                            confirmButtonText: 'Yes, Update',
                            cancelButtonText: 'Cancel',
                            confirmButtonColor: '#2563eb',
                            heightAuto: false,
                            scrollbarPadding: false
                        }).then(function (res) {
                            if (res.isConfirmed) {
                                previousEmpType = newType;
                                clearContractDates();
                                updateContractRequiredStar(false);
                            } else {
                                selectEl.value = 'Contract';
                            }
                        });
                    } else {
                        previousEmpType = newType;
                        updateContractRequiredStar(newType === 'Contract');
                        if (startInput && !startInput.value) {
                            startInput.value = formatDateYYYYMMDD(new Date());
                        }
                    }
                });
            }

            if (contractYearsInput) {
                contractYearsInput.addEventListener('change', function () {
                    var val = parseInt(this.value, 10);
                    if (!this.value.trim()) return;
                    if (isNaN(val) || val < 1 || val > 50) {
                        this.value = appliedContractYears || '';
                        Swal.fire({
                            icon: 'error',
                            title: 'Invalid Contract Year',
                            text: 'Please select or enter a valid number of years (1 to 50).',
                            heightAuto: false,
                            scrollbarPadding: false
                        });
                        return;
                    }
                    confirmApplyContractYear(val);
                });
            }

            if (startInput) {
                startInput.addEventListener('change', function () {
                    if (appliedContractYears && startInput.value) {
                        var yrs = parseInt(appliedContractYears, 10);
                        if (!isNaN(yrs) && yrs >= 1) {
                            var calcEnd = addYearsToDateStr(startInput.value, yrs);
                            if (endInput) endInput.value = calcEnd;
                            if (contractEndInput) contractEndInput.value = calcEnd;
                        }
                    }
                });
            }

            // If admin picks Contract End Date manually, keep End Date synced to match it
            if (contractEndInput) {
                contractEndInput.addEventListener('change', function () {
                    appliedContractYears = '';
                    if (contractYearsInput) contractYearsInput.value = '';
                    setAutoDateMode(false);
                    if (endInput) {
                        endInput.value = this.value;
                    }
                });
            }

            // Immediately block .mp3, .mp4, and non-image files on selection
            var fileInput = document.getElementById('<%= fuProfilePic.ClientID %>');
            if (fileInput) {
                fileInput.addEventListener('change', function () {
                    validateProfileImageFile(this);
                });
            }
        });

        function updateContractRequiredStar(isContract) {
            var star = document.getElementById('contractReqStar');
            if (star) star.style.display = isContract ? 'inline' : 'none';
        }

        function setAutoDateMode(isAuto) {
            var endInput = document.getElementById('<%= txtEndDate.ClientID %>');
            var endBadge = document.getElementById('endDateAutoBadge');
            var contractBadge = document.getElementById('contractEndAutoBadge');

            if (endInput) {
                if (isAuto) {
                    endInput.setAttribute('readonly', 'readonly');
                } else {
                    endInput.removeAttribute('readonly');
                }
            }
            if (endBadge) endBadge.style.display = isAuto ? 'inline-block' : 'none';
            if (contractBadge) contractBadge.style.display = isAuto ? 'inline-block' : 'none';
        }

        function clearContractDates() {
            appliedContractYears = '';
            var contractYearsInput = document.getElementById('txtContractYears');
            var endInput = document.getElementById('<%= txtEndDate.ClientID %>');
            var contractEndInput = document.getElementById('<%= txtContractEnd.ClientID %>');
            if (contractYearsInput) contractYearsInput.value = '';
            if (endInput) endInput.value = '';
            if (contractEndInput) contractEndInput.value = '';
            setAutoDateMode(false);
        }

        function confirmClearContractDates() {
            var endInput = document.getElementById('<%= txtEndDate.ClientID %>');
            var contractEndInput = document.getElementById('<%= txtContractEnd.ClientID %>');
            if ((!endInput || !endInput.value) && (!contractEndInput || !contractEndInput.value) && !appliedContractYears) {
                return;
            }
            Swal.fire({
                icon: 'warning',
                title: 'Clear Contract & End Dates?',
                text: 'Are you sure you want to clear End Date, Contract End Date, and Contract Year?',
                showCancelButton: true,
                confirmButtonText: 'Yes, Clear',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#ef4444',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) {
                    clearContractDates();
                }
            });
        }

        function confirmApplyContractYear(years) {
            var startInput = document.getElementById('<%= txtStartDate.ClientID %>');
            var baseStart = (startInput && startInput.value) ? startInput.value : formatDateYYYYMMDD(new Date());
            var calcEnd = addYearsToDateStr(baseStart, years);
            var contractYearsInput = document.getElementById('txtContractYears');

            Swal.fire({
                icon: 'question',
                title: 'Update Contract Duration?',
                html: 'Apply <b>' + years + ' Year' + (years > 1 ? 's' : '') + '</b>?<br/>Start Date: <b>' + baseStart + '</b><br/>End Date &amp; Contract End Date will auto-calculate to <b>' + calcEnd + '</b>.',
                showCancelButton: true,
                confirmButtonText: 'Yes, Apply',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#2563eb',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) {
                    applyContractYear(years, baseStart, calcEnd);
                } else if (contractYearsInput) {
                    contractYearsInput.value = appliedContractYears || '';
                }
            });
        }

        function applyContractYear(years, startStr, endStr) {
            appliedContractYears = String(years);
            var contractYearsInput = document.getElementById('txtContractYears');
            var startInput = document.getElementById('<%= txtStartDate.ClientID %>');
            var endInput = document.getElementById('<%= txtEndDate.ClientID %>');
            var contractEndInput = document.getElementById('<%= txtContractEnd.ClientID %>');

            if (contractYearsInput) contractYearsInput.value = years;
            if (startInput) startInput.value = startStr;
            if (endInput) endInput.value = endStr;
            if (contractEndInput) contractEndInput.value = endStr;
            setAutoDateMode(true);
        }

        function confirmClearProfilePicture() {
            var urlInput = document.getElementById('<%= txtProfilePicUrl.ClientID %>');
            var fileInput = document.getElementById('<%= fuProfilePic.ClientID %>');
            if ((!urlInput || !urlInput.value.trim()) && (!fileInput || !fileInput.value)) {
                return;
            }
            Swal.fire({
                icon: 'warning',
                title: 'Remove Profile Picture?',
                text: 'Are you sure you want to clear the selected profile picture?',
                showCancelButton: true,
                confirmButtonText: 'Yes, Clear',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#ef4444',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) {
                    if (urlInput) urlInput.value = '';
                    if (fileInput) fileInput.value = '';
                }
            });
        }

        function validateProfileImageFile(fileInput) {
            if (!fileInput || !fileInput.files || fileInput.files.length === 0) return true;
            var file = fileInput.files[0];
            var fileName = file.name.toLowerCase();
            var allowedExts = ['.jpg', '.jpeg', '.png', '.gif', '.webp'];
            var isAllowed = allowedExts.some(function (ext) { return fileName.endsWith(ext); });

            if (!isAllowed || (file.type && (file.type.startsWith('audio/') || file.type.startsWith('video/')))) {
                fileInput.value = '';
                Swal.fire({
                    icon: 'error',
                    title: 'Invalid File Type',
                    text: 'Only image files (JPG, JPEG, PNG, GIF, WEBP) are allowed. MP3 and MP4 files cannot be uploaded.',
                    heightAuto: false,
                    scrollbarPadding: false
                });
                return false;
            }
            return true;
        }

        function isValidImageUrl(url) {
            if (!url) return true;
            var clean = url.split('?')[0].split('#')[0].toLowerCase().trim();
            var blocked = ['.mp3', '.mp4', '.wav', '.ogg', '.avi', '.mov', '.mkv', '.webm', '.m4a'];
            for (var i = 0; i < blocked.length; i++) {
                if (clean.endsWith(blocked[i])) return false;
            }
            return true;
        }

        function confirmAddAction(sectionTitle, callback) {
            Swal.fire({
                icon: 'question',
                title: 'Add ' + sectionTitle + '?',
                text: 'Do you want to add a new ' + sectionTitle.toLowerCase() + ' entry?',
                showCancelButton: true,
                confirmButtonText: 'Yes, Add',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#2563eb',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) callback();
            });
        }

        function confirmAddFamilyRow() { confirmAddAction('Family Member', addFamilyRow); }
        function confirmAddWorkRow() { confirmAddAction('Work History', addWorkRow); }
        function confirmAddEduRow() { confirmAddAction('Education', addEduRow); }
        function confirmAddSkillRow() { confirmAddAction('Skill', addSkillRow); }

        function addFamilyRow() {
            let html = `
                <div class="dynamic-row" id="fam_${familyIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('fam_${familyIndex}', 'Family Member')"><i class="bi bi-x"></i></button>
                    <div class="row g-2">
                        <div class="col-md-3"><input type="text" name="fam_relationship_${familyIndex}" class="form-control" placeholder="e.g. Father, Mother" /></div>
                        <div class="col-md-3"><input type="text" name="fam_name_${familyIndex}" class="form-control" placeholder="Full Name" /></div>
                        <div class="col-md-2"><input type="date" name="fam_dob_${familyIndex}" class="form-control" /></div>
                        <div class="col-md-2"><select name="fam_status_${familyIndex}" class="form-select"><option value="Alive">Alive</option><option value="Deceased">Deceased</option></select></div>
                        <div class="col-md-2 d-flex align-items-center"><div class="form-check"><input class="form-check-input" type="checkbox" name="fam_emergency_${familyIndex}" value="true" style="border-color:var(--blue-500);" /><label class="form-check-label small" style="font-size:0.7rem;">Emergency</label></div></div>
                        <div class="col-md-12"><input type="text" name="fam_address_${familyIndex}" class="form-control" placeholder="Current Address" /></div>
                    </div>
                </div>`;
            document.getElementById('familyContainer').insertAdjacentHTML('beforeend', html);
            familyIndex++;
            document.getElementById('<%= hfFamilyCount.ClientID %>').value = familyIndex;
        }

        function addWorkRow() {
            let html = `
                <div class="dynamic-row" id="work_${workIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('work_${workIndex}', 'Work History')"><i class="bi bi-x"></i></button>
                    <div class="row g-2">
                        <div class="col-md-4"><input type="text" name="work_org_${workIndex}" class="form-control" placeholder="e.g. Google, ABA Bank" /></div>
                        <div class="col-md-4"><input type="text" name="work_pos_${workIndex}" class="form-control" placeholder="e.g. Manager" /></div>
                        <div class="col-md-2"><input type="date" name="work_start_${workIndex}" class="form-control" /></div>
                        <div class="col-md-2"><input type="date" name="work_end_${workIndex}" class="form-control" /></div>
                        <div class="col-md-12"><input type="text" name="work_reason_${workIndex}" class="form-control" placeholder="e.g. Better opportunity, Relocation" /></div>
                    </div>
                </div>`;
            document.getElementById('workContainer').insertAdjacentHTML('beforeend', html);
            workIndex++;
            document.getElementById('<%= hfWorkCount.ClientID %>').value = workIndex;
        }

        function addEduRow() {
            let html = `
                <div class="dynamic-row" id="edu_${eduIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('edu_${eduIndex}', 'Education')"><i class="bi bi-x"></i></button>
                    <div class="row g-2">
                        <div class="col-md-4"><input type="text" name="edu_school_${eduIndex}" class="form-control" placeholder="e.g. Royal University of Phnom Penh" /></div>
                        <div class="col-md-3"><select name="edu_level_${eduIndex}" class="form-select"><option value="">Level</option><option>High School</option><option>Bachelor's Degree</option><option>Master's Degree</option><option>Doctoral Degree</option></select></div>
                        <div class="col-md-3"><input type="text" name="edu_major_${eduIndex}" class="form-control" placeholder="e.g. Computer Science" /></div>
                        <div class="col-md-2"><input type="date" name="edu_start_${eduIndex}" class="form-control" /></div>
                        <div class="col-md-2"><input type="date" name="edu_end_${eduIndex}" class="form-control" /></div>
                    </div>
                </div>`;
            document.getElementById('eduContainer').insertAdjacentHTML('beforeend', html);
            eduIndex++;
            document.getElementById('<%= hfEduCount.ClientID %>').value = eduIndex;
        }

        function addSkillRow() {
            let html = `
                <div class="dynamic-row" id="skill_${skillIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('skill_${skillIndex}', 'Skill')"><i class="bi bi-x"></i></button>
                    <div class="row g-2">
                        <div class="col-md-4"><input type="text" name="skill_name_${skillIndex}" class="form-control" placeholder="e.g. C#, Project Management" /></div>
                        <div class="col-md-3"><select name="skill_level_${skillIndex}" class="form-select"><option value="">Proficiency</option><option>Beginner</option><option>Intermediate</option><option>Advanced</option><option>Expert</option></select></div>
                        <div class="col-md-3"><input type="number" name="skill_years_${skillIndex}" class="form-control" placeholder="e.g. 3" /></div>
                    </div>
                </div>`;
            document.getElementById('skillContainer').insertAdjacentHTML('beforeend', html);
            skillIndex++;
            document.getElementById('<%= hfSkillCount.ClientID %>').value = skillIndex;
        }

        function removeRow(id, label) {
            Swal.fire({
                icon: 'warning',
                title: 'Delete ' + (label || 'Entry') + '?',
                text: 'Are you sure you want to delete this ' + (label ? label.toLowerCase() : 'entry') + '? This cannot be undone.',
                showCancelButton: true,
                confirmButtonText: 'Yes, Delete',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#ef4444',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) {
                    var el = document.getElementById(id);
                    if (el) el.remove();
                }
            });
        }

        function switchToTab(targetSelector) {
            var tabTrigger = document.querySelector('#empTabs button[data-bs-target="' + targetSelector + '"]');
            if (tabTrigger) bootstrap.Tab.getOrCreateInstance(tabTrigger).show();
        }

        function validateEmployeeForm() {
            var firstName = document.getElementById('<%= txtFirstName.ClientID %>').value.trim();
            var lastName = document.getElementById('<%= txtLastName.ClientID %>').value.trim();
            var workEmail = document.getElementById('<%= txtWorkEmail.ClientID %>').value.trim();
            var dob = document.getElementById('<%= txtDOB.ClientID %>').value;
            var picUrl = document.getElementById('<%= txtProfilePicUrl.ClientID %>').value.trim();
            var fileInput = document.getElementById('<%= fuProfilePic.ClientID %>');
            var dept = document.getElementById('<%= ddlDept.ClientID %>').value;
            var pos = document.getElementById('<%= txtPosition.ClientID %>').value.trim();
            var empType = document.getElementById('<%= ddlEmpType.ClientID %>').value;
            var start = document.getElementById('<%= txtStartDate.ClientID %>').value;
            var end = document.getElementById('<%= txtEndDate.ClientID %>').value;
            var contractEnd = document.getElementById('<%= txtContractEnd.ClientID %>').value;

            if (!firstName || !lastName) {
                switchToTab('#tabPersonal');
                Swal.fire({ icon: 'error', title: 'Required Fields', text: 'First Name and Last Name are required.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (!workEmail) {
                switchToTab('#tabPersonal');
                Swal.fire({ icon: 'warning', title: 'Work Email Required', text: 'Work Email (Used for Employee Login) is required.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(workEmail)) {
                switchToTab('#tabPersonal');
                Swal.fire({ icon: 'error', title: 'Invalid Work Email', text: 'Please enter a valid Work Email address.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (dob) {
                var parts = dob.split('-');
                var dobDate = new Date(parseInt(parts[0], 10), parseInt(parts[1], 10) - 1, parseInt(parts[2], 10));
                var today = new Date();
                var minAllowed = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
                if (isNaN(dobDate.getTime()) || dobDate > minAllowed) {
                    switchToTab('#tabPersonal');
                    Swal.fire({ icon: 'error', title: 'Invalid Date of Birth', text: 'Employee must be at least 18 years old.', heightAuto: false, scrollbarPadding: false });
                    return false;
                }
            }

            if (!validateProfileImageFile(fileInput)) {
                switchToTab('#tabPersonal');
                return false;
            }

            if (picUrl && !isValidImageUrl(picUrl)) {
                switchToTab('#tabPersonal');
                Swal.fire({ icon: 'error', title: 'Invalid Profile Picture URL', text: 'Profile picture URL cannot point to an MP3, MP4, or audio/video file.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (!pos) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'warning', title: 'Position Required', text: 'Please enter a Position in the Employment tab.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (!dept) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'warning', title: 'Department Required', text: 'Please assign a Department in the Employment tab to generate the Employee ID.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (!start) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'warning', title: 'Start Date Required', text: 'Please select a valid Start Date in the Employment tab.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (empType === 'Contract' && !end && !contractEnd) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'warning', title: 'Contract Year / Date Required', text: 'Please select or type a Contract Year (1–5) or choose a Contract End Date.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (start && end && new Date(start) > new Date(end)) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'error', title: 'Invalid Dates', text: 'Employment End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (start && contractEnd && new Date(start) > new Date(contractEnd)) {
                switchToTab('#tabEmployment');
                Swal.fire({ icon: 'error', title: 'Invalid Contract End Date', text: 'Contract End Date cannot be earlier than Start Date.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            return true;
        }

        function handleSaveEmployee() {
            if (isSaveConfirmed) {
                isSaveConfirmed = false;
                return true;
            }

            if (!validateEmployeeForm()) {
                return false;
            }

            Swal.fire({
                icon: 'question',
                title: 'Confirm Save Employee',
                html: 'Are you sure you want to create and save this employee across <b>Personal, Family, Employment, Work History, Education, and Skills</b>?',
                showCancelButton: true,
                confirmButtonText: 'Yes, Save Employee',
                cancelButtonText: 'Cancel',
                confirmButtonColor: '#2563eb',
                heightAuto: false,
                scrollbarPadding: false
            }).then(function (result) {
                if (result.isConfirmed) {
                    isSaveConfirmed = true;
                    document.getElementById('<%= btnSave.ClientID %>').click();
                }
            });

    return false;
}
</script>
</asp:Content>