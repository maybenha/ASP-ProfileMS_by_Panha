<%@ Page Title="Edit Personal Info" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditEmployeePersonal.aspx.cs" Inherits="BophaKhmer.EditEmployeePersonal" %>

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
        .glass-card { background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur); border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow); padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column; border-color: #d97706; overflow-y: auto; }
        .section-title { font-size: 1rem; font-weight: 700; color: var(--blue-700); margin-bottom: 16px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3); }
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }

        /* Use background-color so Bootstrap's .form-select dropdown arrow stays visible */
        .form-control, .form-select {
            border: 1.5px solid rgba(147, 197, 253, 0.6);
            border-radius: 10px;
            font-size: 0.85rem;
            padding: 8px 12px;
            background-color: rgba(255,255,255,0.85);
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

        .form-footer { border-top: 1px solid rgba(147, 197, 253, 0.3); padding-top: 16px; margin-top: 10px; flex-shrink: 0; display: flex; justify-content: flex-end; gap: 10px; }
        .btn-primary { background: linear-gradient(135deg, #f59e0b, #d97706); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(217, 119, 6, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #d97706, #b45309); transform: translateY(-1px); }
        .btn-light { background: #fff; border: 1px solid #cbd5e1; font-weight: 600; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; color: #475569; }

        /* NAVIGATION TABS */
        .nav-pills .nav-link {
            border: 1.5px solid rgba(147, 197, 253, 0.5);
            color: var(--blue-600);
            font-weight: 600;
            font-size: 0.85rem;
            padding: 8px 16px;
            border-radius: 999px;
            background: rgba(255,255,255,0.6);
            margin-right: 4px;
            margin-bottom: 4px;
        }
        .nav-pills .nav-link.active {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: #fff;
            border-color: transparent;
            box-shadow: 0 4px 12px rgba(217, 119, 6, 0.3);
        }
        .nav-pills .nav-link:hover { background: #fff; color: var(--blue-800); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="form-layout">
            
            <!-- TOP HEADER -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">Edit Employee</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">កែប្រែព័ត៌មានបុគ្គលិក</p>
                </div>
                <a href="EmployeeList.aspx" class="btn btn-light rounded-pill px-3 py-2"><i class="bi bi-arrow-left me-1"></i> Back to List</a>
            </div>

            <!-- NAVIGATION TABS -->
            <ul class="nav nav-pills flex-wrap">
                <li class="nav-item"><a class="nav-link active" href='<%: "EditEmployeePersonal.aspx?id=" + Request.QueryString["id"] %>'>Personal</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEmployment.aspx?id=" + Request.QueryString["id"] %>'>Employment</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeFamily.aspx?id=" + Request.QueryString["id"] %>'>Family</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeWorkHistory.aspx?id=" + Request.QueryString["id"] %>'>Work History</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeEducation.aspx?id=" + Request.QueryString["id"] %>'>Education</a></li>
                <li class="nav-item"><a class="nav-link" href='<%: "EditEmployeeSkills.aspx?id=" + Request.QueryString["id"] %>'>Skills</a></li>
            </ul>

            <!-- MAIN FORM -->
            <div class="glass-card">
                <h5 class="section-title">Personal Information</h5>
                <div class="row g-3">
                    <div class="col-md-4"><label class="form-label">First Name <span class="text-danger">*</span></label><asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Last Name <span class="text-danger">*</span></label><asp:TextBox ID="txtLastName" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Gender</label><asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select"><asp:ListItem>Male</asp:ListItem><asp:ListItem>Female</asp:ListItem><asp:ListItem>Other</asp:ListItem></asp:DropDownList></div>
                    <div class="col-md-4"><label class="form-label">Date of Birth (Must be 18+)</label><asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Nationality</label><asp:TextBox ID="txtNationality" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-4"><label class="form-label">Ethnicity</label><asp:TextBox ID="txtEthnicity" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-6"><label class="form-label">Personal Email</label><asp:TextBox ID="txtPersonalEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox></div>
                    <div class="col-md-6"><label class="form-label">Work Email</label><asp:TextBox ID="txtWorkEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox></div>
                    <div class="col-md-6"><label class="form-label">Personal Phone</label><asp:TextBox ID="txtPersonalPhone" runat="server" CssClass="form-control"></asp:TextBox></div>
                    <div class="col-md-6"><label class="form-label">Marital Status</label><asp:DropDownList ID="ddlMarital" runat="server" CssClass="form-select"><asp:ListItem>Single</asp:ListItem><asp:ListItem>Married</asp:ListItem><asp:ListItem>Divorced</asp:ListItem><asp:ListItem>Widowed</asp:ListItem></asp:DropDownList></div>
                    <div class="col-md-12"><label class="form-label">Current Address</label><asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox></div>
                    <div class="col-md-4">
                        <label class="form-label">Profile Picture URL</label>
                        <asp:TextBox ID="txtProfilePic" runat="server" CssClass="form-control" placeholder="Paste image URL here..."></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Choose Profile Picture (From Device)</label>
                        <asp:FileUpload ID="fuProfilePic" runat="server" CssClass="form-control" accept=".jpg,.jpeg,.png,.gif,.webp" />
                    </div>
                    <div class="col-md-4">
                        <label class="form-label">Profile Status</label>
                        <asp:DropDownList ID="ddlProfileStatus" runat="server" CssClass="form-select">
                            <asp:ListItem>Active</asp:ListItem>
                            <asp:ListItem>Inactive</asp:ListItem>
                            <asp:ListItem>Suspended</asp:ListItem>
                            <asp:ListItem>Graduated</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="form-footer">
                    <asp:Button ID="btnSave" runat="server" Text="Save Personal Info" CssClass="btn btn-primary" OnClick="btnSave_Click" OnClientClick="return validatePersonalForm();" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
document.addEventListener('DOMContentLoaded', function () {
    var dobInput = document.getElementById('<%= txtDOB.ClientID %>');
            if (dobInput) {
                var today = new Date();
                var maxDate = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
                var yyyy = maxDate.getFullYear();
                var mm = String(maxDate.getMonth() + 1).padStart(2, '0');
                var dd = String(maxDate.getDate()).padStart(2, '0');
                dobInput.setAttribute('max', yyyy + '-' + mm + '-' + dd);
            }

            var fileInput = document.getElementById('<%= fuProfilePic.ClientID %>');
            if (fileInput) {
                fileInput.addEventListener('change', function () {
                    validateProfileImageFile(this);
                });
            }
        });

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

        function validatePersonalForm() {
            var firstName = document.getElementById('<%= txtFirstName.ClientID %>').value.trim();
            var lastName = document.getElementById('<%= txtLastName.ClientID %>').value.trim();
            var dob = document.getElementById('<%= txtDOB.ClientID %>').value;
            var picUrl = document.getElementById('<%= txtProfilePic.ClientID %>').value.trim();
            var fileInput = document.getElementById('<%= fuProfilePic.ClientID %>');

            if (!firstName || !lastName) {
                Swal.fire({ icon: 'error', title: 'Required Fields', text: 'First Name and Last Name are required.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            if (dob) {
                var parts = dob.split('-');
                var dobDate = new Date(parseInt(parts[0], 10), parseInt(parts[1], 10) - 1, parseInt(parts[2], 10));
                var today = new Date();
                var minAllowed = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
                if (isNaN(dobDate.getTime()) || dobDate > minAllowed) {
                    Swal.fire({ icon: 'error', title: 'Invalid Date of Birth', text: 'Employee must be at least 18 years old.', heightAuto: false, scrollbarPadding: false });
                    return false;
                }
            }

            if (!validateProfileImageFile(fileInput)) {
                return false;
            }

            if (picUrl && !isValidImageUrl(picUrl)) {
                Swal.fire({ icon: 'error', title: 'Invalid Profile Picture URL', text: 'Profile picture URL cannot point to an MP3, MP4, or audio/video file.', heightAuto: false, scrollbarPadding: false });
                return false;
            }

            return true;
        }
    </script>
</asp:Content>