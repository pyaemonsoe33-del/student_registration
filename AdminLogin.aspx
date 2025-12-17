<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="StudentRegistration_Form.AdminLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --dark-bg:white;
            --dark-azure: #0b5a7e; 
            --azure: #117cef;
            --light-text:#0e6e9a;
            --light-gray-bg: #c2c2c2; 
            --dark-form-bg: #bdbbbb;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: var(--light-gray-bg); 
            color: #333;
        }

        .card {
            background-color: var(--dark-form-bg);
            color: var(--light-text);
        }

        .form-control {
            background-color: var(--dark-bg);
            border: 1px solid var(--azure);
            color: var(--light-text);
        }

        .form-control:focus {
            background-color: var(--dark-bg);
            border-color: #0056b3;
            box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.25);
        }

        .btn-primary {
            background-color: #0e6e9a;
            color: white;
        }

        .btn-primary:hover {
            background-color: white;
            color: #0e6e9a;
            border: 1px solid #0e6e9a;
        }

        .navbar-custom {
            background-color: var(--dark-azure) !important;
        }

        .navbar-custom .nav-link {
            color: white !important;
        }

        .footer-bottom {
            background-color: #0b5a7e; /* dark azure */
            color: white;
            text-align: center;
            padding: 15px 0;
            font-size: 14px;
            position: fixed;   
            bottom: 0;
            left: 0;
            width: 100%;
            box-shadow: 0 -2px 5px rgba(0,0,0,0.1);
            z-index: 1000;
        }

        .footer-bottom a {
            color: white;
            text-decoration: none;
        }

        .footer-bottom a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

       
        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">
                    <img src="/image/logo2.png" alt="Logo" style="width:80px; height:80px;" />
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link active" href="HomePage.aspx">Home</a></li>
                        <li class="nav-item"><a class="nav-link" href="AdminLoginDashboard.aspx">Admin Dashboard</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        
        <div class="container d-flex justify-content-center align-items-center" style="height:80vh">
            <div class="card p-4 shadow" style="width:350px">
                <h4 class="text-center mb-3">Admin Login</h4>

                <asp:TextBox ID="txtUsername" runat="server"
                    CssClass="form-control mb-3" Placeholder="Username" />

                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"
                    CssClass="form-control mb-3" Placeholder="Password" />

                <asp:Button ID="btnLogin" runat="server"
                    Text="Login" CssClass="btn btn-primary w-100"
                    OnClick="btnLogin_Click" />

                <asp:Label ID="lblMsg" runat="server"
                    CssClass="text-danger mt-2 d-block text-center" />
            </div>
        </div>

        <div class="footer-bottom">
            © <%: DateTime.Now.Year %> SmartTech College. All Rights Reserved.
        </div>

    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
