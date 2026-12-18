<%@ Page Title="Edit User" Language="C#" MasterPageFile="~/MasterPage.master" AutoEventWireup="true" CodeBehind="EditUser.aspx.cs" Inherits="BophaKhmer.EditUser" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card border-0 shadow-sm p-4" style="max-width:600px; margin: 0 auto;">
        <h4 class="fw-bold mb-4">Edit User Account</h4>
        <div class="mb-3">
            <label class="form-label">Username</label>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" ReadOnly="true"></asp:TextBox>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="mb-3">
            <label class="form-label">Account Status</label>
            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                <asp:ListItem>Active</asp:ListItem>
                <asp:ListItem>Inactive</asp:ListItem>
                <asp:ListItem>Suspended</asp:ListItem>
            </asp:DropDownList>
        </div>
        <div class="mb-3">
            <label class="form-label">Reset Password (Leave blank to keep current)</label>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
        </div>
        <div class="d-flex justify-content-between mt-4">
            <a href="UserList.aspx" class="btn btn-light px-4">Cancel</a>
            <asp:Button ID="btnUpdate" runat="server" Text="Update User" CssClass="btn btn-primary px-4" OnClick="btnUpdate_Click" />
        </div>
    </div>
</asp:Content>