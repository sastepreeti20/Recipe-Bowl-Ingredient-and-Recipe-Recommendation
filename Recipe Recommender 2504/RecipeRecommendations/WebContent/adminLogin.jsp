<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <link rel="icon" type="image/png" href="Dashboard/assets/img/favicon.png">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <title>CookSmart | Admin Console</title>
  <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no' name='viewport' />
  
  <!-- Fonts & Icons -->
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
  
  <!-- Core CSS -->
  <link href="Dashboard/assets/css/material-dashboard.css?v=2.1.1" rel="stylesheet" />

  <style>
    body { font-family: 'Poppins', sans-serif !important; background-color: #f0f2f5 !important; }
    .sidebar { background: #1e272e !important; box-shadow: 4px 0 15px rgba(0,0,0,0.1) !important; }
    .sidebar .logo a { color: #27ae60 !important; font-weight: 700 !important; font-size: 1.4rem !important; }
    .sidebar .nav li a { border-radius: 12px !important; margin: 10px 15px !important; transition: 0.3s !important; color: #adb5bd !important; }
    .sidebar .nav li.active > a { background: #27ae60 !important; box-shadow: 0 4px 20px rgba(39, 174, 96, 0.4) !important; color: #fff !important; }
    .sidebar .nav li:hover:not(.active) > a { background: rgba(255,255,255,0.05) !important; color: #fff !important; }
    .main-panel { background: #f0f2f5 !important; }
    .navbar { background: rgba(255, 255, 255, 0.8) !important; backdrop-filter: blur(10px) !important; border-bottom: 1px solid #ddd !important; }
    .card { border-radius: 20px !important; border: none !important; box-shadow: 0 10px 30px rgba(0,0,0,0.03) !important; transition: 0.3s ease !important; }
    .card:hover { transform: translateY(-5px) !important; box-shadow: 0 15px 35px rgba(0,0,0,0.08) !important; }
    .card-header-warning { background: linear-gradient(60deg, #ffa726, #fb8c00) !important; border-radius: 15px !important; }
    .card-header-success { background: linear-gradient(60deg, #66bb6a, #43a047) !important; border-radius: 15px !important; }
    .card-header-danger { background: linear-gradient(60deg, #ef5350, #e53935) !important; border-radius: 15px !important; }
    .card-header-info { background: linear-gradient(60deg, #26c6da, #00acc1) !important; border-radius: 15px !important; }
    .btn-white { border-radius: 50px !important; }
    .table thead th { border-top-width: 0 !important; text-transform: uppercase !important; font-size: 0.75rem !important; font-weight: 700 !important; color: #2d3436 !important; }
    .footer { border-top: 1px solid #eee !important; background: transparent !important; }
    .stats i { font-size: 14px !important; margin-right: 5px !important; }
    .notification { background-color: #f44336 !important; border: 2px solid #fff !important; }
    input.form-control { border-bottom: 2px solid #eee !important; transition: 0.3s !important; padding: 10px 0 !important; }
    input.form-control:focus { border-bottom: 2px solid #27ae60 !important; }
    button[type="submit"] { background: #27ae60 !important; color: #fff !important; border-radius: 10px !important; font-weight: 600 !important; padding: 10px 25px !important; border: none !important; transition: 0.3s !important; }
    button[type="submit"]:hover { background: #1e8449 !important; box-shadow: 0 5px 15px rgba(39, 174, 96, 0.4) !important; }
  </style>
</head>

<body>
  <div class="wrapper">
    <!-- Sidebar - Menus Unchanged -->
    <div class="sidebar" data-color="green">
      <div class="logo">
        <a href="#" class="simple-text logo-normal"><b>CookSmart</b></a>
      </div>
      <div class="sidebar-wrapper">
        <ul class="nav">
          <li class="nav-item active">
            <a class="nav-link" href="./index.jsp"><i class="material-icons">dashboard</i><p>Dashboard</p></a>
          </li>
          <li class="nav-item">
            <a class="nav-link" href="./CustomerLogin.jsp"><i class="material-icons">person</i><p>User</p></a>
          </li>
          <li class="nav-item active">
            <a class="nav-link" href="./adminLogin.jsp"><i class="material-icons">admin_panel_settings</i><p>Admin</p></a>
          </li>
          <!-- <li class="nav-item">
            <a class="nav-link" href="./about.html"><i class="material-icons">info</i><p>About Us</p></a>
          </li> -->
          <li class="nav-item">
            <a class="nav-link" href="ContactUs.jsp"><i class="material-icons">mail</i><p>Contact Us</p></a>
          </li>
        </ul>
      </div>
    </div>

    <div class="main-panel">
      <!-- Navbar -->
      <nav class="navbar navbar-expand-lg navbar-transparent navbar-absolute fixed-top">
        <div class="container-fluid">
          <div class="navbar-wrapper">
            <a class="navbar-brand" href="#"><b>System Control Center</b></a>
          </div>
          <div class="collapse navbar-collapse justify-content-end">
            <form class="navbar-form">
              <div class="input-group no-border">
                <input type="text" class="form-control" placeholder="Search analytics...">
                <button type="submit" class="btn btn-white btn-round btn-just-icon"><i class="material-icons">search</i></button>
              </div>
            </form>
            <ul class="navbar-nav">
              <li class="nav-item">
                <a class="nav-link" href="#"><i class="material-icons">notifications</i><span class="notification">5</span></a>
              </li>
              <li class="nav-item dropdown">
                <a class="nav-link" href="#" id="navbarDropdownProfile" data-toggle="dropdown"><i class="material-icons">account_circle</i></a>
                <div class="dropdown-menu dropdown-menu-right">
                  <a class="dropdown-item" href="#">Profile</a><a class="dropdown-item" href="#">Settings</a>
                  <div class="dropdown-divider"></div><a class="dropdown-item" href="#">Log out</a>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </nav>

      <br><br><br><br><br>

          <!-- Login Management Card -->
          <div class="row mt-4">
            <div class="col-lg-2 col-md-1"></div>
            <div class="col-lg-8 col-md-10">
              <div class="card">
                <div class="card-header card-header-success">
                  <h4 class="card-title">Admin Authentication</h4>
                  <p class="card-category">CookSmart Secure Management System</p>
                </div>
                <div class="card-body px-5 py-4">
                  <form action="AdminLogin" method="post">
                    <div class="row">
                      <div class="col-md-12 mb-4">
                        <label class="bmd-label-floating">Admin Username</label>
                        <input type="text" name="username" class="form-control" required>
                      </div>
                      <div class="col-md-12 mb-4">
                        <label class="bmd-label-floating">Secure Password</label>
                        <input type="password" name="password" class="form-control" required>
                      </div>
                    </div>
                    <div class="text-center">
                      <button type="submit">Access Dashboard</button>
                    </div>
                  </form>
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>

      <footer class="footer">
        <div class="container-fluid">
          <nav class="float-left">
            <ul><li><a href="#">Admin Hub</a></li><li><a href="#">Privacy</a></li><li><a href="#">Licenses</a></li></ul>
          </nav>
          <div class="copyright float-right">
            &copy; <script>document.write(new Date().getFullYear())</script> <b>CookSmart Framework</b>. Built for precision nutrition.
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