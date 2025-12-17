<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance.aspx.cs" Inherits="StudentRegistration_Form.Attendance" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Student Attendance</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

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

        .attendance-container {
            max-width: 500px;
            margin: 50px auto;
            padding: 30px;
            border-radius: 10px;
            background-color: var(--dark-form-bg); 
            box-shadow: 0 4px 8px rgb(249, 249, 249, 0.80);
            color: var(--light-text); 
        }

        .attendance-container .form-control {
            background-color: var(--dark-bg);
            border: 1px solid var(--azure);
            color: var(--light-text);
        }

        .attendance-container .form-control:focus {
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
                            <a class="nav-link" href="Registration.aspx">Registration</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="Login.aspx">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="#">Attendance</a>
                        </li>
                    </ul>
                    <div class="d-flex">
                        <input class="form-control me-2" type="search" placeholder="Search" aria-label="Search" />
                        <button class="btn btn-outline-info" type="submit">Search</button>
                    </div>
                </div>
            </div>
        </nav>

                <div class="container attendance-container">
                    <h2 class="text-center mb-4">Student Attendance</h2>

                    <div class="mb-3">
                        <label class="form-label">Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
                            <asp:ListItem Text="Present" Value="Present" />
                            <asp:ListItem Text="Absent" Value="Absent" />
                            <asp:ListItem Text="Late" Value="Late" />
                        </asp:DropDownList>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Time In</label>
                        <asp:TextBox ID="txtTimeIn" runat="server" TextMode="Time" CssClass="form-control" />
                    </div>

                    <div class="mb-3">
                        <label class="form-label">Time Out</label>
                        <asp:TextBox ID="txtTimeOut" runat="server" TextMode="Time" CssClass="form-control" />
                    </div>

                    <div class="d-grid gap-2 mt-3">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit Attendance" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                        <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-secondary" OnClick="btnClear_Click" />
                    </div>

                    <hr />

                    <asp:GridView ID="gvAttendance" runat="server" AutoGenerateColumns="False"
                        CssClass="table table-dark table-bordered mt-3"
                        DataKeyNames="attendance_id"
                        OnRowCommand="gvAttendance_RowCommand"
                        OnRowDeleting="gvAttendance_RowDeleting"
                        RowStyle-CssClass="align-middle"
                        HeaderStyle-CssClass="text-center"
                        AlternatingRowStyle-CssClass="table-secondary">

                        <Columns>
                            <asp:BoundField DataField="attendance_date" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" ReadOnly="True" HtmlEncode="false"/>
                            <asp:BoundField DataField="time_in" HeaderText="Time In" HtmlEncode="false"/>
                            <asp:BoundField DataField="time_out" HeaderText="Time Out" HtmlEncode="false"/>
                            <asp:BoundField DataField="status" HeaderText="Status" HtmlEncode="false"/>

                           <asp:TemplateField HeaderText="Actions">
                                <ItemStyle Width="150px" CssClass="text-center" />
                                <ItemTemplate>
                                    <asp:LinkButton ID="lnkEdit"
                                        runat="server"
                                        CommandName="InstantUpdate"
                                        CommandArgument='<%# Eval("attendance_id") %>'
                                        CssClass="btn btn-sm btn-primary me-1">
                                        Edit
                                    </asp:LinkButton>

                                    <asp:LinkButton ID="lnkDelete"
                                        runat="server"
                                        CommandName="Delete"
                                        CommandArgument='<%# Eval("attendance_id") %>'
                                        CssClass="btn btn-sm btn-danger">
                                        Delete
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>

                    </Columns>
                    </asp:GridView>

                </div>
            </ContentTemplate>
        </asp:UpdatePanel>

        <div class="footer-bottom">
            © <%: DateTime.Now.Year %> SmartTech College. All Rights Reserved.
        </div>
    </form>
</body>
</html>
