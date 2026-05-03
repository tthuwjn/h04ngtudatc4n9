using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using QuanLyHocPhan.App_Code;

public partial class ChuongTrinh : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDanhSachCT();

            // Nếu có ?id= thì tự load
            int id = 0;
            if (int.TryParse(Request.QueryString["id"], out id) && id > 0)
            {
                ddlCT.SelectedValue = id.ToString();
                LoadChiTietCT(id);
            }
        }
    }

    private void LoadDanhSachCT()
    {
        using (var conn = DBHelper.GetConnection())
        {
            var cmd = new SqlCommand(
                "SELECT IDChuongTrinh, TenChuongTrinh FROM ChuongTrinh WHERE IsActive=1 ORDER BY NamApDung DESC", conn);
            conn.Open();
            var da = new SqlDataAdapter(cmd);
            var ds = new DataSet();
            da.Fill(ds);
            ddlCT.DataSource      = ds.Tables[0];
            ddlCT.DataTextField   = "TenChuongTrinh";
            ddlCT.DataValueField  = "IDChuongTrinh";
            ddlCT.DataBind();
            ddlCT.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Chọn chương trình --", "0"));
        }
    }

    protected void ddlCT_SelectedIndexChanged(object sender, EventArgs e)
    {
        int id = 0;
        if (int.TryParse(ddlCT.SelectedValue, out id) && id > 0)
            LoadChiTietCT(id);
        else
        {
            pnlTable.Visible = false;
            pnlEmpty.Visible = true;
        }
    }

    private void LoadChiTietCT(int idCT)
    {
        var p  = new SqlParameter[] { new SqlParameter("@IDChuongTrinh", idCT) };
        var ds = DBHelper.ExecuteSP("sp_GetChuongTrinh", p);

        if (ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
        {
            pnlTable.Visible = false;
            pnlEmpty.Visible = true;
            return;
        }

        // Thông tin chương trình
        DataRow rCT = ds.Tables[0].Rows[0];
        lblTenCT.Text = rCT["TenChuongTrinh"].ToString();
        lblKhoa.Text  = "Khoa: " + rCT["TenKhoa"].ToString();

        // Build HTML bảng
        if (ds.Tables.Count > 1)
            BuildTableBody(ds.Tables[1]);

        pnlTable.Visible = true;
        pnlEmpty.Visible = false;
    }

    private void BuildTableBody(DataTable dt)
    {
        // dt có cột: IDNhom, STT(nhom), TenNhom, SoTinChiToiThieu,
        //            MaHocPhan, TenTiengViet, SoTinChi, STT_CT, HocKy, LoaiHocPhan

        var sb = new StringBuilder();
        int  currentNhom = -1;
        int  sttNhom = 0;
        int  globalSTT = 0;

        foreach (DataRow r in dt.Rows)
        {
            int idNhom = Convert.ToInt32(r["IDNhom"]);

            // Nếu đổi nhóm → in dòng nhóm
            if (idNhom != currentNhom)
            {
                currentNhom = idNhom;
                sttNhom = 0;
                string tenNhom = r["TenNhom"].ToString();
                string soTC    = r["SoTinChiToiThieu"].ToString();
                sb.AppendLine($@"<tr class='nhom-header'>
                    <td colspan='3'>{tenNhom}</td>
                    <td></td>
                    <td class='text-center fw-bold'>{soTC}</td>
                    <td colspan='9'></td>
                </tr>");
            }

            // Nếu không có học phần (nhóm rỗng)
            if (string.IsNullOrEmpty(r["MaHocPhan"]?.ToString())) continue;

            sttNhom++;
            globalSTT++;
            string ma    = r["MaHocPhan"].ToString();
            string ten   = r["TenTiengViet"].ToString();
            string tc    = r["SoTinChi"].ToString();
            string loai  = r["LoaiHocPhan"].ToString();
            int    hocky = r["HocKy"] == DBNull.Value ? 0 : Convert.ToInt32(r["HocKy"]);

            // Ô học kỳ 1-8
            var hkCells = new StringBuilder();
            for (int hk = 1; hk <= 8; hk++)
                hkCells.Append($"<td class='hk-cell'>{(hocky == hk ? "●" : "")}</td>");

            string badgeClass = loai == "Tự chọn" ? "badge-tuchon" : "";
            string hkText     = hocky > 0 ? hocky.ToString() : "";

            sb.AppendLine($@"<tr>
                <td class='text-center'>{globalSTT}</td>
                <td class='text-center'>{sttNhom}</td>
                <td>
                    <a href='ChiTietHocPhan.aspx?id={r["IDHocPhan"]}' class='ma-link'>
                        {ten}
                    </a>
                    {(loai == "Tự chọn" ? "<span class='badge-tuchon ms-1'>TC</span>" : "")}
                </td>
                <td><a href='ChiTietHocPhan.aspx?id={r["IDHocPhan"]}' class='ma-link'>{ma}</a></td>
                <td class='text-center'>{tc}</td>
                {hkCells}
                <td class='text-center'>{hkText}</td>
            </tr>");
        }

        ltBody.Text = sb.ToString();
    }
}
