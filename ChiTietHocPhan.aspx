<%@ Page Title="Chi tiết học phần" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="ChiTietHocPhan.aspx.cs" Inherits="ChiTietHocPhan" %>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
<style>
    .hp-header { background: var(--neu-navy); color: white; border-radius: 8px; padding: 24px 32px; margin-bottom: 20px; }
    .hp-icon { width: 60px; height: 60px; background: rgba(255,255,255,0.15); border-radius: 12px; display:flex; align-items:center; justify-content:center; font-size:28px; }
    .info-row { display: flex; border-bottom: 1px solid #f0f0f0; padding: 8px 0; }
    .info-row .label { width: 260px; font-weight: 600; color: #555; font-size: 14px; flex-shrink: 0; }
    .info-row .value { font-size: 14px; }
    .section-title { background: var(--neu-light); color: var(--neu-navy); font-weight: 700; padding: 10px 16px; border-radius: 6px; margin-bottom: 12px; font-size: 14px; }
    .toolbar { background: white; border-radius: 8px; padding: 12px 16px; margin-bottom: 16px; display: flex; gap: 8px; box-shadow: 0 1px 4px rgba(0,0,0,0.1); }
</style>

<!-- Toolbar -->
<div class="toolbar">
    <a href="TimKiem.aspx" class="btn btn-sm btn-neu-outline"><i class="fa fa-arrow-left"></i> Quay lại</a>
    <asp:HyperLink ID="lnkEdit" runat="server" CssClass="btn btn-sm btn-warning" Visible="false">
        <i class="fa fa-edit"></i> Chỉnh sửa
    </asp:HyperLink>
    <button class="btn btn-sm btn-neu-outline ms-auto" onclick="window.print()"><i class="fa fa-print"></i> In</button>
</div>

<asp:Panel ID="pnlNotFound" runat="server" Visible="false">
    <div class="alert alert-warning">Không tìm thấy học phần.</div>
</asp:Panel>

<asp:Panel ID="pnlContent" runat="server">

<!-- Header học phần -->
<div class="hp-header">
    <div class="d-flex align-items-center gap-3 mb-2">
        <div class="hp-icon">📚</div>
        <div>
            <h3 class="mb-0"><asp:Label ID="lblTenViet" runat="server" /></h3>
            <div style="opacity:.8; font-size:15px"><asp:Label ID="lblTenAnh" runat="server" /></div>
        </div>
    </div>
    <div style="font-size:14px; opacity:.8">
        <asp:Label ID="lblKhoa" runat="server" />
    </div>
</div>

<!-- Toolbar phiên bản (giống NEU) -->
<div class="mb-3 d-flex gap-2 flex-wrap">
    <span class="badge bg-secondary">Phiên bản: K66 - 2024</span>
    <span class="badge bg-primary"><i class="fa fa-info-circle"></i> Thông tin</span>
</div>

<div class="row g-3">
    <!-- CỘT TRÁI: Thông tin tổng quát -->
    <div class="col-md-6">
        <div class="card">
            <div class="card-header-neu">1. THÔNG TIN TỔNG QUÁT</div>
            <div class="card-body">
                <div class="info-row">
                    <span class="label">Tên học phần (tiếng Việt):</span>
                    <span class="value fw-bold"><asp:Label ID="lblTV" runat="server" /></span>
                </div>
                <div class="info-row">
                    <span class="label">Tên học phần (tiếng Anh):</span>
                    <span class="value"><asp:Label ID="lblTA" runat="server" /></span>
                </div>
                <div class="info-row">
                    <span class="label">Trình độ đào tạo:</span>
                    <span class="value"><asp:Label ID="lblTrinh" runat="server" /></span>
                </div>
                <div class="info-row">
                    <span class="label">Mã số học phần:</span>
                    <span class="value"><span class="badge-ma"><asp:Label ID="lblMa" runat="server" /></span></span>
                </div>
                <div class="info-row">
                    <span class="label">Số tín chỉ:</span>
                    <span class="value fw-bold fs-5 text-primary"><asp:Label ID="lblTC" runat="server" /></span>
                </div>
                <div class="info-row">
                    <span class="label">Khoa:</span>
                    <span class="value"><asp:Label ID="lblKhoaInfo" runat="server" /></span>
                </div>
                <div class="info-row">
                    <span class="label">Mô tả:</span>
                    <span class="value"><asp:Label ID="lblMoTa" runat="server" /></span>
                </div>
            </div>
        </div>
    </div>

    <!-- CỘT PHẢI: Đánh giá -->
    <div class="col-md-6">
        <div class="card">
            <div class="card-header-neu">5. ĐÁNH GIÁ HỌC PHẦN</div>
            <div class="card-body p-0">
                <asp:GridView ID="gvDanhGia" runat="server"
                    CssClass="table table-sm mb-0"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="STT" HeaderText="STT" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="HinhThucDanhGia" HeaderText="Hình thức đánh giá" />
                        <asp:BoundField DataField="TyLe" HeaderText="Tỷ lệ (%)" ItemStyle-CssClass="text-center fw-bold" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- MỤC TIÊU -->
    <div class="col-12">
        <div class="card">
            <div class="card-header-neu">2. MỤC TIÊU HỌC PHẦN</div>
            <div class="card-body p-0">
                <asp:GridView ID="gvMucTieu" runat="server"
                    CssClass="table table-sm mb-0"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="MaMucTieu" HeaderText="Mã" ItemStyle-CssClass="fw-bold text-primary" />
                        <asp:BoundField DataField="NoiDung" HeaderText="Nội dung" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- CHUẨN ĐẦU RA -->
    <div class="col-12">
        <div class="card">
            <div class="card-header-neu">3. CHUẨN ĐẦU RA (CLOs)</div>
            <div class="card-body p-0">
                <asp:GridView ID="gvCDR" runat="server"
                    CssClass="table table-sm mb-0"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="MaChuanDauRa" HeaderText="Mã" ItemStyle-CssClass="fw-bold text-success" />
                        <asp:BoundField DataField="NoiDung" HeaderText="Nội dung" />
                        <asp:BoundField DataField="LoaiChuanDauRa" HeaderText="Loại" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- NỘI DUNG GIẢNG DẠY -->
    <div class="col-12">
        <div class="card">
            <div class="card-header-neu">4. NỘI DUNG VÀ KẾ HOẠCH GIẢNG DẠY</div>
            <div class="card-body p-0">
                <asp:GridView ID="gvNoiDung" runat="server"
                    CssClass="table table-sm mb-0"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="STT" HeaderText="STT" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="TenChuong" HeaderText="Tên chương" />
                        <asp:BoundField DataField="SoTietLyThuyet" HeaderText="LT" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="SoTietThucHanh" HeaderText="TH" ItemStyle-CssClass="text-center" />
                        <asp:BoundField DataField="SoTietTuHoc" HeaderText="Tự học" ItemStyle-CssClass="text-center" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- TÀI LIỆU -->
    <div class="col-12">
        <div class="card">
            <div class="card-header-neu">6. TÀI LIỆU HỌC TẬP</div>
            <div class="card-body p-0">
                <asp:GridView ID="gvTaiLieu" runat="server"
                    CssClass="table table-sm mb-0"
                    AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="LoaiTaiLieu" HeaderText="Loại" />
                        <asp:BoundField DataField="TenTaiLieu" HeaderText="Tên tài liệu" />
                        <asp:BoundField DataField="TacGia" HeaderText="Tác giả" />
                        <asp:BoundField DataField="NamXuatBan" HeaderText="Năm" ItemStyle-CssClass="text-center" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

</div><!-- end row -->
</asp:Panel>
</asp:Content>
