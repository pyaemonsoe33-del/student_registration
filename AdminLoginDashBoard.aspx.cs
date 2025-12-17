using System;
using System.Data;
using System.Data.SqlClient;

namespace StudentRegistration_Form
{
    public partial class AdminLoginDashBoard : System.Web.UI.Page
    {
        string connStr = @"Server=MULAN;Database=Students;Trusted_Connection=True;";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Admin"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindGridMonthly();
            }
        }
        private void BindGridMonthly(string nameFilter = "")
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string sql = @"
                    SELECT s.student_id, s.student_name, s.dob, s.gender, s.course, s.mobile, s.email, s.address,
                           a.attendance_date, a.time_in, a.time_out, a.status
                    FROM dbo.students_table1 s
                    LEFT JOIN dbo.attendance_table a ON s.student_id = a.student_id
                    WHERE (a.attendance_date IS NULL OR 
                           (DATEPART(MONTH, a.attendance_date) = DATEPART(MONTH, GETDATE()) 
                            AND DATEPART(YEAR, a.attendance_date) = DATEPART(YEAR, GETDATE())))";

                if (!string.IsNullOrEmpty(nameFilter))
                    sql += " AND s.student_name LIKE @Name";

                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    if (!string.IsNullOrEmpty(nameFilter))
                        cmd.Parameters.AddWithValue("@Name", "%" + nameFilter + "%");

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvAdminDashboard.DataSource = dt;
                    gvAdminDashboard.DataBind();
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string name = txtSearchName.Text.Trim();
            BindGridMonthly(name);
        }
    }
}
