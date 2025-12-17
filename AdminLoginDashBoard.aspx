<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLoginDashBoard.aspx.cs" Inherits="StudentRegistration_Form.AdminLoginDashBoard" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <style>
        :root {
            --dark-azure: #0b5a7e;
            --azure: #117cef;
            --light-gray-bg: #f2f2f2;
            --white-bg: #ffffff;
            --light-text: #0e6e9a;
        }

        body {
            font-family: Arial, Helvetica, sans-serif;
            background-color: var(--light-gray-bg);
            margin: 0;
        }

        .navbar-custom { background-color: var(--dark-azure); }
        .navbar-custom .nav-link { color: white !important; margin-right: 10px; transition: background-color 0.3s; }
        .navbar-custom .nav-link:hover { background-color: rgba(255,255,255,0.2); border-radius: 5px; }
        .navbar-brand img { width: 70px; height: auto; }

        .container { max-width: 1200px; margin-top: 30px; }
        h2 { color: var(--dark-azure); font-weight: bold; }

        .form-control { border: 1px solid var(--azure); background-color: var(--white-bg); color: var(--light-text); }
        .form-control:focus { border-color: var(--dark-azure); box-shadow: 0 0 0 0.25rem rgba(17,124,239,0.25); }

        .btn-primary { background-color: var(--azure); border-color: var(--azure); color: white; }
        .btn-primary:hover { background-color: white; color: var(--azure); border: 1px solid var(--azure); }

        .table { background-color: var(--white-bg); }
        .table th { background-color: var(--dark-azure); color: white; text-align: center; vertical-align: middle; }
        .table td { vertical-align: middle; }
        .table-striped > tbody > tr:nth-of-type(odd) { background-color: #e9ecef; }
        .table-bordered th, .table-bordered td { border: 1px solid #dee2e6 !important; }
        .table-responsive { overflow-x: auto; }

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

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark navbar-custom">
            <div class="container-fluid">
                <a class="navbar-brand" href="#"><img src="/image/logo2.png" alt="Logo" /></a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                        <li class="nav-item"><a class="nav-link" href="HomePage.aspx">Home</a></li>
                        <li class="nav-item"><a class="nav-link active" href="AdminLoginDashBoard.aspx">Admin Dashboard</a></li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Container -->
        <div class="container mt-4">
            <h2 class="text-center mb-4">Admin Dashboard</h2>

            <!-- Search Row -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <asp:TextBox ID="txtSearchName" runat="server" CssClass="form-control" Placeholder="Search by Student Name"></asp:TextBox>
                </div>
                <div class="col-md-2">
                    <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn btn-primary w-100" OnClick="btnSearch_Click" />
                </div>
            </div>

            <!-- GridView -->
            <div class="table-responsive">
                <asp:GridView ID="gvAdminDashboard" runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-striped table-bordered"
                    DataKeyNames="student_id"
                    Width="100%">
                    <Columns>
                        <asp:BoundField DataField="student_name" HeaderText="Student Name" />
                        <asp:BoundField DataField="dob" HeaderText="Date of Birth" DataFormatString="{0:yyyy-MM-dd}" />
                        <asp:BoundField DataField="gender" HeaderText="Gender" />
                        <asp:BoundField DataField="course" HeaderText="Course" />
                        <asp:BoundField DataField="mobile" HeaderText="Mobile" />
                        <asp:BoundField DataField="email" HeaderText="Email" />
                        <asp:BoundField DataField="address" HeaderText="Address" />
                        <asp:BoundField DataField="attendance_date" HeaderText="Attendance Date" DataFormatString="{0:yyyy-MM-dd}" NullDisplayText="N/A" />
                        <asp:BoundField DataField="time_in" HeaderText="Time In" NullDisplayText="N/A" />
                        <asp:BoundField DataField="time_out" HeaderText="Time Out" NullDisplayText="N/A" />
                        <asp:BoundField DataField="status" HeaderText="Status" NullDisplayText="N/A" />
                    </Columns>
                </asp:GridView>
            </div>

            <div class="footer-bottom">
                © <%: DateTime.Now.Year %> SmartTech College. All Rights Reserved.
            </div>

        </div>
    </form>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
