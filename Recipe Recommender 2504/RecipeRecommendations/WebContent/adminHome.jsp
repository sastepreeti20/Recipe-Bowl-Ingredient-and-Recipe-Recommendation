<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="com.db.conn.ConnectionProvider" %>
<%
    int countRecipes = 0; int countRecommendations = 0; int countActiveUsers = 0;
    Connection statConn = null; Statement stStat = null; ResultSet rsStat = null;
    try {
        statConn = ConnectionProvider.getConnection(); stStat = statConn.createStatement();
        rsStat = stStat.executeQuery("SELECT COUNT(*) FROM recipes"); if (rsStat.next()) { countRecipes = rsStat.getInt(1); }
        rsStat = stStat.executeQuery("SELECT COUNT(*) FROM comment"); if (rsStat.next()) { countRecommendations = rsStat.getInt(1); }
        rsStat = stStat.executeQuery("SELECT COUNT(*) FROM customer_details"); if (rsStat.next()) { countActiveUsers = rsStat.getInt(1); }
    } catch (Exception e) { System.out.println("Stats Error: " + e.getMessage()); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <link rel="icon" type="image/png" href="Dashboard/assets/img/favicon.png">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <title> CookSmart | Admin Intelligence </title>
  <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no' name='viewport' />
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
  <link href="Dashboard/assets/css/material-dashboard.css?v=2.1.1" rel="stylesheet" />
  <style>
    body { font-family: 'Poppins', sans-serif !important; background-color: #f4f7f6 !important; }
    .sidebar { background: #1e272e !important; box-shadow: 4px 0 15px rgba(0,0,0,0.1) !important; }
    .sidebar .logo a { color: #27ae60 !important; font-weight: 700 !important; font-size: 1.4rem !important; }
    .sidebar .nav li a { border-radius: 12px !important; margin: 10px 15px !important; transition: 0.3s !important; color: #adb5bd !important; }
    .sidebar .nav li.active > a { background: linear-gradient(60deg, #2ecc71, #27ae60) !important; box-shadow: 0 4px 20px rgba(39, 174, 96, 0.4) !important; color: #fff !important; }
    .sidebar .nav li:hover:not(.active) > a { background: rgba(255,255,255,0.05) !important; color: #fff !important; }
    .main-panel { background: #f4f7f6 !important; }
    .navbar { background: rgba(255, 255, 255, 0.1) !important; backdrop-filter: blur(10px) !important; border-bottom: none !important; box-shadow: none !important; }
    .navbar-brand { color: #ffffff !important; font-weight: 600 !important; font-size: 1.1rem !important; }
    .admin-hero-header { height: 180px; background: linear-gradient(rgba(0,0,0,0.65), rgba(0,0,0,0.65)), url('https://images.unsplash.com/photo-1556910103-1c02745aae4d?auto=format&fit=crop&w=1600&q=80'); background-size: cover; background-position: center; border-radius: 0 0 50px 50px; display: flex; align-items: center; justify-content: center; color: white; text-align: center; margin-bottom: -80px; padding-top: 40px; }
    .card { border-radius: 20px !important; border: none !important; box-shadow: 0 10px 30px rgba(0,0,0,0.03) !important; transition: 0.3s ease !important; margin-bottom: 30px !important; }
    .card:hover { transform: translateY(-5px) !important; box-shadow: 0 15px 35px rgba(0,0,0,0.08) !important; }
    .card-header-warning { background: linear-gradient(60deg, #ffa726, #fb8c00) !important; border-radius: 15px !important; }
    .card-header-success { background: linear-gradient(60deg, #66bb6a, #43a047) !important; border-radius: 15px !important; }
    .card-header-danger { background: linear-gradient(60deg, #ef5350, #e53935) !important; border-radius: 15px !important; }
    .card-header-primary { background: linear-gradient(60deg, #27ae60, #1e8449) !important; border-radius: 15px !important; }
    .dynamic-count-text { color: white !important; font-weight: 800 !important; font-size: 2.5rem !important; margin: 5px 0 !important; }
    .table td { vertical-align: middle !important; font-size: 0.85rem !important; }
    .badge-info { background-color: #27ae60 !important; font-weight: 600 !important; border-radius: 50px !important; }
    .text-truncate { overflow: hidden; text-overflow: ellipsis; white-space: nowrap; display: block; max-width: 200px; }
    .footer { border-top: 1px solid #eee !important; background: transparent !important; padding: 20px 0 !important; }
  </style>
</head>

<body>
<% if(request.getParameter("login")!=null) { out.println("<script>alert('Login Successful... Welcome Master Admin!');</script>"); } %>
  <div class="wrapper">
    <!-- Sidebar -->
    <div class="sidebar" data-color="green">
      <div class="logo"><a href="#" class="simple-text logo-normal"><b>CookSmart</b></a></div>
      <div class="sidebar-wrapper">
        <ul class="nav">
          <li class="nav-item active"><a class="nav-link" href="./adminHome.jsp"><i class="material-icons">dashboard</i><p>Dashboard</p></a></li>
          <li class="nav-item"><a class="nav-link" href="./Customers.jsp"><i class="material-icons">people</i><p>Users</p></a></li>
          <li class="nav-item"><a class="nav-link" href="./AddDataset.jsp"><i class="material-icons">storage</i><p>Add Dataset</p></a></li>
          <li class="nav-item"><a class="nav-link" href="index.jsp?logout"><i class="material-icons">power_settings_new</i><p>Logout</p></a></li>
        </ul>
      </div>
    </div>

    <div class="main-panel">
      <!-- Navbar -->
      <nav class="navbar navbar-expand-lg navbar-transparent navbar-absolute fixed-top">
        <div class="container-fluid">
          <div class="navbar-wrapper"><a class="navbar-brand" href="#"><b>Admin Home Console</b></a></div>
          <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
              <li class="nav-item dropdown">
                <a class="nav-link" href="#" id="navbarDropdownProfile" data-toggle="dropdown"><i class="material-icons" style="color:white">account_circle</i></a>
                <div class="dropdown-menu dropdown-menu-right">
                  <a class="dropdown-item" href="index.jsp?logout">Log out</a>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </nav>

      <!-- Hero Header -->
      <div class="admin-hero-header">
        <div>
          <h2 class="font-weight-bold">System Intelligence Dashboard</h2>
          <p class="text-uppercase tracking-widest small">Ingredient-Centric Nutritional Estimation Framework</p>
        </div>
      </div>

      <div class="content">
        <div class="container-fluid">
          <!-- Stats Row -->
          <div class="row">
            <div class="col-md-4">
              <div class="card card-chart">
                <div class="card-header card-header-success text-center py-3"><i class="material-icons" style="font-size: 2.5rem; color: white;">restaurant_menu</i><h2 class="dynamic-count-text"><%= countRecipes %></h2></div>
                <div class="card-body"><h4 class="card-title">Total Recipes</h4><p class="card-category text-muted">Active in database</p></div>
                <div class="card-footer"><div class="stats"><i class="material-icons text-success">check_circle</i> Live Framework</div></div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card card-chart">
                <div class="card-header card-header-warning text-center py-3"><i class="material-icons" style="font-size: 2.5rem; color: white;">auto_awesome</i><h2 class="dynamic-count-text"><%= countRecommendations %></h2></div>
                <div class="card-body"><h4 class="card-title">Recommendations</h4><p class="card-category text-muted">AI generated suggestions</p></div>
                <div class="card-footer"><div class="stats"><i class="material-icons text-warning">bolt</i> Real-time Active</div></div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card card-chart">
                <div class="card-header card-header-danger text-center py-3"><i class="material-icons" style="font-size: 2.5rem; color: white;">people</i><h2 class="dynamic-count-text"><%= countActiveUsers %></h2></div>
                <div class="card-body"><h4 class="card-title">System Users</h4><p class="card-category text-muted">Registered platform members</p></div>
                <div class="card-footer"><div class="stats"><i class="material-icons text-danger">security</i> Data Protected</div></div>
              </div>
            </div>
          </div>

          <!-- Tables Row -->
          <div class="row">
            <!-- User Inquiries -->
            <div class="col-lg-6 col-md-12">
              <div class="card">
                <div class="card-header card-header-primary"><h4 class="card-title">User Inquiries</h4><p class="card-category">Messages from the Contact framework</p></div>
                <div class="card-body table-responsive">
                  <table class="table table-hover">
                    <tbody>
                      <% try { Connection conMsg = ConnectionProvider.getConnection(); Statement stMsg = conMsg.createStatement(); ResultSet rsMsg = stMsg.executeQuery("SELECT * FROM contact_msgs ORDER BY id DESC LIMIT 4");
                         while(rsMsg.next()) { %>
                      <tr>
                        <td style="width: 40px;"><i class="material-icons text-success">mail_outline</i></td>
                        <td><div class="d-flex flex-column"><span class="font-weight-bold text-dark"><%= rsMsg.getString("name") %></span><small class="text-muted"><%= rsMsg.getString("email") %></small></div></td>
                        <td><span class="text-truncate" title="<%= rsMsg.getString("message") %>"><%= rsMsg.getString("message") %></span></td>
                      </tr>
                      <% } } catch(Exception e) { } %>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>

            <!-- Recent Contributors -->
            <div class="col-lg-6 col-md-12">
              <div class="card">
                <div class="card-header card-header-warning"><h4 class="card-title">Recent Contributors</h4><p class="card-category">Latest community recipe uploads</p></div>
                <div class="card-body table-responsive">
                  <table class="table table-hover">
                    <thead class="text-warning"><th>Recipe Name</th><th>Author</th><th>Date</th></thead>
                    <tbody>
                      <% try { Connection conRecent = ConnectionProvider.getConnection(); Statement stRecent = conRecent.createStatement(); ResultSet rsRecent = stRecent.executeQuery("SELECT recipename, username, date_added FROM recipes ORDER BY id DESC LIMIT 4");
                         while(rsRecent.next()) { %>
                      <tr>
                        <td class="font-weight-bold"><%= rsRecent.getString("recipename") %></td>
                        <td><span class="badge badge-info"><%= rsRecent.getString("username") %></span></td>
                        <td class="small text-muted"><%= rsRecent.getString("date_added") %></td>
                      </tr>
                      <% } } catch(Exception e) { } %>
                    </tbody>
                  </table>
                </div>
              </div>
            </div>
          </div> <!-- End Row -->
        </div>
      </div>

      <footer class="footer">
        <div class="container-fluid">
          <nav class="float-left"><ul><li><a href="#">Security</a></li><li><a href="#">Framework</a></li><li><a href="#">Logs</a></li></ul></nav>
          <div class="copyright float-right">&copy; <script>document.write(new Date().getFullYear())</script> <b>CookSmart Framework</b>. Precision Nutrition Intelligence.</div>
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