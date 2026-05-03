<%@ Page Title="Tìm kiếm học phần" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" CodeFile="TimKiem.aspx.cs" Inherits="TimKiem" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
<style>
    .hp-card { border-left: 4px solid var(--neu-navy); transition: box-shadow .2s; }
    .hp-card:hover { box-shadow: 0 4px 16px rgba(0,48,135,0.15) !important; }
    .tc-badge { background: var(--neu-light); color: var(--neu-navy); border-radius: 20px; padding: 2px 10px; font-size: 12px; font-weight: 700; }
    .result-count { font-size: 14px; color: #666; }
    .filter-label { font-size: 13px; font-weight: 600; color: #444; }
</style>
</asp:Content>

<asp:Content ID="BreadcrumbContent" ContentPlaceHolderID="BreadcrumbContent" runat="server">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="~/Default.aspx" runat="server">Trang chủ</a></li>
            <li class="breadcrumb-item active">Tìm kiếm học phần</li>
        </ol>
    </nav>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

<!-- SEARCH BOX -->
<div class="search-container">
    <h5 class="mb-3" style="color:var(--neu-navy); font-weight:700">
        🔍 Tìm kiếm Học phần
    </h5>
    <div class="row g-2 align-items-end">
        <!-- Ô tìm kiếm chính với autocomplete -->
        <div class="col-md-5">
            <label class="filter-label">Từ khóa (tên / mã học phần)</label>
            <div class="input-group position-relative mt-1">
                <asp:TextBox ID="txtKeyWord" runat="server"
                    CssClass="form-control search-input"
                    placeholder="VD: Nhập môn, CNTT1116, Cơ sở dữ liệu..."
                    autocomplete="off" />
                <button type="button" class="btn btn-search" onclick="doSearch()">
                    <i class="fa fa-search"></i> Tìm
                </button>
                <div id="autocompleteList" class="autocomplete-list" style="display:none"></div>
            </div>
        </div>

        <!-- Lọc theo Khoa -->
        <div class="col-md-3">
            <label class="filter-label">Khoa / Bộ môn</label>
            <asp:DropDownList ID="ddlKhoa" runat="server" CssClass="form-select mt-1">
                <asp:ListItem Value="0" Text="-- Tất cả --" />
            </asp:DropDownList>
        </div>

        <!-- Lọc theo Số tín chỉ -->
        <div class="col-md-2">
            <label class="filter-label">Số tín chỉ</label>
            <asp:DropDownList ID="ddlTinChi" runat="server" CssClass="form-select mt-1">
                <asp:ListItem Value="0" Text="-- Tất cả --" />
                <asp:ListItem Value="2" Text="2 tín chỉ" />
                <asp:ListItem Value="3" Text="3 tín chỉ" />
                <asp:ListItem Value="4" Text="4 tín chỉ" />
                <asp:ListItem Value="10" Text="10 tín chỉ" />
            </asp:DropDownList>
        </div>

        <!-- Nút tìm -->
        <div class="col-md-2">
            <asp:Button ID="btnSearch" runat="server" Text="🔍 Tìm kiếm"
                CssClass="btn btn-neu-primary w-100 mt-1 py-2"
                OnClick="btnSearch_Click" />
        </div>
    </div>
</div>

<!-- KẾT QUẢ -->
<asp:Panel ID="pnlResult" runat="server">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <span class="result-count">
            Tìm thấy <strong><asp:Label ID="lblCount" runat="server" Text="0" /></strong> học phần
        </span>
        <div class="d-flex gap-2">
            <button type="button" class="btn btn-sm btn-neu-outline" onclick="setView('list')">
                <i class="fa fa-list"></i> Danh sách
            </button>
            <button type="button" class="btn btn-sm btn-neu-outline" onclick="setView('grid')">
                <i class="fa fa-th"></i> Lưới
            </button>
        </div>
    </div>

    <!-- VIEW: Danh sách -->
    <div id="viewList">
        <div class="card">
            <div class="card-header-neu">📚 Danh sách học phần</div>
            <div class="table-responsive">
                <asp:GridView ID="gvHocPhan" runat="server"
                    CssClass="table table-hover mb-0"
                    AutoGenerateColumns="False"
                    DataKeyNames="IDHocPhan"
                    OnRowCommand="gvHocPhan_RowCommand"
                    GridLines="None"
                    EmptyDataText="Không tìm thấy học phần phù hợp">
                    <Columns>
                        <asp:BoundField DataField="MaHocPhan" HeaderText="Mã HP"
                            ItemStyle-CssClass="fw-bold text-primary" />
                        <asp:BoundField DataField="TenTiengViet" HeaderText="Tên học phần (Tiếng Việt)" />
                        <asp:BoundField DataField="TenTiengAnh" HeaderText="Tên tiếng Anh" />
                        <asp:BoundField DataField="SoTinChi" HeaderText="Tín chỉ"
                            ItemStyle-CssClass="text-center" HeaderStyle-CssClass="text-center" />
                        <asp:BoundField DataField="TenKhoa" HeaderText="Khoa" />
                        <asp:TemplateField HeaderText="Chi tiết" ItemStyle-CssClass="text-center">
                            <ItemTemplate>
                                <asp:LinkButton ID="lbDetail" runat="server"
                                    CommandName="XemChiTiet"
                                    CommandArgument='<%# Eval("IDHocPhan") %>'
                                    CssClass="btn btn-sm btn-neu-outline">
                                    <i class="fa fa-eye"></i> Xem
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <!-- VIEW: Lưới (card) -->
    <div id="viewGrid" style="display:none">
        <asp:Repeater ID="rpHocPhan" runat="server">
            <HeaderTemplate><div class="row g-3"></HeaderTemplate>
            <ItemTemplate>
                <div class="col-md-4">
                    <div class="card hp-card h-100">
                        <div class="card-body p-3">
                            <div class="d-flex justify-content-between align-items-start">
                                <span class="badge-ma"><%# Eval("MaHocPhan") %></span>
                                <span class="tc-badge"><%# Eval("SoTinChi") %> TC</span>
                            </div>
                            <h6 class="mt-2 mb-1" style="color:var(--neu-navy)">
                                <%# Eval("TenTiengViet") %>
                            </h6>
                            <p class="text-muted mb-2" style="font-size:12px">
                                <%# Eval("TenTiengAnh") %>
                            </p>
                            <p class="mb-2" style="font-size:12px">
                                <i class="fa fa-building text-secondary"></i>
                                <%# Eval("TenKhoa") %>
                            </p>
                            <a href='ChiTietHocPhan.aspx?id=<%# Eval("IDHocPhan") %>'
                               class="btn btn-sm btn-neu-primary w-100">
                                <i class="fa fa-eye"></i> Xem chi tiết
                            </a>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
            <FooterTemplate></div></FooterTemplate>
        </asp:Repeater>
    </div>
</asp:Panel>

</asp:Content>

<asp:Content ID="ScriptContent" ContentPlaceHolderID="ScriptContent" runat="server">
<script>
    // ---- Autocomplete ----
    var acTimeout;
    var txtKW = document.getElementById('<%= txtKeyWord.ClientID %>');
    var acList = document.getElementById('autocompleteList');

    txtKW.addEventListener('input', function () {
        clearTimeout(acTimeout);
        var q = this.value.trim();
        if (q.length < 2) { acList.style.display = 'none'; return; }
        acTimeout = setTimeout(function () { fetchSuggest(q); }, 250);
    });

    function fetchSuggest(q) {
        fetch('Handler/SearchHandler.ashx?q=' + encodeURIComponent(q))
            .then(r => r.json())
            .then(data => {
                acList.innerHTML = '';
                if (!data.length) { acList.style.display = 'none'; return; }
                data.forEach(function (item) {
                    var div = document.createElement('div');
                    div.className = 'autocomplete-item';
                    div.innerHTML =
                        '<div class="item-code">' + item.ma + ' - ' + item.ten + '</div>' +
                        '<div class="item-type">Học phần</div>';
                    div.onclick = function () {
                        txtKW.value = item.ma;
                        acList.style.display = 'none';
                        document.getElementById('<%= btnSearch.ClientID %>').click();
                    };
                    acList.appendChild(div);
                });
                acList.style.display = 'block';
            });
    }

    document.addEventListener('click', function (e) {
        if (!e.target.closest('.input-group')) acList.style.display = 'none';
    });

    function doSearch() {
        document.getElementById('<%= btnSearch.ClientID %>').click();
    }

    // ---- Toggle view ----
    function setView(v) {
        document.getElementById('viewList').style.display = v === 'list' ? '' : 'none';
        document.getElementById('viewGrid').style.display = v === 'grid' ? '' : 'none';
    }
</script>
</asp:Content>
