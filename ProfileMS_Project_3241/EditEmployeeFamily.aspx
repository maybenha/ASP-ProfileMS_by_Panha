<%@ Page Title="Edit Family" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeeFamily.aspx.cs" Inherits="BophaKhmer.EditEmployeeFamily" %>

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
        .glass-card { background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur); border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow); padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column; border-color: #e11d48; overflow-y: auto; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); display: flex; justify-content: space-between; align-items: center; }
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-primary { background: linear-gradient(135deg, #e11d48, #be123c); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(225, 29, 72, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #be123c, #9f1239); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }

        /* NAVIGATION TABS */
        .nav-pills .nav-link {
            border: 1.5px solid rgba(147, 197, 253, 0.5); color: var(--blue-600); font-weight: 600; font-size: 0.85rem;
            padding: 8px 16px; border-radius: 999px; background: rgba(255,255,255,0.6); margin-right: 4px; margin-bottom: 4px;
        }
        .nav-pills .nav-link.active { background: linear-gradient(135deg, #e11d48, #be123c); color: #fff; border-color: transparent; box-shadow: 0 4px 12px rgba(225, 29, 72, 0.3); }
        .nav-pills .nav-link:hover { background: #fff; color: var(--blue-800); }

        /* Add Button */
        .btn-add { border: 1.5px dashed var(--blue-500); color: var(--blue-600); border-radius: 999px; font-size: 0.8rem; font-weight: 600; padding: 6px 14px; background: transparent; transition: 0.2s; }
        .btn-add:hover { background: #dbeafe; color: var(--blue-800); }

        /* Dynamic Row */
        .dynamic-row { background: #fff; border: 1px solid rgba(147, 197, 253, 0.4); border-radius: 14px; padding: 16px; margin-bottom: 12px; position: relative; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .btn-remove { position: absolute; top: -8px; right: -8px; width: 28px; height: 28px; border-radius: 50%; background: #fff; color: #ef4444; border: 1px solid #fecaca; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: 0.2s; box-shadow: 0 2px 6px rgba(0,0,0,0.1); }
        .btn-remove:hover { background: #ef4444; color: #fff; transform: scale(1.1); }

        /* Emergency checkbox alignment */
        .emerg-wrap { display: flex; align-items: center; height: 100%; padding-top: 24px; }
        .emerg-wrap input[type="checkbox"] { width: 20px; height: 20px; accent-color: #e11d48; cursor: pointer; }
        .emerg-wrap label { font-size: 0.8rem; font-weight: 600; color: var(--blue-700); margin-left: 8px; cursor: pointer; }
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

            <!-- NAVIGATION TABS -->
            <ul class="nav nav-pills flex-wrap">
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeePersonal.aspx?id=" + Request.QueryString["id"] %>'>Personal</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEmployment.aspx?id=" + Request.QueryString["id"] %>'>Employment</a></li>
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <div class="glass-card">
                <h5 class="section-title">
                    <span>Family Members</span>
                    <button type="button" class="btn-add" onclick="addFamilyRow()"><i class="bi bi-plus-lg"></i> Add Member</button>
                </h5>

                <!-- Existing Rows (from DB) -->
                <div id="existingFamilyContainer">
                    <asp:Repeater ID="rptFamily" runat="server">
                        <ItemTemplate>
                            <div class="dynamic-row" id="fam_<%# Eval("family_id") %>">
                                <button type="button" class="btn-remove" onclick="removeRow('fam_<%# Eval("family_id") %>')"><i class="bi bi-x"></i></button>
                                <input type="hidden" name="fam_id_<%# Eval("family_id") %>" value="<%# Eval("family_id") %>" />
                                <div class="row g-2">
                                    <div class="col-md-3">
                                        <label class="form-label">Relationship</label>
                                        <input type="text" name="fam_rel_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("relationship") %>" />
                                    </div>
                                    <div class="col-md-3">
                                        <label class="form-label">Full Name</label>
                                        <input type="text" name="fam_name_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("full_name") %>" />
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label">DOB</label>
                                        <input type="date" name="fam_dob_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("date_of_birth") != DBNull.Value ? Convert.ToDateTime(Eval("date_of_birth")).ToString("yyyy-MM-dd") : "" %>" />
                                    </div>
                                    <div class="col-md-2">
                                        <label class="form-label">Status</label>
                                        <select name="fam_status_<%# Eval("family_id") %>" class="form-select">
                                            <option value="Alive" <%# Eval("life_status").ToString() == "Alive" ? "selected" : "" %>>Alive</option>
                                            <option value="Deceased" <%# Eval("life_status").ToString() == "Deceased" ? "selected" : "" %>>Deceased</option>
                                        </select>
                                    </div>
                                    <div class="col-md-2">
                                        <div class="emerg-wrap">
                                            <input type="checkbox" id="fam_emerg_chk_<%# Eval("family_id") %>" name="fam_emerg_<%# Eval("family_id") %>" value="true" <%# Convert.ToBoolean(Eval("is_emergency_contact")) ? "checked" : "" %> />
                                            <label for="fam_emerg_chk_<%# Eval("family_id") %>">Emergency</label>
                                        </div>
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Phone</label>
                                        <input type="text" name="fam_phone_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("phone_number") != DBNull.Value ? Eval("phone_number") : "" %>" placeholder="e.g. 012 345 678" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Social Contact</label>
                                        <input type="text" name="fam_social_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("social_contact") != DBNull.Value ? Eval("social_contact") : "" %>" placeholder="e.g. @telegram / @facebook" />
                                    </div>
                                    <div class="col-md-4">
                                        <label class="form-label">Address</label>
                                        <input type="text" name="fam_addr_<%# Eval("family_id") %>" class="form-control" value="<%# Eval("current_address") != DBNull.Value ? Eval("current_address") : "" %>" />
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- New Rows (from JS) -->
                <div id="newFamilyContainer"></div>

                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save Family Changes" CssClass="btn btn-primary" OnClick="btnSave_Click" />
                </div>
            </div>
        </div>
    </div>

    <script>
// @ts-nocheck
let newIndex = 1000;

function addFamilyRow() {
    const i = newIndex++;
    let html = `
                <div class="dynamic-row" id="fam_${i}">
                    <button type="button" class="btn-remove" onclick="removeRow('fam_${i}')"><i class="bi bi-x"></i></button>
                    <input type="hidden" name="fam_id_${i}" value="${i}" />
                    <div class="row g-2">
                        <div class="col-md-3"><label class="form-label">Relationship</label><input type="text" name="fam_rel_${i}" class="form-control" placeholder="e.g. Father" /></div>
                        <div class="col-md-3"><label class="form-label">Full Name</label><input type="text" name="fam_name_${i}" class="form-control" placeholder="Full Name" /></div>
                        <div class="col-md-2"><label class="form-label">DOB</label><input type="date" name="fam_dob_${i}" class="form-control" /></div>
                        <div class="col-md-2"><label class="form-label">Status</label><select name="fam_status_${i}" class="form-select"><option value="Alive">Alive</option><option value="Deceased">Deceased</option></select></div>
                        <div class="col-md-2">
                            <div class="emerg-wrap">
                                <input type="checkbox" id="fam_emerg_chk_${i}" name="fam_emerg_${i}" value="true" />
                                <label for="fam_emerg_chk_${i}">Emergency</label>
                            </div>
                        </div>
                        <div class="col-md-4"><label class="form-label">Phone</label><input type="text" name="fam_phone_${i}" class="form-control" placeholder="e.g. 012 345 678" /></div>
                        <div class="col-md-4"><label class="form-label">Social Contact</label><input type="text" name="fam_social_${i}" class="form-control" placeholder="e.g. @telegram / @facebook" /></div>
                        <div class="col-md-4"><label class="form-label">Address</label><input type="text" name="fam_addr_${i}" class="form-control" placeholder="Current Address" /></div>
                    </div>
                </div>`;
    document.getElementById('newFamilyContainer').insertAdjacentHTML('beforeend', html);
}

function removeRow(id) {
    const el = document.getElementById(id);
    if (el) el.remove();
}
</script>
</asp:Content>