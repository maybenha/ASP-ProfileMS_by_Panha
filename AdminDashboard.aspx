<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="BophaKhmer.AdminDashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Kantumruy+Pro:wght@300;400;500;600;700&family=Poppins:wght@400;500;600;700;800&display=swap" rel="stylesheet">

    <style>
        :root {
            --glass-bg:        rgba(219, 234, 254, 0.40);
            --glass-border:    rgba(147, 197, 253, 0.60);
            --glass-shadow:    0 8px 32px rgba(30, 64, 175, 0.15);
            --glass-blur:      blur(14px);

            --blue-800: #102a71;
            --blue-700: #1a237e;
            --blue-600: #1e3a8a;
            --blue-500: #2563eb;
            --blue-200: #93c5fd;
            
            --c-indigo: #4f46e5;
            --c-teal:   #0d9488;
            --c-amber:  #d97706;
            --c-rose:   #e11d48;
        }

                /* Added to fix the big image issue */
        .avatar-sm {
            width: 32px !important;
            height: 32px !important;
            border-radius: 50% !important;
            object-fit: cover !important;
            border: 2px solid rgba(255,255,255,0.8);
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            flex-shrink: 0;
        }

        /* Fixed viewport base */
        html, body { height: 100%; overflow: hidden; }

        .main-content {
            height: 100vh !important;
            overflow: hidden !important;
            padding-right: var(--sidebar-width);
        }

        /* Pure white content area */
        .content-area {
            height: calc(100vh - 70px - 53px);
            padding: 18px !important;
            overflow: hidden !important;
            background: #ffffff;
            display: flex;
            flex-direction: column;
        }

        /* Outer stroked frame */
        .page-frame {
            flex: 1;
            min-height: 0;
            display: flex;
            flex-direction: column;
            background: #ffffff;
            border: 3px solid #ffffff;
            outline: 2px solid var(--blue-500);
            outline-offset: -6px;
            border-radius: 28px;
            box-shadow:
                0 10px 40px rgba(11, 26, 74, 0.08),
                inset 0 0 0 6px rgba(219, 234, 254, 0.35);
            padding: 18px 20px;
            overflow: hidden;
        }

        /* Grid Layout */
        .dash-grid {
            flex: 1;
            min-height: 0;
            display: grid;
            grid-template-columns: repeat(4, minmax(0, 1fr));
            /* Rows: Header | Stat Cards | Charts (flexible) | Bottom Row */
            grid-template-rows: auto auto minmax(260px, 1fr) minmax(200px, 1fr);
            gap: 16px;
            height: 100%;
        }

        .grid-header {
            grid-column: 1 / -1;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 8px;
        }

        /* Stat Cards */
        .stat-card {
            background: var(--glass-bg);
            backdrop-filter: var(--glass-blur);
            -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border);
            border-radius: 18px;
            padding: 16px 18px;
            box-shadow: var(--glass-shadow);
            display: flex;
            align-items: center;
            gap: 14px;
            min-height: 90px;
        }
        .stat-card.card-indigo { border-color: #6366f1; }
        .stat-card.card-teal   { border-color: #14b8a6; }
        .stat-card.card-amber  { border-color: #f59e0b; }
        .stat-card.card-rose   { border-color: #f43f5e; }

        .stat-value {
            font-size: 1.55rem;
            font-weight: 800;
            color: var(--blue-800);
            line-height: 1.1;
            margin: 0;
        }
        .stat-label {
            display: inline-block;
            font-size: 0.72rem;
            font-weight: 700;
            letter-spacing: 0.3px;
            text-transform: uppercase;
            padding: 3px 10px;
            border-radius: 999px;
            color: #fff;
            border: 1.5px solid currentColor;
            margin-bottom: 6px;
        }
        .label-indigo { background: linear-gradient(135deg, #6366f1, #4338ca); }
        .label-teal   { background: linear-gradient(135deg, #14b8a6, #0f766e); }
        .label-amber  { background: linear-gradient(135deg, #f59e0b, #b45309); }
        .label-rose   { background: linear-gradient(135deg, #f43f5e, #be123c); }

        .stat-icon {
            width: 48px; height: 48px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 1.4rem;
            color: #fff;
            flex-shrink: 0;
        }
        .bg-primary-light { background: linear-gradient(135deg, #6366f1, #4338ca); }
        .bg-success-light { background: linear-gradient(135deg, #14b8a6, #0f766e); }
        .bg-warning-light { background: linear-gradient(135deg, #f59e0b, #b45309); }
        .bg-danger-light  { background: linear-gradient(135deg, #f43f5e, #be123c); }

        /* Chart Panels */
        .chart-container {
            background: var(--glass-bg);
            backdrop-filter: var(--glass-blur);
            -webkit-backdrop-filter: var(--glass-blur);
            border: 1.5px solid var(--glass-border);
            border-radius: 18px;
            padding: 16px 18px;
            box-shadow: var(--glass-shadow);
            display: flex;
            flex-direction: column;
            height: 100%;
            overflow: hidden;
            position: relative;
        }

        .chart-header {
            font-weight: 700;
            font-size: 0.95rem;
            margin-bottom: 10px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-shrink: 0;
        }
        .hdr-indigo { color: var(--c-indigo); }
        .hdr-teal   { color: var(--c-teal); }
        .hdr-amber  { color: var(--c-amber); }
        .hdr-rose   { color: var(--c-rose); }
        .hdr-blue   { color: var(--blue-700); }

        /* Chart Canvas Wrapper */
        .chart-body {
            flex: 1;
            min-height: 0;
            position: relative;
            width: 100%;
        }
        .chart-body canvas {
            position: absolute;
            top: 0; left: 0; right: 0; bottom: 0;
            width: 100% !important;
            height: 100% !important;
        }

        .bottom-left  { grid-column: 1 / span 3; }
        .bottom-right { grid-column: 4 / span 1; }

        /* Table & Activity Lists */
        .table-wrap {
            flex: 1;
            min-height: 0;
            overflow-y: auto;
        }
        .table-custom {
            margin-bottom: 0;
            font-size: 0.85rem;
        }
        .table-custom thead th {
            background: rgba(219, 234, 254, 0.60);
            color: var(--blue-700);
            font-weight: 700;
            font-size: 0.72rem;
            text-transform: uppercase;
            border-bottom: 1px solid rgba(147, 197, 253, 0.6);
            padding: 8px;
            position: sticky;
            top: 0;
            z-index: 2;
        }
        .table-custom tbody td {
            vertical-align: middle;
            border-bottom: 1px solid rgba(147, 197, 253, 0.25);
            color: var(--blue-800);
            padding: 8px;
        }

        #activityList {
            list-style: none;
            padding: 0;
            margin: 0;
            overflow-y: auto;
            height: 100%;
        }
        #activityList li {
            padding: 10px 12px;
            border-radius: 12px;
            background: rgba(219, 234, 254, 0.45);
            border: 1px solid rgba(147, 197, 253, 0.5);
            margin-bottom: 8px;
            color: var(--blue-800);
            font-size: 0.85rem;
        }

        /* UI Elements */
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .page-subtitle { color: var(--blue-600); font-weight: 500; font-size: 0.82rem; margin: 0; }
        .btn-primary {
            background: linear-gradient(135deg, #2563eb, #1e3a8a);
            border: none; color: #fff; font-weight: 600; font-size: 0.85rem; padding: 8px 18px;
        }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); color: #fff; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        /* See More button */
        .see-more {
            display: none; background: var(--blue-500); color: #fff; border: none;
            border-radius: 999px; font-size: 0.72rem; font-weight: 600;
            padding: 4px 12px; cursor: pointer; margin-top: 8px;
        }
        .see-more.show { display: inline-block; }

        /* Modals */
        .see-more-modal .modal-content { border-radius: 20px; border: 2px solid var(--blue-200); }
        .see-more-modal .modal-header {
            background: linear-gradient(135deg, #2563eb, #1e3a8a); color: #fff;
            border-top-left-radius: 18px; border-top-right-radius: 18px;
        }

        /* Responsive Adjustments */
        @media (max-width: 1200px) {
            .dash-grid { grid-template-columns: repeat(2, minmax(0, 1fr)); }
            .bottom-left, .bottom-right { grid-column: 1 / -1; }
            .stat-card { grid-column: span 1; }
        }
        @media (max-width: 768px) {
            html, body { overflow: auto; }
            .content-area { height: auto; overflow: auto !important; }
            .page-frame { min-height: calc(100vh - 140px); }
            .dash-grid { grid-template-columns: 1fr; grid-template-rows: auto; height: auto; }
            .stat-card, .bottom-left, .bottom-right { grid-column: 1 / -1; }
            .chart-container { min-height: 300px; height: 300px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="dash-grid">

            <!-- HEADER ROW -->
            <div class="grid-header">
                <div>
                    <h4 class="page-title">Admin Dashboard</h4>
                    <p class="khmer-text page-subtitle">ទិដ្ឋភាពទូទៅនៃប្រព័ន្ធគ្រប់គ្រងបុគ្គលិក</p>
                </div>
                <a href="CreateEmployee.aspx" class="btn btn-primary rounded-pill">
                    <i class="bi bi-plus-lg me-1"></i>Add Employee
                </a>
            </div>

            <!-- STAT CARDS -->
            <div class="stat-card card-indigo">
                <div class="stat-icon bg-primary-light"><i class="bi bi-people-fill"></i></div>
                <div>
                    <span class="stat-label label-indigo">Total Employees</span>
                    <div class="stat-value"><asp:Label ID="lblTotalEmployees" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
            <div class="stat-card card-teal">
                <div class="stat-icon bg-success-light"><i class="bi bi-person-check-fill"></i></div>
                <div>
                    <span class="stat-label label-teal">Active Employees</span>
                    <div class="stat-value"><asp:Label ID="lblActiveEmployees" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
            <div class="stat-card card-amber">
                <div class="stat-icon bg-warning-light"><i class="bi bi-building"></i></div>
                <div>
                    <span class="stat-label label-amber">Departments</span>
                    <div class="stat-value"><asp:Label ID="lblTotalDepartments" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>
            <div class="stat-card card-rose">
                <div class="stat-icon bg-danger-light"><i class="bi bi-file-earmark-excel"></i></div>
                <div>
                    <span class="stat-label label-rose">Expiring Docs</span>
                    <div class="stat-value"><asp:Label ID="lblExpiringDocs" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>

            <!-- 4-COLUMN CHART GRID -->
            <div class="chart-container">
                <div class="chart-header hdr-indigo">Department Distribution</div>
                <div class="chart-body"><canvas id="deptChart"></canvas></div>
            </div>
            <div class="chart-container">
                <div class="chart-header hdr-teal">Gender Distribution</div>
                <div class="chart-body"><canvas id="genderChart"></canvas></div>
            </div>
            <div class="chart-container">
                <div class="chart-header hdr-amber">Employment Status</div>
                <div class="chart-body"><canvas id="statusChart"></canvas></div>
            </div>
            <div class="chart-container">
                <div class="chart-header hdr-rose">Monthly Recruitment</div>
                <div class="chart-body"><canvas id="recruitChart"></canvas></div>
            </div>

            <!-- BOTTOM ROW -->
            <div class="chart-container bottom-left">
                <div class="chart-header hdr-blue">
                    <span>Recently Added Employees</span>
                    <a href="EmployeeList.aspx" class="small text-decoration-none" style="color:var(--blue-600);font-weight:600;">View All</a>
                </div>
                <div class="table-wrap" id="empTableWrap">
                    <table class="table table-custom align-middle">
                        <thead>
                            <tr>
                                <th>Employee</th>
                                <th>ID</th>
                                <th>Position</th>
                                <th>Date Joined</th>
                            </tr>
                        </thead>
                        <tbody id="recentEmpTable" runat="server"></tbody>
                    </table>
                </div>
                <button type="button" class="see-more" id="empSeeMore" data-bs-toggle="modal" data-bs-target="#empModal">
                    See More <i class="bi bi-arrow-right"></i>
                </button>
            </div>

            <div class="chart-container bottom-right">
                <div class="chart-header hdr-blue">
                    <span>Recent Activities</span>
                    <a href="ActivityLogs.aspx" class="small text-decoration-none" style="color:var(--blue-600);font-weight:600;">View All</a>
                </div>
                <div class="table-wrap">
                    <ul id="activityList" runat="server"></ul>
                </div>
                <button type="button" class="see-more" id="actSeeMore" data-bs-toggle="modal" data-bs-target="#actModal">
                    See More <i class="bi bi-arrow-right"></i>
                </button>
            </div>

        </div>
    </div>

    <!-- MODALS -->
    <div class="modal fade see-more-modal" id="empModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-people-fill me-2"></i>All Recently Added Employees</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <table class="table table-custom align-middle mb-0">
                        <thead>
                            <tr><th>Employee</th><th>ID</th><th>Position</th><th>Date Joined</th></tr>
                        </thead>
                        <tbody id="empModalBody"></tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade see-more-modal" id="actModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-scrollable">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="bi bi-activity me-2"></i>All Recent Activities</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <ul id="actModalBody" class="list-unstyled mb-0"></ul>
                </div>
            </div>
        </div>
    </div>

    <!-- Hidden fields -->
    <asp:HiddenField ID="hfDeptData" runat="server" />
    <asp:HiddenField ID="hfGenderData" runat="server" />
    <asp:HiddenField ID="hfStatusData" runat="server" />
    <asp:HiddenField ID="hfRecruitData" runat="server" />
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ScriptsContent" runat="server">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script>
// @ts-nocheck
Chart.defaults.font.family = "'Poppins', 'Kantumruy Pro', sans-serif";
Chart.defaults.color = "#1e3a8a";
Chart.defaults.animation = false;

var BLUE_PALETTE = ['#1e3a8a', '#2563eb', '#3b82f6', '#60a5fa', '#93c5fd', '#bfdbfe', '#dbeafe'];

document.addEventListener("DOMContentLoaded", function () {
    renderChart('deptChart', 'doughnut', String('<%= hfDeptData.Value %>'),    'Departments', ['#4f46e5','#0d9488','#d97706','#e11d48','#2563eb']);
    renderChart('genderChart',  'pie',      String('<%= hfGenderData.Value %>'),  'Genders',     ['#2563eb','#f43f5e','#14b8a6']);
    renderChart('statusChart',  'bar',      String('<%= hfStatusData.Value %>'),  'Status',      ['#3b82f6']);
    renderChart('recruitChart', 'line',     String('<%= hfRecruitData.Value %>'), 'Recruits',    ['#2563eb']);

    checkOverflow('empTableWrap', 'empSeeMore');
    checkOverflow('activityList', 'actSeeMore');

    document.getElementById('empModalBody').innerHTML = document.querySelector('#empTableWrap tbody').innerHTML;
    document.getElementById('actModalBody').innerHTML = document.getElementById('activityList').innerHTML;
});

function renderChart(canvasId, type, dataString, label, colors) {
    if (!dataString || dataString === "") return;
    try {
        var dataObj = JSON.parse(dataString);
        var canvas = document.getElementById(canvasId);
        if (!canvas) return;
        var ctx = canvas.getContext('2d');

        var bgColors = (type === 'bar' || type === 'line')
            ? (type === 'line' ? 'rgba(37, 99, 235, 0.20)' : 'rgba(37, 99, 235, 0.55)')
            : (colors || BLUE_PALETTE);

        new Chart(ctx, {
            type: type,
            data: {
                labels: dataObj.Labels,
                datasets: [{
                    label: label,
                    data: dataObj.Values,
                    backgroundColor: bgColors,
                    borderColor: '#1e3a8a',
                    borderWidth: type === 'line' ? 2.5 : 1.5,
                    borderRadius: type === 'bar' ? 8 : 0,
                    fill: type === 'line' ? 'origin' : false,
                    tension: 0.35,
                    pointBackgroundColor: '#2563eb',
                    pointBorderColor: '#fff',
                    pointBorderWidth: 2,
                    pointRadius: type === 'line' ? 3 : 0
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                animation: false,
                layout: { padding: 4 },
                plugins: {
                    legend: {
                        position: type === 'bar' || type === 'line' ? 'top' : 'bottom',
                        labels: { usePointStyle: true, padding: 10, color: '#1e3a8a', font: { weight: '600', size: 10 } }
                    },
                    tooltip: {
                        backgroundColor: 'rgba(30, 58, 138, 0.92)',
                        titleColor: '#dbeafe', bodyColor: '#fff',
                        borderColor: 'rgba(147, 197, 253, 0.6)', borderWidth: 1, padding: 8, cornerRadius: 8
                    }
                },
                scales: (type === 'bar' || type === 'line') ? {
                    y: { beginAtZero: true, ticks: { stepSize: 1, color: '#1e3a8a', font: { size: 10 } }, grid: { color: 'rgba(30, 58, 138, 0.08)' } },
                    x: { ticks: { color: '#1e3a8a', font: { size: 10 } }, grid: { display: false } }
                } : {}
            }
        });
    } catch (e) { console.error("Chart error: ", e); }
}

function checkOverflow(wrapId, btnId) {
    var wrap = document.getElementById(wrapId);
    var btn  = document.getElementById(btnId);
    if (!wrap || !btn) return;
    if (wrap.scrollHeight > wrap.clientHeight + 2) {
        btn.classList.add('show');
    }
}
    </script>
</asp:Content>