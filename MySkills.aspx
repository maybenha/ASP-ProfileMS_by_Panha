<%@ Page Title="My Skills" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="MySkills.aspx.cs" Inherits="BophaKhmer.MySkills" %>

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
        
        .skills-layout { display: flex; flex-direction: column; height: 100%; gap: 18px; }
        .page-header { display: flex; justify-content: space-between; align-items: center; flex-shrink: 0; }
        .page-title { color: var(--blue-800); font-weight: 800; font-size: 1.35rem; margin: 0; }
        .khmer-text { font-family: 'Kantumruy Pro', 'Poppins', sans-serif !important; }

        .glass-card {
            background: var(--glass-bg); backdrop-filter: var(--glass-blur); -webkit-backdrop-filter: var(--glass-blur);
            border: 2px solid var(--glass-border); border-radius: 20px; box-shadow: var(--glass-shadow);
            padding: 24px; flex: 1; min-height: 0; display: flex; flex-direction: column;
            border-color: #e11d48; /* Rose stroke */
            overflow-y: auto;
        }
        .glass-card::-webkit-scrollbar { width: 6px; }
        .glass-card::-webkit-scrollbar-thumb { background: var(--blue-200); border-radius: 10px; }

        .section-title {
            font-size: 1rem; font-weight: 800; color: #e11d48;
            margin-bottom: 20px; padding-bottom: 8px; border-bottom: 2px solid rgba(147, 197, 253, 0.3);
            display: flex; align-items: center; gap: 8px;
        }

        .empty-state {
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            height: 100%; text-align: center; color: #64748b;
        }
        .empty-icon {
            width: 100px; height: 100px; border-radius: 50%;
            background: rgba(225, 29, 72, 0.1); color: #e11d48;
            display: flex; align-items: center; justify-content: center;
            font-size: 3rem; margin-bottom: 20px;
            border: 2px dashed rgba(225, 29, 72, 0.3);
        }
        .empty-state h4 { color: var(--blue-800); font-weight: 800; margin-bottom: 8px; }
        .empty-state p { font-size: 0.9rem; max-width: 400px; margin-bottom: 20px; }
        
        .skills-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 16px; }
        .skill-item {
            background: rgba(255,255,255,0.7); border: 1px solid rgba(147, 197, 253, 0.4);
            border-radius: 14px; padding: 20px; display: flex; flex-direction: column; gap: 12px;
            transition: 0.2s;
        }
        .skill-item:hover { background: #fff; box-shadow: 0 4px 12px rgba(0,0,0,0.05); border-color: #e11d48; }
        
        .skill-header { display: flex; justify-content: space-between; align-items: center; }
        .skill-name { font-weight: 800; color: var(--blue-800); font-size: 1.05rem; }
        .skill-years { font-size: 0.8rem; color: #64748b; font-weight: 600; }
        .skill-level { font-size: 0.8rem; font-weight: 700; color: #e11d48; }
        
        .progress { height: 8px; border-radius: 999px; background: rgba(147, 197, 253, 0.3); overflow: hidden; }
        .progress-bar { background: linear-gradient(90deg, #f43f5e, #e11d48); height: 100%; }

        /* Form Styles */
        .form-label { font-size: 0.75rem; font-weight: 700; color: var(--blue-700); text-transform: uppercase; margin-bottom: 4px; }
        .form-control, .form-select { border: 1.5px solid rgba(147, 197, 253, 0.6); border-radius: 10px; font-size: 0.85rem; padding: 8px 12px; background: rgba(255,255,255,0.8); color: var(--blue-800); transition: 0.2s; }
        .form-control:focus, .form-select:focus { border-color: var(--blue-500); box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.15); background: #fff; }
        
        .btn-primary { background: linear-gradient(135deg, #2563eb, #1e3a8a); border: none; color: #fff; font-weight: 700; font-size: 0.9rem; padding: 10px 24px; border-radius: 10px; box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3); transition: 0.2s; }
        .btn-primary:hover { background: linear-gradient(135deg, #1e3a8a, #0b1a4a); transform: translateY(-1px); }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-frame">
        <div class="skills-layout">
            
            <!-- Header -->
            <div class="page-header">
                <div>
                    <h4 class="page-title">My Skills & Certifications</h4>
                    <p class="khmer-text text-muted mb-0" style="font-size:0.82rem;">ជំនាញ និងវិញ្ញាបនបត្ររបស់អ្នក</p>
                </div>
                <button type="button" class="btn btn-primary rounded-pill px-3 py-2" data-bs-toggle="modal" data-bs-target="#addSkillModal">
                    <i class="bi bi-plus-lg me-1"></i> Add Skill
                </button>
            </div>

            <!-- Skills Card -->
            <div class="glass-card">
                <h5 class="section-title"><i class="bi bi-award-fill"></i> Skills</h5>
                
                <asp:Repeater ID="rptSkills" runat="server">
                    <HeaderTemplate>
                        <div class="skills-grid">
                    </HeaderTemplate>
                    <ItemTemplate>
                        <div class="skill-item">
                            <div class="skill-header">
                                <div class="skill-name"><%# Eval("skill_name") %></div>
                                <div class="skill-years"><%# Eval("years_of_experience") %> yrs</div>
                            </div>
                            <div class="skill-level">Proficiency: <%# Eval("proficiency_level") %></div>
                            
                            <div class="progress">
                                <div class="progress-bar" data-width='<%# GetProficiencyPercent(Eval("proficiency_level")) %>'></div>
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
                    <h4>No Skills Found</h4>
                    <p class="khmer-text">មិនមានកំណត់ត្រាជំនាញ ឬវិញ្ញាបនបត្រសម្រាប់បុគ្គលិកនេះទេ។ សូមទាក់ទងផ្នែកធនធានមនុស្ស ដើម្បីបញ្ចូលព័ត៌មាន។</p>
                </asp:Panel>

            </div>

        </div>
    </div>

    <!-- ADD SKILL MODAL -->
    <div class="modal fade" id="addSkillModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 20px; border: 2px solid var(--blue-200);">
                <div class="modal-header" style="background: linear-gradient(135deg, var(--blue-500), var(--blue-700)); color: #fff; border-top-left-radius: 18px; border-top-right-radius: 18px;">
                    <h5 class="modal-title"><i class="bi bi-award-fill me-2"></i>Add Skill</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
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
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveSkill" runat="server" Text="Save Skill" CssClass="btn btn-primary" OnClick="btnSaveSkill_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Script for progress bar width -->
    <script>
document.addEventListener("DOMContentLoaded", function () {
    var bars = document.querySelectorAll('.progress-bar[data-width]');
    bars.forEach(function (bar) {
        var width = bar.getAttribute('data-width');
        bar.style.width = width + '%';
    });
});
</script>
</asp:Content>