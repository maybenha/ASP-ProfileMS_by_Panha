<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="BophaKhmer.MyProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-500: #2563eb;
            --blue-200: #93c5fd;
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

        .profile-layout { display: flex; flex-direction: column; height: 100%; gap: 14px; min-height: 0; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Sample UI 2: Profile Overview Card */
        .profile-overview-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 16px 22px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 16px;
            flex-shrink: 0;
        }
        .profile-header { display: flex; align-items: center; gap: 18px; }
        .profile-pic {
            width: 82px; height: 82px; border-radius: 50%; object-fit: cover;
            border: 3px solid #dbeafe; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.18);
        }
        .emp-id-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 4px 12px; border-radius: 999px;
            background: #dbeafe; color: #1d4ed8;
            font-weight: 800; font-size: 0.78rem;
        }
        .verified-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 5px 12px; border-radius: 999px;
            background: #ecfdf5; border: 1px solid #a7f3d0;
            color: #059669; font-weight: 700; font-size: 0.78rem;
        }
        .verified-dot { width: 7px; height: 7px; border-radius: 50%; background: #10b981; display: inline-block; }

        /* Main Details Card */
        .directory-body-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.05);
            padding: 22px;
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            overflow-y: auto;
        }
        .directory-body-card::-webkit-scrollbar { width: 6px; }
        .directory-body-card::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        /* View Mode Grid */
        .info-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; }
        .info-box {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 16px;
            padding: 16px 18px;
            display: flex; flex-direction: column; justify-content: center;
            transition: 0.2s;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.02);
        }
        .info-box:hover {
            border-color: #3b82f6;
            box-shadow: 0 6px 18px rgba(37, 99, 235, 0.09);
            transform: translateY(-2px);
        }
        .info-label-pill, .form-label-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.4px;
            width: fit-content; margin-bottom: 8px;
        }
        .info-value { font-weight: 800; color: #0f172a; font-size: 1rem; word-break: break-word; }

        /* Form Elements (Inside Modal - clean rounded style) */
        #editProfileModal .form-control, #editProfileModal .form-select {
            border: 1.5px solid #cbd5e1; border-radius: 12px;
            font-size: 0.9rem; padding: 10px 14px; background-color: #ffffff;
            color: #0f172a; transition: 0.2s;
        }
        #editProfileModal .form-select {
            padding-right: 2.25rem;
            background-position: right 0.75rem center;
            background-size: 16px 12px;
            cursor: pointer;
        }
        #editProfileModal .form-control:focus, #editProfileModal .form-select:focus {
            border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.14); background-color: #fff;
        }

        /* Buttons */
        .btn-primary-ui {
            background: linear-gradient(135deg, #2563eb, #1d4ed8);
            border: none; color: #fff; font-weight: 700; font-size: 0.88rem;
            padding: 10px 20px; border-radius: 12px;
            box-shadow: 0 6px 16px rgba(37, 99, 235, 0.28); transition: 0.2s;
        }
        .btn-primary-ui:hover { background: linear-gradient(135deg, #1d4ed8, #1e3a8a); color: #fff; transform: translateY(-1px); }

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
        .btn-confirm-ok:hover:not(:disabled) { background: #1d4ed8; transform: translateY(-1px); }
        .btn-confirm-ok:disabled {
            background: #93c5fd;
            box-shadow: none;
            cursor: not-allowed;
            opacity: 0.65;
            transform: none;
        }

        @media (max-width: 992px) {
            .info-grid { grid-template-columns: 1fr 1fr; }
            .main-content { padding-right: 0 !important; }
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
        }
        @media (max-width: 576px) {
            .info-grid { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="profile-layout">

            <!-- Top Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Profile</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ព័ត៌មានផ្ទាល់ខ្លួនរបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary-ui" data-bs-toggle="modal" data-bs-target="#editProfileModal">
                    <i class="bi bi-pencil-square me-1"></i> Edit Profile
                </button>
            </div>

            <!-- Sample UI 2: Profile Overview Card -->
            <div class="profile-overview-card">
                <div class="profile-header">
                    <img id="imgProfile" runat="server" class="profile-pic" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" />
                    <div>
                        <h4 class="fw-bold mb-1" style="color:#0f172a;"><asp:Label ID="lblName" runat="server"></asp:Label></h4>
                        <span class="emp-id-pill"><i class="bi bi-person-badge"></i> <asp:Label ID="lblEmpId" runat="server"></asp:Label></span>
                    </div>
                </div>
                <span class="verified-pill">
                    <span class="verified-dot"></span> Personal Directory
                </span>
            </div>

            <!-- View Mode Panel -->
            <div class="directory-body-card">
                <div class="info-grid">
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-gender-ambiguous"></i> Gender</span>
                        <div class="info-value"><asp:Label ID="lblGender" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-calendar-event"></i> Date of Birth</span>
                        <div class="info-value"><asp:Label ID="lblDOB" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-flag"></i> Nationality</span>
                        <div class="info-value"><asp:Label ID="lblNationality" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-envelope"></i> Personal Email</span>
                        <div class="info-value"><asp:Label ID="lblPEmail" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-envelope-at"></i> Work Email</span>
                        <div class="info-value"><asp:Label ID="lblWEmail" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-telephone"></i> Personal Phone</span>
                        <div class="info-value"><asp:Label ID="lblPhone" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box">
                        <span class="info-label-pill"><i class="bi bi-heart"></i> Marital Status</span>
                        <div class="info-value"><asp:Label ID="lblMarital" runat="server"></asp:Label></div>
                    </div>
                    <div class="info-box" style="grid-column: span 2;">
                        <span class="info-label-pill"><i class="bi bi-geo-alt"></i> Current Address</span>
                        <div class="info-value"><asp:Label ID="lblAddress" runat="server"></asp:Label></div>
                    </div>
                </div>
            </div>

        </div>
    </div>

    <!-- EDIT PROFILE MODAL -->
    <div class="modal fade" id="editProfileModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content" style="border-radius: 22px; border: 2px solid #93c5fd; overflow:hidden;">
                <div class="modal-header" style="background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;">
                    <h5 class="modal-title"><i class="bi bi-person-fill me-2"></i>Edit Profile</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="row g-3">
                        <div class="col-md-4">
                            <span class="form-label-pill">Gender</span>
                            <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
                                <asp:ListItem>Male</asp:ListItem>
                                <asp:ListItem>Female</asp:ListItem>
                                <asp:ListItem>Other</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-4">
                            <span class="form-label-pill">Date of Birth (18+)</span>
                            <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>
                        <div class="col-md-4">
                            <span class="form-label-pill">Nationality</span>
                            <asp:TextBox ID="txtNationality" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Personal Email</span>
                            <asp:TextBox ID="txtPEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                        </div>
                        <div class="col-md-6">
                            <span class="form-label-pill">Personal Phone</span>
                            <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="col-md-12">
                            <span class="form-label-pill">Marital Status</span>
                            <asp:DropDownList ID="ddlMarital" runat="server" CssClass="form-select">
                                <asp:ListItem>Single</asp:ListItem>
                                <asp:ListItem>Married</asp:ListItem>
                                <asp:ListItem>Divorced</asp:ListItem>
                                <asp:ListItem>Widowed</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                        <div class="col-md-12">
                            <span class="form-label-pill">Current Address</span>
                            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        </div>
                        <div class="col-md-12">
                            <span class="form-label-pill">Profile Picture (Upload or URL — Images Only, No MP3/MP4)</span>
                            <div class="input-group">
                                <asp:TextBox ID="txtPicUrl" runat="server" CssClass="form-control" placeholder="Paste URL here..."></asp:TextBox>
                                <asp:FileUpload ID="fuProfile" runat="server" CssClass="form-control" style="max-width: 240px;" accept=".jpg,.jpeg,.png,.gif,.webp" />
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer px-4 pb-3 border-0 d-flex justify-content-between align-items-center">
                    <span class="text-muted small" id="editChangeHint">Make a change to enable saving.</span>
                    <div class="d-flex gap-2">
                        <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                        <button type="button" class="btn-confirm-ok" id="btnEditProfileSave" disabled="disabled" onclick="validateAndConfirmProfileUpdate()">
                            <i class="bi bi-check2-circle me-1"></i> Save Changes
                        </button>
                        <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" CssClass="d-none" OnClick="btnUpdate_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- SAMPLE UI 1: CONFIRMATION POPUP MODAL -->
    <div class="modal fade" id="uiConfirmModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="false">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="confirm-icon-circle">
                    <svg width="30" height="30" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
                        <path d="M17 3H5a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2V7l-4-4zm-5 16a3 3 0 1 1 0-6 3 3 0 0 1 0 6zm3-10H5V5h10v4z"/>
                    </svg>
                </div>
                <h5 class="confirm-title">Confirm Update Profile</h5>
                <p class="confirm-desc">Are you sure you want to update your profile information?</p>
                <div class="confirm-actions">
                    <button type="button" class="btn-confirm-cancel" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn-confirm-ok" id="uiConfirmYesBtn">Yes, Update</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script>
// @ts-nocheck
let initialProfileSnapshot = null;

function getProfileFieldElements() {
    return {
        gender: document.getElementById('<%= ddlGender.ClientID %>'),
        dob: document.getElementById('<%= txtDOB.ClientID %>'),
        nationality: document.getElementById('<%= txtNationality.ClientID %>'),
        email: document.getElementById('<%= txtPEmail.ClientID %>'),
        phone: document.getElementById('<%= txtPhone.ClientID %>'),
        marital: document.getElementById('<%= ddlMarital.ClientID %>'),
        address: document.getElementById('<%= txtAddress.ClientID %>'),
        picUrl: document.getElementById('<%= txtPicUrl.ClientID %>'),
        file: document.getElementById('<%= fuProfile.ClientID %>')
    };
}

function getCurrentProfileValues() {
    const f = getProfileFieldElements();
    return {
        gender: f.gender ? f.gender.value : '',
        dob: f.dob ? f.dob.value : '',
        nationality: f.nationality ? f.nationality.value : '',
        email: f.email ? f.email.value : '',
        phone: f.phone ? f.phone.value : '',
        marital: f.marital ? f.marital.value : '',
        address: f.address ? f.address.value : '',
        picUrl: f.picUrl ? f.picUrl.value : '',
        hasFile: !!(f.file && f.file.files && f.file.files.length > 0)
    };
}

function restoreInitialProfileValues() {
    if (!initialProfileSnapshot) return;
    const f = getProfileFieldElements();
    if (f.gender) f.gender.value = initialProfileSnapshot.gender;
    if (f.dob) f.dob.value = initialProfileSnapshot.dob;
    if (f.nationality) f.nationality.value = initialProfileSnapshot.nationality;
    if (f.email) f.email.value = initialProfileSnapshot.email;
    if (f.phone) f.phone.value = initialProfileSnapshot.phone;
    if (f.marital) f.marital.value = initialProfileSnapshot.marital;
    if (f.address) f.address.value = initialProfileSnapshot.address;
    if (f.picUrl) f.picUrl.value = initialProfileSnapshot.picUrl;
    if (f.file) f.file.value = '';
}

function hasProfileChanges() {
    if (!initialProfileSnapshot) return false;
    const cur = getCurrentProfileValues();
    if (cur.hasFile) return true;
    return cur.gender !== initialProfileSnapshot.gender ||
           cur.dob !== initialProfileSnapshot.dob ||
           cur.nationality !== initialProfileSnapshot.nationality ||
           cur.email !== initialProfileSnapshot.email ||
           cur.phone !== initialProfileSnapshot.phone ||
           cur.marital !== initialProfileSnapshot.marital ||
           cur.address !== initialProfileSnapshot.address ||
           cur.picUrl !== initialProfileSnapshot.picUrl;
}

function updateSaveButtonState() {
    const saveBtn = document.getElementById('btnEditProfileSave');
    const hint = document.getElementById('editChangeHint');
    if (!saveBtn) return;

    const changed = hasProfileChanges();
    saveBtn.disabled = !changed;
    if (hint) {
        hint.textContent = changed ? 'Unsaved changes ready.' : 'Make a change to enable saving.';
        hint.classList.toggle('text-primary', changed);
        hint.classList.toggle('text-muted', !changed);
    }
}

document.addEventListener('DOMContentLoaded', function () {
    // Set max date on DOB input to 18 years ago
    var dobInput = document.getElementById('<%= txtDOB.ClientID %>');
    if (dobInput) {
        var today = new Date();
        var maxDate = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
        var yyyy = maxDate.getFullYear();
        var mm = String(maxDate.getMonth() + 1).padStart(2, '0');
        var dd = String(maxDate.getDate()).padStart(2, '0');
        dobInput.setAttribute('max', yyyy + '-' + mm + '-' + dd);
    }

    // Capture initial server-loaded profile values
    initialProfileSnapshot = getCurrentProfileValues();
    updateSaveButtonState();

    // Listen to changes on every edit control
    const fields = getProfileFieldElements();
    Object.keys(fields).forEach(function (k) {
        const el = fields[k];
        if (!el) return;
        el.addEventListener('input', updateSaveButtonState);
        el.addEventListener('change', function () {
            if (k === 'file') {
                validateProfileImageFile(this);
            }
            updateSaveButtonState();
        });
    });

    // Reset unsaved changes when modal is closed and re-evaluate when opened
    const editModalEl = document.getElementById('editProfileModal');
    if (editModalEl) {
        editModalEl.addEventListener('show.bs.modal', function () {
            updateSaveButtonState();
        });
        editModalEl.addEventListener('hidden.bs.modal', function () {
            restoreInitialProfileValues();
            updateSaveButtonState();
        });
    }

    var yesBtn = document.getElementById('uiConfirmYesBtn');
    if (yesBtn) {
        yesBtn.addEventListener('click', function () {
            bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).hide();
            document.getElementById('<%= btnUpdate.ClientID %>').click();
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
        updateSaveButtonState();
        Swal.fire({
            icon: 'error',
            title: 'Invalid File Type',
            text: 'Only image files (JPG, JPEG, PNG, GIF, WEBP) are allowed. MP3 and MP4 files are not supported.',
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

function validateProfileForm() {
    var dob = document.getElementById('<%= txtDOB.ClientID %>').value;
    var picUrl = document.getElementById('<%= txtPicUrl.ClientID %>').value.trim();
    var fileInput = document.getElementById('<%= fuProfile.ClientID %>');

    if (dob) {
        var parts = dob.split('-');
        var dobDate = new Date(parseInt(parts[0], 10), parseInt(parts[1], 10) - 1, parseInt(parts[2], 10));
        var today = new Date();
        var minAllowed = new Date(today.getFullYear() - 18, today.getMonth(), today.getDate());
        if (isNaN(dobDate.getTime()) || dobDate > minAllowed) {
            Swal.fire({
                icon: 'error',
                title: 'Invalid Date of Birth',
                text: 'Your age must be at least 18 years old.',
                heightAuto: false,
                scrollbarPadding: false
            });
            return false;
        }
    }

    if (!validateProfileImageFile(fileInput)) {
        return false;
    }

    if (picUrl && !isValidImageUrl(picUrl)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Profile Picture URL',
            text: 'Profile picture URL cannot point to an MP3, MP4, or audio/video file.',
            heightAuto: false,
            scrollbarPadding: false
        });
        return false;
    }

    return true;
}

function validateAndConfirmProfileUpdate() {
    if (!hasProfileChanges()) return;
    if (!validateProfileForm()) return;
    bootstrap.Modal.getOrCreateInstance(document.getElementById('uiConfirmModal')).show();
}
</script>
</asp:Content>