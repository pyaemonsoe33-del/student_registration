using System;

namespace StudentRegistration_Form
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMsg.Text = "";
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (username == "admin" && password == "admin123")
            {
                Session["Admin"] = "admin";
                Response.Redirect("AdminLoginDashBoard.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid admin username or password!";
            }
        }
    }
}
