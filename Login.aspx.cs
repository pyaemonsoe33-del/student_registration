using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

namespace StudentRegistration_Form
{
    public partial class Login : System.Web.UI.Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string enteredEmail = txtEmail.Text;
            string enteredPassword = txtPassword.Text;

            int studentId = GetStudentID(enteredEmail, enteredPassword);

            if (studentId > 0)
            {
                Session["student_id"] = studentId;

                Response.Redirect("Attendance.aspx"); 
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(),
                    "fail", "alert('Invalid email or password');", true);
            }
        }

  
        private int GetStudentID(string email, string password)
        {
            string cs = ConfigurationManager.ConnectionStrings["StudentDBConnection"].ConnectionString;

            string hashedPassword = ComputeSha256Hash(password);

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"SELECT student_id 
                                 FROM students_table1 
                                 WHERE email = @Email 
                                 AND user_password = @Password";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);

                con.Open();
                object result = cmd.ExecuteScalar();

            
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }

       
        private string ComputeSha256Hash(string rawData)
        {
            using (SHA256 sha256Hash = SHA256.Create())
            {
                byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
                StringBuilder builder = new StringBuilder();
                foreach (byte b in bytes)
                {
                    builder.Append(b.ToString("x2"));
                }
                return builder.ToString();
            }
        }
    }
}
