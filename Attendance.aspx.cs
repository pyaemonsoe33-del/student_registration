using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace StudentRegistration_Form
{
    public partial class Attendance : System.Web.UI.Page
    {
        string strCon = ConfigurationManager.ConnectionStrings["StudentDBConnection"].ConnectionString;
        int studentId; 

        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (Session["student_id"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            studentId = Convert.ToInt32(Session["student_id"]);

            if (!IsPostBack)
                BindAttendanceGrid();
        }

        protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
        {
            string status = ddlStatus.SelectedValue;
            txtTimeIn.Enabled = txtTimeOut.Enabled = (status != "Absent");
            if (status == "Absent") { txtTimeIn.Text = txtTimeOut.Text = ""; }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            DateTime today = DateTime.Today;
            string timeIn = txtTimeIn.Text;
            string timeOut = txtTimeOut.Text;
            string status = ddlStatus.SelectedValue;

            using (SqlConnection con = new SqlConnection(strCon))
            {
                con.Open();

                string checkQuery = "SELECT COUNT(*) FROM attendance_table WHERE student_id=@student_id AND attendance_date=@attendance_date";
                SqlCommand cmdCheck = new SqlCommand(checkQuery, con);
                cmdCheck.Parameters.AddWithValue("@student_id", studentId);
                cmdCheck.Parameters.AddWithValue("@attendance_date", today);
                int exists = Convert.ToInt32(cmdCheck.ExecuteScalar());

                if (exists == 0)
                {
                    string insertQuery = "INSERT INTO attendance_table (student_id, attendance_date, time_in, time_out, status) VALUES (@student_id,@attendance_date,@time_in,@time_out,@status)";
                    SqlCommand cmdInsert = new SqlCommand(insertQuery, con);
                    cmdInsert.Parameters.AddWithValue("@student_id", studentId);
                    cmdInsert.Parameters.AddWithValue("@attendance_date", today);
                    cmdInsert.Parameters.AddWithValue("@time_in", string.IsNullOrEmpty(timeIn) ? DBNull.Value : (object)timeIn);
                    cmdInsert.Parameters.AddWithValue("@time_out", string.IsNullOrEmpty(timeOut) ? DBNull.Value : (object)timeOut);
                    cmdInsert.Parameters.AddWithValue("@status", status);
                    cmdInsert.ExecuteNonQuery();
                }
                else
                {
                    string updateQuery = "UPDATE attendance_table SET time_in=@time_in, time_out=@time_out, status=@status WHERE student_id=@student_id AND attendance_date=@attendance_date";
                    SqlCommand cmdUpdate = new SqlCommand(updateQuery, con);
                    cmdUpdate.Parameters.AddWithValue("@time_in", string.IsNullOrEmpty(timeIn) ? DBNull.Value : (object)timeIn);
                    cmdUpdate.Parameters.AddWithValue("@time_out", string.IsNullOrEmpty(timeOut) ? DBNull.Value : (object)timeOut);
                    cmdUpdate.Parameters.AddWithValue("@status", status);
                    cmdUpdate.Parameters.AddWithValue("@student_id", studentId);
                    cmdUpdate.Parameters.AddWithValue("@attendance_date", today);
                    cmdUpdate.ExecuteNonQuery();
                }
            }

            BindAttendanceGrid();
            ClearForm();

            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "submitSuccess",
                "Swal.fire({ icon: 'success', title: 'Submitted', text: 'Attendance saved successfully!', timer: 2000, showConfirmButton: false });",
                true
            );
        }

        
        protected void btnClear_Click(object sender, EventArgs e) => ClearForm();
        private void ClearForm()
        {
            txtTimeIn.Text = txtTimeOut.Text = "";
            ddlStatus.SelectedIndex = 0;
            txtTimeIn.Enabled = txtTimeOut.Enabled = true;
        }

       
        private void BindAttendanceGrid()
        {
            using (SqlConnection con = new SqlConnection(strCon))
            {
                con.Open();
                string query = "SELECT attendance_id, attendance_date, time_in, time_out, status FROM attendance_table WHERE student_id=@student_id ORDER BY attendance_date DESC";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@student_id", studentId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvAttendance.DataSource = dt;
                gvAttendance.DataBind();
            }
        }

       
        protected void gvAttendance_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int attendanceId = Convert.ToInt32(gvAttendance.DataKeys[e.RowIndex].Value);
            using (SqlConnection con = new SqlConnection(strCon))
            {
                con.Open();
                string query = "DELETE FROM attendance_table WHERE attendance_id=@attendance_id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@attendance_id", attendanceId);
                cmd.ExecuteNonQuery();
            }
            BindAttendanceGrid();
        }

        
        protected void gvAttendance_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "InstantUpdate")
            {
                int attendanceId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(strCon))
                {
                    con.Open();

                    string query = "UPDATE attendance_table SET status=@status WHERE attendance_id=@attendance_id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@status", "Present"); 
                    cmd.Parameters.AddWithValue("@attendance_id", attendanceId);
                    cmd.ExecuteNonQuery();
                }

                BindAttendanceGrid();

                ScriptManager.RegisterStartupScript(
                    this,
                    this.GetType(),
                    "instantUpdateSuccess",
                    "Swal.fire({ icon: 'success', title: 'Updated', text: 'Attendance updated successfully!', timer: 2000, showConfirmButton: false });",
                    true
                );
            }
        }
    }
}
