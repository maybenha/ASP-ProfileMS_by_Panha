<%@ Page Title="Edit Education" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeeEducation.aspx.cs" Inherits="BophaKhmer.EditEmployeeEducation" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root { --glass-bg: rgba(219, 234, 254, 0.40); --glass-border: rgba(147, 197, 253, 0.60); --glass-shadow: 0 8px 32px rgba(30, 64, 175, 0.15); --glass-blur: blur(14px); --blue-800: #102a71; --blue-700: #1a237e; --blue-600: #1e3a8a; --blue-500: #2563eb; }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #ffffff; display: flex; flex-direction: column; }
        .page-frame { flex: 1; min-height: 0; display: flex; flex-direction: column; background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500); outline-offset: -6px; border-radius: 28px; box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35); padding: 20px; overflow: hidden; }
        .form-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; flex-wrap: wrap; gap: 12px; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }
        .glass-card { background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur); border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow); padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column; border-color: #2563eb; overflow-y: auto; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); display: flex; justify-content: space-between; align-items: center; }
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }

        /* 🔥 NAVIGATION TABS */
        .nav-pills .nav-link {
            border: 1.5px solid rgba(147, 197, 253, 0.5); color: var(--blue-600); font-weight: 600; font-size: 0.85rem;
            padding: 8px 16px; border-radius: 999px; background: rgba(255,255,255,0.6); margin-right: 4px; margin-bottom: 4px;
        }
        .nav-pills .nav-link.active { background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff; border-color: transparent; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); }
        .nav-pills .nav-link:hover { background: #fff; color: var(--blue-800); }

        /* Add Button */
        .btn-add { border: 1.5px dashed var(--blue-500); color: var(--blue-600); border-radius: 999px; font-size: 0.8rem; font-weight: 600; padding: 6px 14px; background: transparent; transition: 0.2s; }
        .btn-add:hover { background: var(--blue-100); color: var(--blue-800); }

        /* 🔥 Dynamic Row Styling */
        .dynamic-row { background: #fff; border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 12px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="form-layout">
            <div class="page-header">
                <div>
                    <h4 class="page-title">Edit Employee</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">កែប្រែព័ត៌មានបុគ្គលិក</p>
                </div>
                <a href="EmployeeList.aspx" class="btn btn-light rounded-pill px-3 py-2"><i class="bi bi-arrow-left me-1"></i> Back to List</a>
            </div>

            <!-- 🔥 NAVIGATION TABS (Education is Active) -->
            <ul class="nav nav-pills flex-wrap">
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeePersonal.aspx?id=" + Request.QueryString["id"] %>'>Personal</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEmployment.aspx?id=" + Request.QueryString["id"] %>'>Employment</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <div class="glass-card">
                <h5 class="section-title">
                    <span>Education History</span>
                    <button type="button" class="btn-add" onclick="addEduRow()"><i class="bi bi-plus-lg"></i> Add Education</button>
                </h5>

                <!-- Existing Rows Container (from DB) -->
                <div id="existingEduContainer">
                    <asp:Repeater ID="rptEdu" runat="server">
                        <ItemTemplate>
                            <div class="dynamic-row" id="edu_<%# Eval("edu_id") %>">
                                <button type="button" class="btn-remove" onclick="removeRow('edu_<%# Eval("edu_id") %>')"><i class="bi bi-x"></i></button>
                                <input type="hidden" name="edu_id_<%# Eval("edu_id") %>" value="<%# Eval("edu_id") %>" />
                                <div class="row g-2">
                                    <!-- 🔥 Changed: School Name is now 3 cols -->
                                    <div class="col-md-3"><label class="form-label">School Name</label><input type="text" name="edu_school_<%# Eval("edu_id") %>" class="form-control" value="<%# Eval("school_name") %>" /></div>
                                    <div class="col-md-3"><label class="form-label">Level</label><select name="edu_level_<%# Eval("edu_id") %>" class="form-select"><option><%# Eval("education_level") %></option><option>High School</option><option>Bachelor's Degree</option><option>Master's Degree</option><option>Doctoral Degree</option></select></div>
                                    <div class="col-md-2"><label class="form-label">Major</label><input type="text" name="edu_major_<%# Eval("edu_id") %>" class="form-control" value="<%# Eval("major") %>" /></div>
                                    <!-- 🔥 Changed: Start and End now 2 cols each -->
                                    <div class="col-md-2"><label class="form-label">Start</label><input type="date" name="edu_start_<%# Eval("edu_id") %>" class="form-control" value="<%# Eval("start_date") != DBNull.Value ? Convert.ToDateTime(Eval("start_date")).ToString("yyyy-MM-dd") : "" %>" /></div>
                                    <div class="col-md-2"><label class="form-label">End</label><input type="date" name="edu_end_<%# Eval("edu_id") %>" class="form-control" value="<%# Eval("end_date") != DBNull.Value ? Convert.ToDateTime(Eval("end_date")).ToString("yyyy-MM-dd") : "" %>" /></div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- 🔥 New Rows Container (from JS) -->
                <div id="newEduContainer"></div>

                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save Education" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
let newIndex = 1000;

function addEduRow() {
    let html = `
                <div class="dynamic-row" id="edu_${newIndex}">
                    <button type="button" class="btn-remove" onclick="removeRow('edu_${newIndex}')"><i class="bi bi-x"></i></button>
                    <input type="hidden" name="edu_id_${newIndex}" value="${newIndex}" />
                    <div class="row g-2">
                        <div class="col-md-3"><label class="form-label">School Name</label><input type="text" name="edu_school_${newIndex}" class="form-control" placeholder="School Name" /></div>
                        <div class="col-md-3"><label class="form-label">Level</label><select name="edu_level_${newIndex}" class="form-select"><option value="">Level</option><option>High School</option><option>Bachelor's Degree</option><option>Master's Degree</option><option>Doctoral Degree</option></select></div>
                        <div class="col-md-2"><label class="form-label">Major</label><input type="text" name="edu_major_${newIndex}" class="form-control" placeholder="Major" /></div>
                        <div class="col-md-2"><label class="form-label">Start</label><input type="date" name="edu_start_${newIndex}" class="form-control" /></div>
                        <div class="col-md-2"><label class="form-label">End</label><input type="date" name="edu_end_${newIndex}" class="form-control" /></div>
                    </div>
                </div>`;
    document.getElementById('newEduContainer').insertAdjacentHTML('beforeend', html);
    newIndex++;
}

function removeRow(id) {
    document.getElementById(id).remove();
}
</script>
</asp:Content>