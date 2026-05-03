<%@ Page Title="Đăng nhập" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
<style>
    .login-wrap { max-width: 420px; margin: 40px auto; }
    .login-card { border-top: 4px solid var(--neu-navy); }
    .login-icon { font-size: 48px; text-align: center; margin-bottom: 8px; }
</style>
<div class="login-wrap">
    <div class="card login-card">
        <div class="card-body p-4">
            <div class="login-icon">🔐</div>
            <h4 class="text-center mb-1" style="color:var(--neu-navy)">Đăng nhập Quản trị</h4>
            <p class="text-center text-muted mb-4" style="font-size:13px">Hệ thống Quản lý Học phần - NEU</p>

            <asp:Panel ID="pnlError" runat="server" Visible="false">
                <div class="alert alert-danger"><i class="fa fa-exclamation-circle"></i>
                    <asp:Label ID="lblError" runat="server" /></div>
            </asp:Panel>

            <div class="mb-3">
                <label class="form-label fw-semibold">Tên đăng nhập</label>
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="admin" />
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Mật khẩu</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                    TextMode="Password" placeholder="••••••••" />
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Đăng nhập"
                CssClass="btn btn-neu-primary w-100 py-2 fw-bold"
                OnClick="btnLogin_Click" />

            <div class="mt-3 p-2 bg-light rounded" style="font-size:12px">
                <strong>Tài khoản demo:</strong> admin / Admin@123
            </div>
        </div>
    </div>
</div>
</asp:Content>
