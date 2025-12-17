<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs"
    Inherits="StudentRegistration_Form.HomePage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>HomePage</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />

    <style>
        :root {
            --dark-azure: #0b5a7e;
            --azure: #117cef;
            --light-gray-bg: #f2f2f2;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: var(--light-gray-bg);
            margin: 0;
        }

        .navbar-custom {
            background-color: var(--dark-azure);
        }

        .navbar-custom .nav-link {
            color: white !important;
            margin-right: 10px;
        }

        .navbar-custom .nav-link:hover {
            background-color: rgba(255,255,255,0.2);
            border-radius: 5px;
        }

        .navbar-brand img {
            width: 70px;
            height: auto;
        }

        .banner {
            position: relative;
        }

        .banner img {
            width: 100%;
            height: 450px;
            object-fit: cover;
        }

        .banner-text {
            position: absolute;
            top: 50%;
            left: 8%;
            transform: translateY(-50%);
            color: #003366;
            max-width: 500px;
        }

        .banner-text h2 {
            font-size: 18px;
            font-weight: 600;
        }

        .banner-text h1 {
            font-size: 38px;
            font-weight: bold;
            margin: 10px 0 20px;
        }

        .footer {
            background-color: var(--dark-azure);
            color: white;
            padding: 40px 0 20px;
            margin-top: 40px;
        }

        .footer h5 {
            font-weight: bold;
            margin-bottom: 15px;
        }

        .footer a {
            color: #dbefff;
            text-decoration: none;
        }

        .footer a:hover {
            text-decoration: underline;
        }

        .footer-bottom {
            border-top: 1px solid rgba(255,255,255,0.3);
            margin-top: 20px;
            padding-top: 15px;
            text-align: center;
            font-size: 14px;
        }

    </style>
</head>

<body>
    <form id="form1" runat="server">

        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="HomePage.aspx">
                    <img src="/image/logo2.png" alt="Logo" />
                </a>

                <button class="navbar-toggler" type="button"
                    data-bs-toggle="collapse"
                    data-bs-target="#navbarSupportedContent">
                    <span class="navbar-toggler-icon"></span>
                </button>

                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link active" href="HomePage.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="Registration.aspx">Registration</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link active" href="Login.aspx">Login</a>
                        </li>
                    </ul>

                </div>
            </div>
        </nav>

        
        <div class="container-fluid p-0">
            <div class="banner">
                <img src="/image/improve.jpg" alt="Education Banner" />
                <div class="banner-text">
                    <h2>SMARTTECH COLLEGE FOR SMART YOUR LIFE</h2>
                    <h1>Better Choice for Better Future</h1>
                    <a href="#" class="btn btn-primary btn-lg"
                       data-bs-toggle="modal" data-bs-target="#roleModal">
                        Get Started
                    </a>
                </div>
            </div>
        </div>

        <div class="modal fade" id="roleModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-dialog-centered">
                <div class="modal-content">

                    <div class="modal-header">
                        <h5 class="modal-title">Select Your Role</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body text-center">
                        <p>Please choose your role to continue</p>

                        <div class="d-grid gap-3 mt-3">
                            <a href="AdminLogin.aspx" class="btn btn-outline-secondary">
                                Admin
                            </a>

                            <a href="Registration.aspx" class="btn btn-primary">
                                Student
                            </a>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        
            <footer class="footer">
                <div class="container">
                    <div class="row">

                        
                        <div class="col-md-4 mb-3">
                            <h5>SmartTech College</h5>
                            <p>
                                SmartTech College is dedicated to providing quality education
                                and building a better future for students.
                            </p>
                        </div>

                       
                        <div class="col-md-4 mb-3">
                            <h5>Quick Links</h5>
                            <ul class="list-unstyled">
                                <li><a href="HomePage.aspx">Home</a></li>
                                <li><a href="Registration.aspx">Registration</a></li>
                                <li><a href="Login.aspx">Login</a></li>
                            </ul>
                        </div>

                        
                        <div class="col-md-4 mb-3">
                            <h5>Contact Us</h5>
                            <p>Email: info@smarttechcollege.com</p>
                            <p>Phone: 09 - 449 081 084</p>
                            <p>Address: Yangon, Bahan, Yuzana Tower</p>
                        </div>

                    </div>

                    <div class="footer-bottom">
                        © <%: DateTime.Now.Year %> SmartTech College. All Rights Reserved.
                    </div>
                </div>
            </footer>


    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
