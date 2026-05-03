using System;
using System.Data.SqlClient;
using System.Web.UI;
using QuanLyHocPhan.App_Code;

public partial class _Default : Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStats();
            LoadRecentHP();
        }
    }

    private void LoadStats()
    {
        using (var conn = DBHelper.GetConnection())
        {
            conn.Open();
            lblHP.Text  = new SqlCommand("SELECT COUNT(*) FROM HocPhan WHERE IsActive=1", conn).ExecuteScalar().ToString();
            lblKhoa.Text = new SqlCommand("SELECT COUNT(*) FROM Khoa WHERE IsActive=1", conn).ExecuteScalar().ToString();
            lblCT.Text  = new SqlCommand("SELECT COUNT(*) FROM ChuongTrinh WHERE IsActive=1", conn).ExecuteScalar().ToString();
        }
    }

    private void LoadRecentHP()
    {
        var dt = DBHelper.ExecuteSPTable("sp_TimKiemHocPhan",
            new SqlParameter("@KeyWord",   System.DBNull.Value),
            new SqlParameter("@IDKhoa",    System.DBNull.Value),
            new SqlParameter("@SoTinChi",  System.DBNull.Value),
            new SqlParameter("@MaHocPhan", System.DBNull.Value));

        gvHP.DataSource = dt;
        gvHP.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string kw = txtSearch.Text.Trim();
        if (!string.IsNullOrEmpty(kw))
            Response.Redirect("TimKiem.aspx?q=" + Server.UrlEncode(kw));
        else
            Response.Redirect("TimKiem.aspx");
    }
}
