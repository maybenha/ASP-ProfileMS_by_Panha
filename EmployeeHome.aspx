<%@ Page Title="Employee Home" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EmployeeHome.aspx.cs" Inherits="BophaKhmer.EmployeeHome" %>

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
            padding: 20px; overflow-y: auto;
        }
        
        .home-layout { display: flex; flex-direction: column; gap: 20px; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* Welcome Banner (Glassmorphism) */
        .welcome-card {
            background: linear-gradient(135deg, var(--blue-700), var(--blue-500));
            color: #fff; border-radius: 20px; padding: 30px;
            position: relative; overflow: hidden;
            box-shadow: 0 10px 30px rgba(37, 99, 235, 0.25);
        }
        .welcome-card::after {
            content: ''; position: absolute; right: -50px; top: -50px;
            width: 250px; height: 250px; background: rgba(255,255,255,0.1);
            border-radius: 50%;
        }
        .profile-pic-lg {
            width: 110px; height: 110px; border-radius: 50%; object-fit: cover;
            border: 4px solid rgba(255,255,255,0.3); box-shadow: 0 6px 20px rgba(0,0,0,0.2);
        }

        /* Progress Circle */
        .progress-circle {
            position: relative; width: 100px; height: 100px; border-radius: 50%;
            background: conic-gradient(#10b981 var(--percent), rgba(255,255,255,0.2) 0);
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.15);
        }
        .progress-circle::after {
            content: ''; position: absolute; width: 80px; height: 80px;
            background: var(--blue-700); border-radius: 50%;
        }
        .progress-text { position: relative; z-index: 1; font-weight: 800; font-size: 1.1rem; color: #fff; }

        /* Info Cards */
        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 18px; box-shadow: var(--glass-shadow);
            padding: 20px; text-align: center; transition: 0.2s;
        }
        .glass-card h6 { color: #64748b; font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 8px; }
        .glass-card h5 { color: var(--blue-800); font-weight: 800; margin: 0; font-size: 1.1rem; }

        .badge-status { background-color: #10b981 !important; color: #fff; padding: 6px 14px; border-radius: 999px; font-size: 0.85rem; }

        /* Quick Links */
        .quick-link-card {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            text-decoration: none; color: var(--blue-700);
            padding: 24px; border-radius: 16px; 
            background: rgba(255,255,255,0.7); backdrop-filter: blur(10px);
            border: 1.5px solid var(--glass-border);
            box-shadow: 0 4px 15px rgba(0,0,0,0.03);
            transition: all 0.3s;
        }
        .quick-link-card:hover { 
            transform: translateY(-5px); 
            background: #fff; color: var(--blue-500); 
            box-shadow: 0 10px 25px rgba(37, 99, 235, 0.15); 
            border-color: var(--blue-500);
        }
        .quick-link-card i { font-size: 2.2rem; margin-bottom: 12px; }
        .quick-link-card div { font-weight: 700; font-size: 0.9rem; }

        .section-title { font-weight: 800; color: var(--blue-800); font-size: 1.1rem; margin-bottom: 16px; }

        @media (max-width: 992px) {
            .page-frame { height: auto; overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            html, body { overflow: auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="home-layout">
            
            <!-- Welcome Banner -->
            <div class="welcome-card">
                <div class="row align-items-center position-relative" style="z-index: 2;">
                    <div class="col-md-2 text-center text-md-start mb-3 mb-md-0">
                        <img id="imgProfile" runat="server" class="profile-pic-lg" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Profile" />
                    </div>
                    <div class="col-md-7 text-center text-md-start">
                        <h3 class="mb-1 fw-bold">Welcome back, <asp:Label ID="lblFullName" runat="server"></asp:Label>!</h3>
                        <p class="mb-3 opacity-75 khmer-text">រីករាយក្នុងការត្រឡប់មកវិញ</p>
                        <div class="d-flex flex-wrap gap-3 justify-content-center justify-content-md-start">
                            <div><i class="bi bi-person-badge me-1"></i> ID: <strong><asp:Label ID="lblEmpId" runat="server"></asp:Label></strong></div>
                            <div><i class="bi bi-briefcase me-1"></i> <asp:Label ID="lblPosition" runat="server"></asp:Label></div>
                            <div><i class="bi bi-building me-1"></i> <asp:Label ID="lblDepartment" runat="server"></asp:Label></div>
                        </div>
                    </div>
                    <div class="col-md-3 text-center mt-4 mt-md-0">
                        <div class="d-inline-block text-center">
                            <div class="progress-circle mx-auto mb-2" style='--percent: <%= ProgressPercent %>%'>
                                <span class="progress-text"><%= ProgressPercent %>%</span>
                            </div>
                            <div class="small text-white opacity-75 fw-semibold">Profile Completion</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Info Row -->
            <div class="row g-3">
                <div class="col-md-4">
                    <div class="glass-card" style="border-color: #10b981;">
                        <h6>Employment Status</h6>
                        <h5><span class="badge badge-status"><asp:Label ID="lblStatus" runat="server"></asp:Label></span></h5>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card" style="border-color: #2563eb;">
                        <h6>Start Date</h6>
                        <h5><asp:Label ID="lblStartDate" runat="server"></asp:Label></h5>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="glass-card" style="border-color: #d97706;">
                        <h6>Employment Type</h6>
                        <h5><asp:Label ID="lblEmpType" runat="server"></asp:Label></h5>
                    </div>
                </div>
            </div>

            <!-- Quick Access Grid -->
            <div class="mt-2">
                <h5 class="section-title"><i class="bi bi-lightning-charge-fill text-warning me-2"></i>Quick Access</h5>
                <div class="row g-3">
                    <div class="col-6 col-md-3">
                        <a href="MyProfile.aspx" class="quick-link-card">
                            <i class="bi bi-person-lines-fill"></i>
                            <div>My Profile</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MyFamily.aspx" class="quick-link-card">
                            <i class="bi bi-heart-fill"></i>
                            <div>My Family</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MyDocuments.aspx" class="quick-link-card">
                            <i class="bi bi-folder-fill"></i>
                            <div>My Documents</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MySkills.aspx" class="quick-link-card">
                            <i class="bi bi-award-fill"></i>
                            <div>My Skills</div>
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>