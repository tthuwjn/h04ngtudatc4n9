using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using QuanLyHocPhan.App_Code;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Nếu đã đăng nhập rồi thì chuyển về trang admin
        if (User.Identity.IsAuthenticated)
            Response.Redirect("~/Admin/Default.aspx");
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string username = txtUsername.Text.Trim();
        string password = DBHelper.HashPassword(txtPassword.Text.Trim());

        var p = new SqlParameter[]
        {
            new SqlParameter("@TenDangNhap", username),
            new SqlParameter("@MatKhauHash", password)
        };

        DataTable dt = DBHelper.ExecuteSPTable("sp_DangNhap", p);

        if (dt.Rows.Count > 0)
        {
            // Đăng nhập thành công
            FormsAuthentication.SetAuthCookie(username, false);
            Session["UserID"]  = dt.Rows[0]["IDNguoiDung"];
            Session["HoTen"]   = dt.Rows[0]["HoTen"].ToString();
            Session["VaiTro"]  = dt.Rows[0]["VaiTro"].ToString();

            Response.Redirect("~/Admin/Default.aspx");
        }
        else
        {
            pnlError.Visible = true;
            lblError.Text    = "Tên đăng nhập hoặc mật khẩu không đúng!";
        }
    }
}
