using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using QuanLyHocPhan.App_Code;

public partial class ChiTietHocPhan : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            int id = 0;
            if (!int.TryParse(Request.QueryString["id"], out id) || id <= 0)
            {
                pnlNotFound.Visible = true;
                pnlContent.Visible  = false;
                return;
            }
            LoadChiTiet(id);

            // Chỉ hiện nút Edit nếu là Admin
            if (User.Identity.IsAuthenticated)
            {
                lnkEdit.Visible     = true;
                lnkEdit.NavigateUrl = "~/Admin/QuanLyHocPhan/FormHocPhan.aspx?id=" + id;
            }
        }
    }

    private void LoadChiTiet(int id)
    {
        var p  = new SqlParameter[] { new SqlParameter("@IDHocPhan", id) };
        var ds = DBHelper.ExecuteSP("sp_GetChiTietHocPhan", p);

        if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
        {
            pnlNotFound.Visible = true;
            pnlContent.Visible  = false;
            return;
        }

        DataRow r = ds.Tables[0].Rows[0];

        // Thông tin chính
        string ten   = r["TenTiengViet"].ToString();
        string tenA  = r["TenTiengAnh"].ToString();
        string khoa  = r["TenKhoa"].ToString();

        Title = ten + " - Quản lý Học phần";

        lblTenViet.Text     = ten;
        lblTenAnh.Text      = tenA;
        lblKhoa.Text        = "Khoa " + khoa;
        lblTV.Text          = ten;
        lblTA.Text          = tenA;
        lblTrinh.Text       = r["TrianhDoDaoTao"].ToString();
        lblMa.Text          = r["MaHocPhan"].ToString();
        lblTC.Text          = r["SoTinChi"].ToString();
        lblKhoaInfo.Text    = khoa;
        lblMoTa.Text        = r["MoTa"].ToString();

        // Mục tiêu
        if (ds.Tables.Count > 1) { gvMucTieu.DataSource = ds.Tables[1]; gvMucTieu.DataBind(); }
        // Chuẩn đầu ra
        if (ds.Tables.Count > 2) { gvCDR.DataSource     = ds.Tables[2]; gvCDR.DataBind(); }
        // Nội dung giảng dạy
        if (ds.Tables.Count > 3) { gvNoiDung.DataSource = ds.Tables[3]; gvNoiDung.DataBind(); }
        // Tài liệu
        if (ds.Tables.Count > 4) { gvTaiLieu.DataSource = ds.Tables[4]; gvTaiLieu.DataBind(); }
        // Đánh giá
        if (ds.Tables.Count > 5) { gvDanhGia.DataSource = ds.Tables[5]; gvDanhGia.DataBind(); }
    }
}
