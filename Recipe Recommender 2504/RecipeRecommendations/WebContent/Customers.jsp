<%@page import="com.db.conn.ConnectionProvider, java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <link rel="icon" type="image/png" href="Dashboard/assets/img/favicon.png">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <title>CookSmart Admin | User Management</title>
  <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no' name='viewport' />
  
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
  <link href="Dashboard/assets/css/material-dashboard.css?v=2.1.1" rel="stylesheet" />

  <style>
    body { font-family: 'Poppins', sans-serif !important; background-color: #f8f9fa !important; }
    .sidebar { background: #1e272e !important; box-shadow: 4px 0 10px rgba(0,0,0,0.1) !important; }
    .sidebar .logo a { color: #27ae60 !important; font-weight: 700 !important; font-size: 1.4rem !important; }
    .sidebar .nav li a { border-radius: 12px !important; margin: 10px 15px !important; transition: 0.3s !important; color: #ced4da !important; }
    .sidebar .nav li.active > a { background: #27ae60 !important; box-shadow: 0 4px 20px rgba(39, 174, 96, 0.4) !important; color: #fff !important; }
    .main-panel { background: #f8f9fa !important; }
    .navbar { background: rgba(255, 255, 255, 0.8) !important; backdrop-filter: blur(10px) !important; border-bottom: 1px solid #eee !important; box-shadow: none !important; }
    .card { border-radius: 20px !important; border: none !important; box-shadow: 0 10px 30px rgba(0,0,0,0.03) !important; transition: 0.3s ease !important; overflow: hidden !important; }
    .card:hover { transform: translateY(-5px) !important; box-shadow: 0 15px 35px rgba(0,0,0,0.08) !important; }
    .card-header-primary { background: linear-gradient(60deg, #2ecc71, #27ae60) !important; border-radius: 15px !important; padding: 20px !important; }
    .card-header-warning { background: linear-gradient(60deg, #ffa726, #fb8c00) !important; border-radius: 15px !important; }
    .table thead th { border-top-width: 0 !important; text-transform: uppercase !important; font-size: 0.75rem !important; font-weight: 700 !important; color: #2d3436 !important; background: #fdfdfd !important; padding: 15px !important; }
    .table tbody td { padding: 15px !important; vertical-align: middle !important; font-size: 0.85rem !important; color: #636e72 !important; border-bottom: 1px solid #f1f1f1 !important; }
    .status-badge { padding: 5px 12px !important; border-radius: 50px !important; font-size: 0.7rem !important; font-weight: 700 !important; text-transform: uppercase !important; }
    .status-active { background: #e8f6ef !important; color: #27ae60 !important; }
    .user-icon-circle { width: 35px !important; height: 35px !important; border-radius: 50% !important; background: #f1f3f5 !important; display: flex !important; align-items: center !important; justify-content: center !important; margin-right: 12px !important; color: #27ae60 !important; font-weight: bold !important; }
    .footer { border-top: 1px solid #eee !important; background: #fff !important; }
    .notification { background-color: #f44336 !important; border: 2px solid #fff !important; }
  </style>
</head>

<body class="">
<%
	if(request.getParameter("deleted")!=null) { out.println("<script>alert('Customer/User Removed Successful!')</script>"); }
%>
  <div class="wrapper">
    <!-- Sidebar - Menus Unchanged -->
    <div class="sidebar" data-color="green">
      <div class="logo">
        <a href="#" class="simple-text logo-normal"><b>CookSmart</b></a>
      </div>
      <div class="sidebar-wrapper">
        <ul class="nav">
          <li class="nav-item"><a class="nav-link" href="./adminHome.jsp"><i class="material-icons">dashboard</i><p>Dashboard</p></a></li>
          <li class="nav-item active"><a class="nav-link" href="./Customers.jsp"><i class="material-icons">people</i><p>Users</p></a></li>
          <li class="nav-item"><a class="nav-link" href="./AddDataset.jsp"><i class="material-icons">storage</i><p>Add Dataset</p></a></li>
          <!-- <li class="nav-item"><a class="nav-link" href="#"><i class="material-icons">mail</i><p>Contact Us</p></a></li> -->
          <li class="nav-item"><a class="nav-link" href="index.jsp?logout"><i class="material-icons">power_settings_new</i><p>Logout</p></a></li>
        </ul>
      </div>
    </div>

    <div class="main-panel">
      <!-- Navbar -->
      <nav class="navbar navbar-expand-lg navbar-transparent navbar-absolute fixed-top">
        <div class="container-fluid">
          <div class="navbar-wrapper"><a class="navbar-brand" href="#"><b>User Management Intel</b></a></div>
          <div class="collapse navbar-collapse justify-content-end">
            <form class="navbar-form">
              <div class="input-group no-border">
                <input type="text" class="form-control" placeholder="Filter users...">
                <button type="submit" class="btn btn-white btn-round btn-just-icon"><i class="material-icons">search</i></button>
              </div>
            </form>
            <ul class="navbar-nav">
              <li class="nav-item"><a class="nav-link" href="#"><i class="material-icons">notifications</i><span class="notification">5</span></a></li>
              <li class="nav-item dropdown">
                <a class="nav-link" href="#" id="navbarDropdownProfile" data-toggle="dropdown"><i class="material-icons">account_circle</i></a>
                <div class="dropdown-menu dropdown-menu-right">
                  <a class="dropdown-item" href="index.jsp?logout">Log out</a>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </nav>

      <br><br><br>

          <!-- Main Table Container -->
          <div class="row mt-4">
            <div class="col-md-12">
              <div class="card">
                <div class="card-header card-header-primary">
                  <h4 class="card-title">Valuable Customers Details</h4>
                  <p class="card-category">Live synchronized database of all platform participants</p>
                </div>
                <div class="card-body">
                  <div class="table-responsive">
                    <table class="table">
                      <thead>
                        <tr>
                          <th>Sr.No.</th>
                          <th>Customer Name</th>
                          <th>Contact No.</th>
                          <th>Email Id</th>
                          <th>Account Status</th>
                          <th>Action</th>
                        </tr>
                      </thead>
                      <tbody>
                        <%
                        Connection con = ConnectionProvider.getConnection();
                        PreparedStatement ps1 = con.prepareStatement("SELECT * FROM `customer_details` ORDER BY id DESC");
                        ResultSet rs1 = ps1.executeQuery();
                        int i = 0;
                        while (rs1.next()) {
                          i++;
                          String name = rs1.getString("name");
                          String initial = (name != null && name.length() > 0) ? name.substring(0, 1).toUpperCase() : "C";
                        %>
                        <tr>
                          <td><b>#<%= i %></b></td>
                          <td>
                            <div class="d-flex align-items-center">
                              <div class="user-icon-circle"><%= initial %></div>
                              <span class="font-weight-bold" style="color: #2d3436;"><%= name %></span>
                            </div>
                          </td>
                          <td><i class="fa fa-phone mr-2 opacity-50"></i><%= rs1.getString("mobile") %></td>
                          <td><i class="fa fa-envelope mr-2 opacity-50"></i><%= rs1.getString("email") %></td>
                          <td><span class="status-badge status-active"><i class="fa fa-dot-circle-o mr-1"></i> <%= rs1.getString("status") %></span></td>
                          <td>
						    <a href="DeleteUser?id=<%= rs1.getString("id") %>" 
						       class="btn btn-danger btn-link btn-sm p-1" 
						       onclick="return confirm('WARNING: Are you sure you want to PERMANENTLY delete this user? This cannot be undone.');"
						       title="Delete User Permanently">
						        <i class="material-icons" style="color: #f44336; font-size: 20px;">delete_forever</i>
						    </a>
						  </td>
                        </tr>
                        <% } %>
                      </tbody>
                    </table>
                  </div>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <footer class="footer">
        <div class="container-fluid">
          <nav class="float-left">
            <ul><li><a href="#">Privacy</a></li><li><a href="#">Security</a></li><li><a href="#">Audit Logs</a></li></ul>
          </nav>
          <div class="copyright float-right">
            &copy; <script>document.write(new Date().getFullYear())</script> <b>CookSmart Framework</b>. Protecting User Data.
          </div>
        </div>
      </footer>
    </div>
  </div>

  <!-- Scripts -->
  <script src="Dashboard/assets/js/core/jquery.min.js"></script>
  <script src="Dashboard/assets/js/core/popper.min.js"></script>
  <script src="Dashboard/assets/js/core/bootstrap-material-design.min.js"></script>
  <script src="Dashboard/assets/js/plugins/perfect-scrollbar.jquery.min.js"></script>
  <script src="Dashboard/assets/material-dashboard.js?v=2.1.1" type="text/javascript"></script>
</body>
</html>