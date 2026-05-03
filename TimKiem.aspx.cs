using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using QuanLyHocPhan.App_Code;

public partial class TimKiem : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadKhoa();
            // Nếu có query string ?q=... thì tự search
            string q = Request.QueryString["q"];
            if (!string.IsNullOrEmpty(q))
            {
                txtKeyWord.Text = q;
                DoSearch();
            }
            else
            {
                DoSearch(); // Hiển thị tất cả lúc đầu
            }
        }
    }

    private void LoadKhoa()
    {
        var dt = DBHelper.ExecuteSPTable("sp_TimKiemHocPhan");
        // Lấy danh sách khoa riêng
        var dtKhoa = DBHelper.ExecuteSPTable("sp_TimKiemHocPhan");
        // Dùng câu query đơn giản hơn:
        using (var conn = DBHelper.GetConnection())
        {
            var cmd = new System.Data.SqlClient.SqlCommand(
                "SELECT IDKhoa, TenKhoa FROM Khoa WHERE IsActive=1 ORDER BY TenKhoa", conn);
            var da = new SqlDataAdapter(cmd);
            var ds = new DataSet();
            conn.Open();
            da.Fill(ds);
            if (ds.Tables.Count > 0)
            {
                ddlKhoa.DataSource = ds.Tables[0];
                ddlKhoa.DataTextField = "TenKhoa";
                ddlKhoa.DataValueField = "IDKhoa";
                ddlKhoa.DataBind();
                ddlKhoa.Items.Insert(0, new ListItem("-- Tất cả --", "0"));
            }
        }
    }

    private void DoSearch()
    {
        int idKhoa    = ddlKhoa.SelectedValue   == "0" ? 0 : int.Parse(ddlKhoa.SelectedValue);
        int soTinChi  = ddlTinChi.SelectedValue  == "0" ? 0 : int.Parse(ddlTinChi.SelectedValue);
        string keyword = txtKeyWord.Text.Trim();

        var p = new SqlParameter[]
        {
            new SqlParameter("@KeyWord",  string.IsNullOrEmpty(keyword) ? (object)DBNull.Value : keyword),
            new SqlParameter("@IDKhoa",   idKhoa   == 0 ? (object)DBNull.Value : idKhoa),
            new SqlParameter("@SoTinChi", soTinChi == 0 ? (object)DBNull.Value : soTinChi),
            new SqlParameter("@MaHocPhan", DBNull.Value)
        };

        var dt = DBHelper.ExecuteSPTable("sp_TimKiemHocPhan", p);

        lblCount.Text = dt.Rows.Count.ToString();

        // Bind GridView
        gvHocPhan.DataSource = dt;
        gvHocPhan.DataBind();

        // Bind Repeater (card view)
        rpHocPhan.DataSource = dt;
        rpHocPhan.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        DoSearch();
    }

    protected void gvHocPhan_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "XemChiTiet")
        {
            Response.Redirect("ChiTietHocPhan.aspx?id=" + e.CommandArgument);
        }
    }
}
