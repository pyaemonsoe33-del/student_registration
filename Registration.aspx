<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="StudentRegistration_Form.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Registration</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH" crossorigin="anonymous" />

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

        .register-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
            background-color: var(--dark-form-bg); 
            box-shadow: 0 4px 8px rgb(249, 249, 249, 0.80);
            color: var(--light-text); 
        }

        .register-container .form-control {
            background-color: var(--dark-bg);
            border: 1px solid var(--azure);
            color: var(--light-text);
        }

        .register-container .form-control:focus {
             background-color: var(--dark-bg);
             border-color: #0056b3;
             box-shadow: 0 0 0 0.25rem rgba(0, 123, 255, 0.25);
        }
        
       
        .navbar-custom {
            background-color: var(--dark-azure) !important;
        }

        .navbar-custom .nav-link {
            color: white !important;
            transition: background-color 0.3s ease;
        }

        .navbar-custom .nav-link:hover {
            background-color: lightgray; 
            border-radius: 5px;
        }

        .navbar-brand img {
             width: 80px; 
             height: 80px;
        }

        .btn {
            background-color: #0e6e9a;
            color: white; 
       }

        .btn:hover {
            background-color: white;
            color: #0e6e9a; 
            border: 1px solid #0e6e9a;
        }

        .btn-primary:hover,
        .btn-secondary:hover {
            background-color: white !important;
            color: #0e6e9a !important;
            border: 1px solid #0e6e9a;
        }

        .footer-bottom {
            background-color: #0b5a7e; 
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
         <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="#">
                    <img src="/image/logo2.png" alt="Logo" />
                </a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link active" href="HomePage.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#">Registration</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Login.aspx">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Attendance.aspx">Attendance</a>
                        </li>
                    </ul>
                    <div class="d-flex">
                        <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search" />
                        <button class="btn btn-outline-info" type="submit">Search</button>
                    </div>
                </div>
            </div>
        </nav>

       <div class="container register-container">
    <h2 class="text-center mb-4">Student Registration</h2>

    <div class="mb-3">
        <label for="txtName" class="form-label">Student Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
    </div>

    <div class="mb-3">
        <label for="txtDOB" class="form-label">Birth of Date</label>
        <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
    </div>

    <div class="mb-3">
        <label for="ddlGender" class="form-label">Gender</label>
        <asp:DropDownList ID="ddlGender" runat="server" CssClass="form-select">
            <asp:ListItem Value="" Text="Select Gender"></asp:ListItem>
            <asp:ListItem Value="Male" Text="Male"></asp:ListItem>
            <asp:ListItem Value="Female" Text="Female"></asp:ListItem>
            <asp:ListItem Value="Other" Text="Other"></asp:ListItem>
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label for="ddlCourse" class="form-label">Course</label>
        <asp:DropDownList ID="ddlCourse" runat="server" CssClass="form-select">
            <asp:ListItem Value="" Text="Select Course"></asp:ListItem>
            <asp:ListItem Value="Computer Science" Text="Computer Science"></asp:ListItem>
            <asp:ListItem Value="Software Engineering" Text="Software Engineering"></asp:ListItem>
            <asp:ListItem Value="Hardware Engineering" Text="Hardware Engineering"></asp:ListItem>
            <asp:ListItem Value="Business" Text="Business"></asp:ListItem>
            <asp:ListItem Value="C#" Text="C#"></asp:ListItem>
            <asp:ListItem Value="HTML/CSS" Text="HTML/CSS"></asp:ListItem>
            <asp:ListItem Value="Java" Text="Java"></asp:ListItem>
            
        </asp:DropDownList>
    </div>

    <div class="mb-3">
        <label for="txtMobile" class="form-label">Mobile</label>
        <asp:TextBox ID="txtMobile" runat="server" CssClass="form-control" TextMode="Phone"></asp:TextBox>
    </div>

     <div class="mb-3">
        <label for="txtEmail" class="form-label">Email</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
    </div>

    <div class="mb-3">
        <label for="txtPassword" class="form-label">Password</label>
        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
    </div>

    <div class="mb-3">
        <label for="txtAddress" class="form-label">Address</label>
        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
    </div>
    
   
    
    <asp:Button ID="btnRegister" runat="server" Text="Register Now" OnClick="btnRegister_Click" CssClass="btn btn-primary w-100 mt-3" />
    
</div>
                 </ContentTemplate>
        </asp:UpdatePanel>

        <div class="footer-bottom">
            © <%: DateTime.Now.Year %> SmartTech College. All Rights Reserved.
        </div>
    </form>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz" crossorigin="anonymous"></script>
</body>
</html>