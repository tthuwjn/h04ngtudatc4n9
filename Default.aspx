<%@ Page Title="Trang chủ - Quản lý Học phần NEU" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
<style>
    .hero { background: linear-gradient(135deg, #003087 0%, #0055b3 100%);
            color: white; padding: 40px 0; margin-bottom: 28px; border-radius: 0 0 16px 16px; }
    .hero h1 { font-size: 28px; font-weight: 800; }
    .hero p { opacity: .85; font-size: 15px; }
    .hero-search .input-group { max-width: 580px; margin: 0 auto; }
    .quick-card { border-top: 4px solid var(--neu-navy); transition: transform .2s; cursor: pointer; }
    .quick-card:hover { transform: translateY(-4px); box-shadow: 0 8px 24px rgba(0,48,135,0.18) !important; }
    .quick-icon { font-size: 32px; margin-bottom: 10px; }
    .stat-strip { background: white; border-radius: 8px; padding: 16px; text-align: center; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
    .stat-strip .num { font-size: 32px; font-weight: 800; color: var(--neu-navy); }
</style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <%-- Không hiện breadcrumb ở trang chủ --%>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

<!-- HERO -->
<div class="hero text-center">
    <h1>📚 Hệ thống Quản lý Học phần</h1>
    <p>Trường Đại học Kinh tế Quốc dân — Tìm kiếm và quản lý thông tin học phần toàn trường</p>
    <!-- Search nhanh -->
    <div class="hero-search mt-3">
        <div class="input-group mx-auto shadow">
            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control form-control-lg"
                placeholder="Nhập tên hoặc mã học phần để tìm kiếm..." />
            <asp:Button ID="btnSearch" runat="server" Text="🔍 Tìm kiếm"
                CssClass="btn btn-warning fw-bold px-4"
                OnClick="btnSearch_Click" />
        </div>
    </div>
</div>

<!-- THỐNG KÊ NHANH -->
<div class="row g-3 mb-4">
    <div class="col-md-3">
        <div class="stat-strip">
            <div class="num"><asp:Label ID="lblHP" runat="server" Text="0" /></div>
            <div class="text-muted" style="font-size:13px">Học phần</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-strip">
            <div class="num" style="color:#28a745"><asp:Label ID="lblKhoa" runat="server" Text="0" /></div>
            <div class="text-muted" style="font-size:13px">Khoa / Bộ môn</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-strip">
            <div class="num" style="color:#f5a623"><asp:Label ID="lblCT" runat="server" Text="0" /></div>
            <div class="text-muted" style="font-size:13px">Chương trình đào tạo</div>
        </div>
    </div>
    <div class="col-md-3">
        <div class="stat-strip">
            <div class="num" style="color:#17a2b8">2024</div>
            <div class="text-muted" style="font-size:13px">Năm học hiện tại</div>
        </div>
    </div>
</div>

<!-- QUICK ACCESS -->
<div class="row g-3 mb-4">
    <div class="col-md-4">
        <a href="TimKiem.aspx" class="text-decoration-none">
            <div class="card quick-card h-100 text-center p-4">
                <div class="quick-icon">🔍</div>
                <h6 class="fw-bold" style="color:var(--neu-navy)">Tìm kiếm học phần</h6>
                <p class="text-muted mb-0" style="font-size:13px">Tìm theo tên, mã, khoa, số tín chỉ với gợi ý tự động</p>
            </div>
        </a>
    </div>
    <div class="col-md-4">
        <a href="ChuongTrinh.aspx" class="text-decoration-none">
            <div class="card quick-card h-100 text-center p-4">
                <div class="quick-icon">📋</div>
                <h6 class="fw-bold" style="color:var(--neu-navy)">Chương trình đào tạo</h6>
                <p class="text-muted mb-0" style="font-size:13px">Xem bảng phân bổ học phần theo học kỳ từng ngành</p>
            </div>
        </a>
    </div>
    <div class="col-md-4">
        <a href="Admin/Default.aspx" class="text-decoration-none">
            <div class="card quick-card h-100 text-center p-4" style="border-color:#f5a623">
                <div class="quick-icon">⚙️</div>
                <h6 class="fw-bold" style="color:var(--neu-navy)">Quản trị hệ thống</h6>
                <p class="text-muted mb-0" style="font-size:13px">Thêm, sửa, xóa học phần và quản lý chương trình đào tạo</p>
            </div>
        </a>
    </div>
</div>

<!-- HỌC PHẦN MỚI NHẤT -->
<div class="card">
    <div class="card-header-neu d-flex justify-content-between align-items-center">
        <span>📚 Học phần trong hệ thống</span>
        <a href="TimKiem.aspx" class="btn btn-sm btn-light">Xem tất cả →</a>
    </div>
    <div class="table-responsive">
        <asp:GridView ID="gvHP" runat="server"
            CssClass="table table-hover mb-0"
            AutoGenerateColumns="False" GridLines="None">
            <Columns>
                <asp:BoundField DataField="MaHocPhan" HeaderText="Mã HP"
                    ItemStyle-CssClass="fw-bold text-primary" ItemStyle-Width="110px" />
                <asp:BoundField DataField="TenTiengViet" HeaderText="Tên học phần" />
                <asp:BoundField DataField="TenTiengAnh" HeaderText="Tên tiếng Anh" />
                <asp:BoundField DataField="SoTinChi" HeaderText="Tín chỉ"
                    ItemStyle-CssClass="text-center" ItemStyle-Width="70px" />
                <asp:BoundField DataField="TenKhoa" HeaderText="Khoa" ItemStyle-Width="180px" />
                <asp:TemplateField ItemStyle-Width="80px">
                    <ItemTemplate>
                        <a href='ChiTietHocPhan.aspx?id=<%# Eval("IDHocPhan") %>'
                           class="btn btn-sm btn-neu-outline">Chi tiết</a>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</div>

</asp:Content>
