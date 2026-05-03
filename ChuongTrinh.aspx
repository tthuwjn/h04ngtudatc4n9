<%@ Page Title="Chương trình đào tạo" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ChuongTrinh.aspx.cs" Inherits="ChuongTrinh" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
<style>
    .nhom-header { background: #d0e4f7; font-weight: 700; color: var(--neu-navy); }
    .nhom-header td { padding: 8px 12px !important; }
    .table-ct thead th { background: var(--neu-navy); color: white; font-size: 13px; white-space: nowrap; }
    .ma-link { color: var(--neu-blue); font-weight: 600; text-decoration: none; }
    .ma-link:hover { text-decoration: underline; }
    .ct-selector { max-width: 500px; }
    .badge-bbuoc  { background:#003087; color:white; font-size:11px; border-radius:4px; padding:2px 7px; }
    .badge-tuchon { background:#6c757d; color:white; font-size:11px; border-radius:4px; padding:2px 7px; }
    .hk-cell { width: 32px; text-align: center; font-size: 12px; }
</style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server">Trang chủ</a></li>
            <li class="breadcrumb-item active">Chương trình đào tạo</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

<div class="d-flex justify-content-between align-items-center mb-3">
    <h5 style="color:var(--neu-navy)" class="mb-0">📋 Chương trình đào tạo</h5>
</div>

<!-- Chọn chương trình -->
<div class="search-container mb-3">
    <div class="row g-2 align-items-end">
        <div class="col-md-6">
            <label class="form-label fw-semibold" style="font-size:13px">Chọn chương trình đào tạo</label>
            <asp:DropDownList ID="ddlCT" runat="server" CssClass="form-select ct-selector"
                AutoPostBack="true" OnSelectedIndexChanged="ddlCT_SelectedIndexChanged" />
        </div>
        <div class="col-md-3">
            <asp:Label ID="lblKhoa" runat="server" CssClass="text-muted" style="font-size:13px" />
        </div>
    </div>
</div>

<!-- BẢNG CHƯƠNG TRÌNH -->
<asp:Panel ID="pnlTable" runat="server" Visible="false">

<div class="card">
    <div class="card-header-neu d-flex justify-content-between align-items-center">
        <span>📊 Nội dung và kế hoạch giảng dạy — <asp:Label ID="lblTenCT" runat="server" /></span>
        <button class="btn btn-sm btn-light" onclick="window.print()"><i class="fa fa-print"></i> In</button>
    </div>
    <div class="table-responsive">
        <table class="table table-bordered table-sm table-ct mb-0">
            <thead>
                <tr>
                    <th rowspan="2" style="width:50px">STT</th>
                    <th colspan="2">Nội dung và kế hoạch giảng dạy</th>
                    <th rowspan="2" style="width:110px">Mã học phần</th>
                    <th rowspan="2" style="width:70px" class="text-center">Số tín chỉ</th>
                    <th colspan="8" class="text-center">Bố trí các học kỳ</th>
                    <th rowspan="2" style="width:70px" class="text-center">Học kỳ</th>
                </tr>
                <tr>
                    <th style="width:40px">STT</th>
                    <th>Tên học phần</th>
                    <th class="hk-cell">1</th>
                    <th class="hk-cell">2</th>
                    <th class="hk-cell">3</th>
                    <th class="hk-cell">4</th>
                    <th class="hk-cell">5</th>
                    <th class="hk-cell">6</th>
                    <th class="hk-cell">7</th>
                    <th class="hk-cell">8</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rpCTChiTiet" runat="server" OnItemDataBound="rpCTChiTiet_ItemDataBound">
                    <ItemTemplate>
                        <%# Container.DataItem %>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:Literal ID="ltBody" runat="server" />
            </tbody>
        </table>
    </div>
</div>

<!-- Chú thích -->
<div class="mt-3 d-flex gap-3" style="font-size:12px">
    <span><span class="badge-bbuoc">Bắt buộc</span> Học phần bắt buộc</span>
    <span><span class="badge-tuchon">Tự chọn</span> Học phần tự chọn</span>
</div>

</asp:Panel>

<asp:Panel ID="pnlEmpty" runat="server" Visible="true">
    <div class="text-center py-5 text-muted">
        <i class="fa fa-list-alt fa-3x mb-3"></i>
        <p>Vui lòng chọn chương trình đào tạo để xem nội dung.</p>
    </div>
</asp:Panel>

</asp:Content>
