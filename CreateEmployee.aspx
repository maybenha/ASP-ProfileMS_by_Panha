<%@ Page Title="Create Employee" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="CreateEmployee.aspx.cs" Inherits="BophaKhmer.CreateEmployee" %>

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
        
        .form-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #4f46e5; 
        }

        .nav-tabs { border-bottom: none; gap: 8px; flex-shrink: 0; margin-bottom: 20px; overflow-x: auto; white-space: nowrap; }
        .nav-tabs .nav-link {
            border: 1.5px solid rgba(147, 197, 253, 0.5); color: var(--blue-600); font-weight: 600; font-size: 0.85rem;
            padding: 8px 16px; border-radius: 999px; background: rgba(255,255,255,0.6); transition: 0.2s;
        }
        .nav-tabs .nav-link.active { background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-color: transparent; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); }

        .tab-content { flex: 1; min-height: 0; overflow-y: auto; padding-right: 8px; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); }

        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }

        .dynamic-row { background: rgba(255, 255, 255, 0.6); border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 12px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }
        .btn-add { border: 1.5px dashed var(--blue-500); color: var(--blue-600); border-radius: 999px; font-size: 0.8rem; font-weight: 600; padding: 6px 14px; background: transparent; transition: 0.2s; }
        .btn-add:hover { background: var(--blue-100); color: var(--blue-800); }

        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; }
        .btn-primary { background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, var(--blue-600), var(--blue-800)); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }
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
                    <li class="nav-item"><button class="nav-link" data-bs-toggle="tab" data-bs-target="#tabEmployment" type="button">Employment</button></li>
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
                            <div class="col-md-4"><label class="form-label">Date of Birth</label><asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Nationality</label><asp:TextBox ID="txtNationality" runat="server" CssClass="form-control" placeholder="e.g. Cambodian"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Ethnicity</label><asp:TextBox ID="txtEthnicity" runat="server" CssClass="form-control" placeholder="e.g. Khmer"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Personal Email</label><asp:TextBox ID="txtPersonalEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@gmail.com"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Work Email</label><asp:TextBox ID="txtWorkEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="you@company.com"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Personal Phone</label><asp:TextBox ID="txtPersonalPhone" runat="server" CssClass="form-control" placeholder="e.g. 0123456789"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Marital Status</label><asp:DropDownList ID="ddlMarital" runat="server" CssClass="form-select"><asp:ListItem Value="">Select Status</asp:ListItem><asp:ListItem>Single</asp:ListItem><asp:ListItem>Married</asp:ListItem><asp:ListItem>Divorced</asp:ListItem><asp:ListItem>Widowed</asp:ListItem></asp:DropDownList></div>
                            <div class="col-md-12"><label class="form-label">Current Address</label><asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2" placeholder="Enter full address"></asp:TextBox></div>
                            <div class="col-md-12"><label class="form-label">Profile Picture (Upload or URL)</label><div class="input-group"><asp:TextBox ID="txtProfilePicUrl" runat="server" CssClass="form-control" placeholder="Paste image URL here..."></asp:TextBox><asp:FileUpload ID="fuProfilePic" runat="server" CssClass="form-control" /></div></div>
                        </div>
                    </div>

                    <!-- 2. Family Info -->
                    <div class="tab-pane fade" id="tabFamily">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Family Members</h5><button type="button" class="btn-add" onclick="addFamilyRow()"><i class="bi bi-plus-lg"></i> Add Member</button></div>
                        <div id="familyContainer"></div>
                    </div>

                    <!-- 3. Employment Info -->
                    <div class="tab-pane fade" id="tabEmployment">
                        <h5 class="section-title">Employment Record</h5>
                        <div class="row g-3">
                            <div class="col-md-6"><label class="form-label">Position <span class="text-danger">*</span></label><asp:TextBox ID="txtPosition" runat="server" CssClass="form-control" placeholder="e.g. Software Engineer"></asp:TextBox></div>
                            <div class="col-md-6"><label class="form-label">Department <span class="text-danger">*</span></label><asp:DropDownList ID="ddlDept" runat="server" CssClass="form-select"></asp:DropDownList></div>
                            <div class="col-md-4"><label class="form-label">Employment Type</label><asp:DropDownList ID="ddlEmpType" runat="server" CssClass="form-select"><asp:ListItem>Full-Time</asp:ListItem><asp:ListItem>Part-Time</asp:ListItem><asp:ListItem>Contract</asp:ListItem><asp:ListItem>Internship</asp:ListItem><asp:ListItem>Temporary</asp:ListItem></asp:DropDownList></div>
                            <div class="col-md-4"><label class="form-label">Status</label><asp:DropDownList ID="ddlEmpStatus" runat="server" CssClass="form-select"><asp:ListItem>Active</asp:ListItem><asp:ListItem>Inactive</asp:ListItem><asp:ListItem>On Leave</asp:ListItem><asp:ListItem>Resigned</asp:ListItem><asp:ListItem>Terminated</asp:ListItem></asp:DropDownList></div>
                            <div class="col-md-4"><label class="form-label">Start Date <span class="text-danger">*</span></label><asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">End Date</label><asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Contract End Date</label><asp:TextBox ID="txtContractEnd" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                            <div class="col-md-4"><label class="form-label">Team</label><asp:TextBox ID="txtTeam" runat="server" CssClass="form-control" placeholder="e.g. Alpha Team"></asp:TextBox></div>
                            <div class="col-md-12"><label class="form-label">Work Location</label><asp:TextBox ID="txtWorkLocation" runat="server" CssClass="form-control" placeholder="e.g. Phnom Penh"></asp:TextBox></div>
                        </div>
                    </div>

                    <!-- 4. Work History -->
                    <div class="tab-pane fade" id="tabWork">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Previous Work History</h5><button type="button" class="btn-add" onclick="addWorkRow()"><i class="bi bi-plus-lg"></i> Add Work</button></div>
                        <div id="workContainer"></div>
                    </div>

                    <!-- 5. Education -->
                    <div class="tab-pane fade" id="tabEducation">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Education History</h5><button type="button" class="btn-add" onclick="addEduRow()"><i class="bi bi-plus-lg"></i> Add Education</button></div>
                        <div id="eduContainer"></div>
                    </div>

                    <!-- 6. Skills -->
                    <div class="tab-pane fade" id="tabSkills">
                        <div class="d-flex justify-content-between align-items-center mb-3"><h5 class="section-title mb-0 border-0">Skills & Certifications</h5><button type="button" class="btn-add" onclick="addSkillRow()"><i class="bi bi-plus-lg"></i> Add Skill</button></div>
                        <div id="skillContainer"></div>
                    </div>
                </div>

                <div class="form-footer d-flex justify-content-end align-items-center">
                    <div>
                        <a href="EmployeeList.aspx" class="btn btn-light me-2">Cancel</a>
                        <asp:Button ID="btnSave" runat="server" Text="Save Employee" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return validateDates();" />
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

        function addFamilyRow() {
            let html = `
                <div class="dynamic-row" id="fam_${familyIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('fam_${familyIndex}')"><i class="bi bi-x"></i></button>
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
                    <button type="button" class="btn-remove" onclick="removeRow('work_${workIndex}')"><i class="bi bi-x"></i></button>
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
                    <button type="button" class="btn-remove" onclick="removeRow('edu_${eduIndex}')"><i class="bi bi-x"></i></button>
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
                    <button type="button" class="btn-remove" onclick="removeRow('skill_${skillIndex}')"><i class="bi bi-x"></i></button>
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

        function removeRow(id) {
            document.getElementById(id).remove();
        }

        function validateDates() {
            var start = document.getElementById('<%= txtStartDate.ClientID %>').value;
    var end = document.getElementById('<%= txtEndDate.ClientID %>').value;

    if (start && end && new Date(start) > new Date(end)) {
        Swal.fire('Invalid Dates', 'Employment End Date cannot be earlier than Start Date.', 'error');
        return false;
    }
    return true;
}
</script>
</asp:Content>