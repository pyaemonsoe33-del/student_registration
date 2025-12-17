using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace StudentRegistration_Form
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string dobString = txtDOB.Text;
            string gender = ddlGender.SelectedValue;
            string course = ddlCourse.SelectedValue;
            string mobile = txtMobile.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;
            string address = txtAddress.Text.Trim();

            
            if (string.IsNullOrWhiteSpace(name))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "warn", "alert('Please enter your Name');", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "warn", "alert('Please enter your Email');", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "warn", "alert('Please enter your Password');", true);
                return;
            }


            
            string hashedPassword = ComputeSha256Hash(password);

            string cs = ConfigurationManager.ConnectionStrings["StudentDBConnection"].ConnectionString;
            string query = @"INSERT INTO students_table1
                             (student_name, dob, gender, course, mobile, email, user_password, address)
                             VALUES
                             (@Student_Name, @DOB, @Gender, @Course, @Mobile, @Email, @Password, @Address)";

            using (SqlConnection con = new SqlConnection(cs))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Student_Name", name);
                cmd.Parameters.AddWithValue("@DOB", DateTime.TryParse(dobString, out DateTime dob) ? dob : (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@Gender", gender);
                cmd.Parameters.AddWithValue("@Course", course);
                cmd.Parameters.AddWithValue("@Mobile", mobile);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", hashedPassword);
                cmd.Parameters.AddWithValue("@Address", address);

                try
                {
                    var addr = new System.Net.Mail.MailAddress(email);
                }
                catch
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "warn",
                        "alert('Invalid Email format');", true);
                    return;
                }

                try
                {
                    con.Open();
                    cmd.ExecuteNonQuery();

                  
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "success",
                        "alert('Registration Successful'); window.location='Login.aspx';", true);
                }
                catch (Exception students_table1)
                {
                    
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "error",
                        $"alert('Registration Failed: {students_table1.Message.Replace("'", "")}');", true);
                }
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

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ddlGender.Items.Clear();
                ddlGender.Items.Add(new ListItem("Male", "Male"));
                ddlGender.Items.Add(new ListItem("Female", "Female"));
                ddlGender.Items.Add(new ListItem("Other", "Other"));

                ddlCourse.Items.Clear();
                ddlCourse.Items.Add(new ListItem("Computer Science", "Computer Science"));
                ddlCourse.Items.Add(new ListItem("Software Engineering", "Software Engineering"));
                ddlCourse.Items.Add(new ListItem("Hardware Engineering", "Hardware Engineering"));
                ddlCourse.Items.Add(new ListItem("Business", "Business"));
                ddlCourse.Items.Add(new ListItem("C#", "C#"));
                ddlCourse.Items.Add(new ListItem("HTML/CSS", "HTML/CSS"));
                ddlCourse.Items.Add(new ListItem("Java", "Java"));
            }
            else
            {
                txtPassword.Attributes["value"] = txtPassword.Text;
            }
        }

    }
}

