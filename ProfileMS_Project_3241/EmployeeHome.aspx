<%@ Page Title="Employee Home" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EmployeeHome.aspx.cs" Inherits="BophaKhmer.EmployeeHome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        :root {
            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
            --ocean-deep: #0b2545;
            --ocean-mid: #0284c7;
            --ocean-bright: #38bdf8;
        }
        html, body { height: 100%; overflow: hidden; }
        .main-content { height: 100vh !important; overflow: hidden !important; padding-right: var(--sidebar-width); }
        .content-area { height: calc(100vh - 70px - 53px); padding: 18px !important; overflow: hidden !important; background: #f8fafc; display: flex; flex-direction: column; }

        .page-frame {
            flex: 1; min-height: 0; display: flex; flex-direction: column;
            background: #ffffff; border: 3px solid #ffffff; outline: 2px solid var(--blue-500);
            outline-offset: -6px; border-radius: 28px;
            box-shadow: 0 10px 40px rgba(11, 26, 74, 0.08), inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 20px; overflow-y: auto;
        }
        .page-frame::-webkit-scrollbar { width: 6px; }
        .page-frame::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 10px; }

        .home-layout { display: flex; flex-direction: column; gap: 18px; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* =========================================================
           OCEAN BLUE GRADIENT WAVE BANNER
           ========================================================= */
        .welcome-card {
            position: relative;
            overflow: hidden;
            border-radius: 24px;
            padding: 28px 30px;
            color: #ffffff;
            background: linear-gradient(125deg, #0a2463 0%, #1d4ed8 28%, #0284c7 58%, #06b6d4 82%, #1e40af 100%);
            background-size: 260% 260%;
            animation: oceanGradientShift 11s ease-in-out infinite;
            border: 1.5px solid rgba(186, 230, 253, 0.55);
            box-shadow: 0 14px 36px rgba(2, 132, 199, 0.28), inset 0 1px 0 rgba(255, 255, 255, 0.35);
        }

        @keyframes oceanGradientShift {
            0%   { background-position: 0% 50%; }
            50%  { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Soft glowing ocean orbs behind waves */
        .ocean-orb {
            position: absolute;
            border-radius: 50%;
            pointer-events: none;
            filter: blur(28px);
            opacity: 0.45;
            z-index: 0;
        }
        .ocean-orb-1 {
            width: 280px; height: 280px;
            top: -90px; left: -60px;
            background: radial-gradient(circle, #38bdf8, transparent 70%);
            animation: orbFloat1 9s ease-in-out infinite;
        }
        .ocean-orb-2 {
            width: 320px; height: 320px;
            bottom: -120px; right: 10%;
            background: radial-gradient(circle, #22d3ee, transparent 70%);
            animation: orbFloat2 12s ease-in-out infinite;
        }
        @keyframes orbFloat1 {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(35px, 20px) scale(1.1); }
        }
        @keyframes orbFloat2 {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(-35px, -25px) scale(1.12); }
        }

        /* Flowing SVG Wave Ribbons */
        .wave-svg-layer {
            position: absolute;
            inset: 0;
            width: 115%;
            height: 100%;
            left: -7%;
            pointer-events: none;
            z-index: 1;
        }
        .wave-ribbon-top {
            animation: waveDriftTop 9s ease-in-out infinite;
        }
        .wave-ribbon-bottom {
            animation: waveDriftBottom 12s ease-in-out infinite;
        }
        @keyframes waveDriftTop {
            0%, 100% { transform: translateX(0px) translateY(0px); }
            50% { transform: translateX(28px) translateY(8px); }
        }
        @keyframes waveDriftBottom {
            0%, 100% { transform: translateX(0px) translateY(0px); }
            50% { transform: translateX(-28px) translateY(-8px); }
        }

        /* Profile Picture with Ocean Glass Ring */
        .avatar-glass-ring {
            position: relative;
            display: inline-block;
            padding: 5px;
            border-radius: 50%;
            background: linear-gradient(135deg, rgba(255,255,255,0.65), rgba(56,189,248,0.45));
            box-shadow: 0 0 24px rgba(56, 189, 248, 0.55);
            animation: twinkRingGlow 3s ease-in-out infinite;
        }
        @keyframes twinkRingGlow {
            0%, 100% { box-shadow: 0 0 18px rgba(125, 211, 252, 0.45); }
            50% { box-shadow: 0 0 30px rgba(224, 242, 254, 0.85); }
        }
        .profile-pic-lg {
            width: 104px; height: 104px; border-radius: 50%; object-fit: cover;
            border: 3px solid rgba(255,255,255,0.85);
            display: block;
        }

        /* =========================================================
           TWINK-TWINK GLASSES UI FOR PROFILE LABELS
           ========================================================= */
        .twink-glass-badge {
            position: relative;
            display: inline-flex;
            align-items: center;
            gap: 7px;
            padding: 6px 14px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.16);
            backdrop-filter: blur(14px);
            -webkit-backdrop-filter: blur(14px);
            border: 1px solid rgba(255, 255, 255, 0.48);
            color: #ffffff;
            font-size: 0.84rem;
            font-weight: 600;
            overflow: hidden;
            box-shadow: 0 4px 16px rgba(10, 36, 99, 0.22), inset 0 1px 1px rgba(255, 255, 255, 0.55);
            animation: twinkGlassPulse 3.2s ease-in-out infinite;
        }
        .twink-glass-badge:nth-child(2) { animation-delay: 0.7s; }
        .twink-glass-badge:nth-child(3) { animation-delay: 1.4s; }

        .twink-glass-badge::before {
            content: '';
            position: absolute;
            top: 0; left: -120%;
            width: 60%; height: 100%;
            background: linear-gradient(110deg, transparent 0%, rgba(255,255,255,0.55) 50%, transparent 100%);
            transform: skewX(-20deg);
            animation: glassShimmerSweep 4.2s ease-in-out infinite;
            pointer-events: none;
        }
        .twink-glass-badge:nth-child(2)::before { animation-delay: 1.1s; }
        .twink-glass-badge:nth-child(3)::before { animation-delay: 2.2s; }

        @keyframes glassShimmerSweep {
            0%, 55% { left: -120%; }
            85%, 100% { left: 150%; }
        }
        @keyframes twinkGlassPulse {
            0%, 100% {
                border-color: rgba(255, 255, 255, 0.42);
                box-shadow: 0 4px 14px rgba(10, 36, 99, 0.2), inset 0 1px 1px rgba(255, 255, 255, 0.45);
            }
            50% {
                border-color: rgba(224, 242, 254, 0.95);
                box-shadow: 0 0 18px rgba(125, 211, 252, 0.65), inset 0 1px 2px rgba(255, 255, 255, 0.8);
            }
        }

        .twink-star {
            font-size: 0.75rem;
            color: #e0f2fe;
            display: inline-block;
            animation: starTwinkle 1.8s ease-in-out infinite;
        }
        .twink-star-delay { animation-delay: 0.9s; }
        @keyframes starTwinkle {
            0%, 100% { opacity: 0.45; transform: scale(0.85) rotate(0deg); }
            50% { opacity: 1; transform: scale(1.25) rotate(18deg); text-shadow: 0 0 8px #ffffff; }
        }

        .welcome-pill-top {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            padding: 4px 12px;
            border-radius: 999px;
            background: rgba(255, 255, 255, 0.18);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.45);
            font-size: 0.75rem;
            font-weight: 700;
            letter-spacing: 0.04em;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        /* Progress Circle (Ocean Glass Style) */
        .progress-glass-box {
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            padding: 14px 20px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.14);
            backdrop-filter: blur(12px);
            -webkit-backdrop-filter: blur(12px);
            border: 1px solid rgba(255, 255, 255, 0.38);
            box-shadow: 0 8px 24px rgba(10, 36, 99, 0.2);
        }
        .progress-circle {
            position: relative; width: 96px; height: 96px; border-radius: 50%;
            background: conic-gradient(#38bdf8 var(--percent), rgba(255,255,255,0.22) 0);
            display: flex; align-items: center; justify-content: center;
            box-shadow: 0 4px 18px rgba(56, 189, 248, 0.35);
        }
        .progress-circle::after {
            content: ''; position: absolute; width: 76px; height: 76px;
            background: linear-gradient(135deg, #0b3b75, #0284c7);
            border-radius: 50%;
        }
        .progress-text { position: relative; z-index: 1; font-weight: 800; font-size: 1.1rem; color: #fff; }

        /* Directory Info Cards */
        .info-directory-card {
            background: #ffffff;
            border: 1.5px solid #93c5fd;
            border-radius: 18px;
            padding: 18px 20px;
            box-shadow: 0 4px 16px rgba(37, 99, 235, 0.06);
            transition: 0.2s;
            height: 100%;
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            justify-content: center;
        }
        .info-directory-card:hover {
            border-color: #2563eb;
            box-shadow: 0 8px 22px rgba(37, 99, 235, 0.12);
            transform: translateY(-2px);
        }
        .info-label-pill {
            display: inline-flex; align-items: center; gap: 6px;
            padding: 3px 10px; border-radius: 8px;
            background: #eff6ff; border: 1px solid #bfdbfe;
            color: #1d4ed8; font-size: 0.72rem; font-weight: 700;
            text-transform: uppercase; letter-spacing: 0.4px; margin-bottom: 10px;
        }
        .info-directory-card h5 { color: #0f172a; font-weight: 800; margin: 0; font-size: 1.08rem; }

        .badge-status {
            background-color: #dcfce7 !important;
            color: #15803d !important;
            border: 1px solid #86efac;
            padding: 5px 14px;
            border-radius: 999px;
            font-size: 0.82rem;
            font-weight: 700;
        }

        /* Quick Access Directory Card */
        .quick-section-card {
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            border-radius: 18px;
            padding: 18px 20px;
            box-shadow: 0 6px 24px rgba(15, 23, 42, 0.04);
        }
        .section-title-pill {
            display: inline-flex; align-items: center; gap: 8px;
            padding: 5px 14px; border-radius: 10px;
            border: 1.5px solid #3b82f6; color: #1d4ed8;
            font-weight: 800; font-size: 0.88rem; background: #fff;
            margin-bottom: 16px;
        }

        .quick-link-card {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            text-decoration: none; color: #0f172a;
            padding: 22px 16px; border-radius: 16px;
            background: #ffffff;
            border: 1.5px solid #e2e8f0;
            box-shadow: 0 3px 10px rgba(15, 23, 42, 0.03);
            transition: all 0.25s ease;
        }
        .quick-link-card:hover {
            transform: translateY(-4px);
            background: #eff6ff;
            color: #1d4ed8;
            box-shadow: 0 10px 24px rgba(37, 99, 235, 0.14);
            border-color: #3b82f6;
        }
        .quick-icon-circle {
            width: 54px; height: 54px; border-radius: 14px;
            background: #dbeafe; color: #2563eb;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.6rem; margin-bottom: 10px;
            transition: 0.25s;
        }
        .quick-link-card:hover .quick-icon-circle {
            background: #2563eb; color: #ffffff;
        }
        .quick-link-card .ql-title { font-weight: 800; font-size: 0.92rem; }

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

            <!-- Welcome Ocean Wave Banner -->
            <div class="welcome-card">
                <span class="ocean-orb ocean-orb-1"></span>
                <span class="ocean-orb ocean-orb-2"></span>

                <!-- Flowing Wave Ribbons SVG (Ocean Blue Layers) -->
                <svg class="wave-svg-layer" viewBox="0 0 1200 320" preserveAspectRatio="none" aria-hidden="true">
                    <defs>
                        <linearGradient id="oceanWaveFill1" x1="0%" y1="0%" x2="100%" y2="100%">
                            <stop offset="0%" stop-color="#38bdf8" stop-opacity="0.22" />
                            <stop offset="50%" stop-color="#0ea5e9" stop-opacity="0.14" />
                            <stop offset="100%" stop-color="#1d4ed8" stop-opacity="0.26" />
                        </linearGradient>
                        <linearGradient id="oceanWaveFill2" x1="100%" y1="0%" x2="0%" y2="100%">
                            <stop offset="0%" stop-color="#67e8f9" stop-opacity="0.20" />
                            <stop offset="100%" stop-color="#2563eb" stop-opacity="0.18" />
                        </linearGradient>
                    </defs>

                    <path d="M0,120 C260,40 440,210 720,130 C960,60 1080,140 1200,90 L1200,0 L0,0 Z" fill="url(#oceanWaveFill1)" />
                    <path d="M0,320 L0,235 C220,185 450,285 730,220 C950,170 1090,230 1200,195 L1200,320 Z" fill="url(#oceanWaveFill2)" />

                    <g class="wave-ribbon-top" fill="none" stroke="rgba(186, 230, 253, 0.34)" stroke-width="1.4">
                        <path d="M-40,18 C210,10 380,155 680,145 C920,138 1060,45 1240,15" />
                        <path d="M-40,28 C210,20 380,165 680,155 C920,148 1060,55 1240,25" />
                        <path d="M-40,38 C210,30 380,175 680,165 C920,158 1060,65 1240,35" />
                        <path d="M-40,48 C210,40 380,185 680,175 C920,168 1060,75 1240,45" />
                        <path d="M-40,58 C210,50 380,195 680,185 C920,178 1060,85 1240,55" />
                    </g>

                    <g class="wave-ribbon-bottom" fill="none" stroke="rgba(224, 242, 254, 0.28)" stroke-width="1.3">
                        <path d="M-40,195 C230,170 400,295 690,285 C920,278 1060,185 1240,175" />
                        <path d="M-40,205 C230,180 400,305 690,295 C920,288 1060,195 1240,185" />
                        <path d="M-40,215 C230,190 400,315 690,305 C920,298 1060,205 1240,195" />
                        <path d="M-40,225 C230,200 400,325 690,315 C920,308 1060,215 1240,205" />
                    </g>
                </svg>

                <div class="row align-items-center position-relative" style="z-index: 2;">
                    <div class="col-md-2 text-center text-md-start mb-3 mb-md-0">
                        <div class="avatar-glass-ring">
                            <img id="imgProfile" runat="server" class="profile-pic-lg" src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Profile" />
                        </div>
                    </div>
                    <div class="col-md-7 text-center text-md-start">
                        <span class="welcome-pill-top">
                            <span class="twink-star">✦</span> Employee Portal <span class="twink-star twink-star-delay">✦</span>
                        </span>
                        <h3 class="mb-1 fw-bold">Welcome back, <asp:Label ID="lblFullName" runat="server"></asp:Label>!</h3>
                        <p class="mb-3 opacity-90 khmer-text">រីករាយក្នុងការត្រឡប់មកវិញ</p>

                        <!-- Twinkle Glass UI Profile Labels -->
                        <div class="d-flex flex-wrap gap-2 justify-content-center justify-content-md-start">
                            <div class="twink-glass-badge">
                                <i class="bi bi-person-badge"></i>
                                <span>ID: <strong><asp:Label ID="lblEmpId" runat="server"></asp:Label></strong></span>
                                <span class="twink-star">✦</span>
                            </div>
                            <div class="twink-glass-badge">
                                <i class="bi bi-briefcase"></i>
                                <span><asp:Label ID="lblPosition" runat="server"></asp:Label></span>
                                <span class="twink-star twink-star-delay">✦</span>
                            </div>
                            <div class="twink-glass-badge">
                                <i class="bi bi-building"></i>
                                <span><asp:Label ID="lblDepartment" runat="server"></asp:Label></span>
                                <span class="twink-star">✦</span>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 text-center mt-4 mt-md-0">
                        <div class="progress-glass-box">
                            <div class="progress-circle mb-2" style='--percent: <%= ProgressPercent %>%'>
                                <span class="progress-text"><%= ProgressPercent %>%</span>
                            </div>
                            <div class="small text-white fw-bold">Profile Completion</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Info Row -->
            <div class="row g-3">
                <div class="col-md-4">
                    <div class="info-directory-card">
                        <span class="info-label-pill"><i class="bi bi-activity"></i> Employment Status</span>
                        <h5><span class="badge badge-status"><asp:Label ID="lblStatus" runat="server"></asp:Label></span></h5>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-directory-card">
                        <span class="info-label-pill"><i class="bi bi-calendar-check"></i> Start Date</span>
                        <h5><asp:Label ID="lblStartDate" runat="server"></asp:Label></h5>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="info-directory-card">
                        <span class="info-label-pill"><i class="bi bi-card-checklist"></i> Employment Type</span>
                        <h5><asp:Label ID="lblEmpType" runat="server"></asp:Label></h5>
                    </div>
                </div>
            </div>

            <!-- Quick Access Grid -->
            <div class="quick-section-card">
                <span class="section-title-pill">
                    <i class="bi bi-lightning-charge-fill"></i> Quick Access
                </span>
                <div class="row g-3">
                    <div class="col-6 col-md-3">
                        <a href="MyProfile.aspx" class="quick-link-card">
                            <div class="quick-icon-circle"><i class="bi bi-person-lines-fill"></i></div>
                            <div class="ql-title">My Profile</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MyFamily.aspx" class="quick-link-card">
                            <div class="quick-icon-circle"><i class="bi bi-heart-fill"></i></div>
                            <div class="ql-title">My Family</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MyPersonalDocuments.aspx" class="quick-link-card">
                            <div class="quick-icon-circle"><i class="bi bi-folder-fill"></i></div>
                            <div class="ql-title">My Documents</div>
                        </a>
                    </div>
                    <div class="col-6 col-md-3">
                        <a href="MySkills.aspx" class="quick-link-card">
                            <div class="quick-icon-circle"><i class="bi bi-award-fill"></i></div>
                            <div class="ql-title">My Skills</div>
                        </a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</asp:Content>