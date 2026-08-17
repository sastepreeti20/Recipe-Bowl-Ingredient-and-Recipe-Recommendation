<%@page import="com.db.conn.ConnectionProvider, java.sql.*"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <link rel="icon" type="image/png" href="Dashboard/assets/img/favicon.png">
  <meta http-equiv="X-UA-Compatible" content="IE=edge,chrome=1" />
  <title> CookSmart | Dataset Control </title>
  <meta content='width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=0, shrink-to-fit=no' name='viewport' />
  
  <!-- Fonts & Icons -->
  <link rel="stylesheet" type="text/css" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" />
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/font-awesome/latest/css/font-awesome.min.css">
  <link href="https://fonts.googleapis.com/icon?family=Material+Icons" rel="stylesheet">
  
  <!-- Core CSS -->
  <link href="Dashboard/assets/css/material-dashboard.css?v=2.1.1" rel="stylesheet" />

  <style>
    body { font-family: 'Poppins', sans-serif !important; background-color: #f0f2f5 !important; }
    .sidebar { background: #1a2035 !important; box-shadow: 4px 0 15px rgba(0,0,0,0.1) !important; }
    .sidebar .logo a { color: #27ae60 !important; font-weight: 700 !important; font-size: 1.4rem !important; }
    .sidebar .nav li a { border-radius: 12px !important; margin: 10px 15px !important; transition: 0.3s !important; color: #adb5bd !important; }
    .sidebar .nav li.active > a { background: linear-gradient(60deg, #2ecc71, #27ae60) !important; box-shadow: 0 4px 20px rgba(39, 174, 96, 0.4) !important; color: #fff !important; }
    .sidebar .nav li:hover:not(.active) > a { background: rgba(255,255,255,0.05) !important; color: #fff !important; }
    .main-panel { background: #f0f2f5 !important; }
    .navbar { background: rgba(255, 255, 255, 0.8) !important; backdrop-filter: blur(10px) !important; border-bottom: 1px solid #ddd !important; }
    .card { border-radius: 20px !important; border: none !important; box-shadow: 0 10px 30px rgba(0,0,0,0.03) !important; transition: 0.3s ease !important; }
    .card:hover { transform: translateY(-5px) !important; box-shadow: 0 15px 35px rgba(0,0,0,0.08) !important; }
    .card-header-primary { background: linear-gradient(60deg, #27ae60, #1e8449) !important; border-radius: 15px !important; }
    .card-header-warning { background: linear-gradient(60deg, #ffa726, #fb8c00) !important; border-radius: 15px !important; }
    .card-header-success { background: linear-gradient(60deg, #66bb6a, #43a047) !important; border-radius: 15px !important; }
    .card-header-danger { background: linear-gradient(60deg, #ef5350, #e53935) !important; border-radius: 15px !important; }
    .card-header-info { background: linear-gradient(60deg, #26c6da, #00acc1) !important; border-radius: 15px !important; }
    .btn-main { background: #27ae60 !important; color: white !important; font-weight: 700 !important; border-radius: 50px !important; padding: 15px 40px !important; border: none !important; transition: 0.3s !important; box-shadow: 0 5px 15px rgba(39, 174, 96, 0.3) !important; }
    .btn-main:hover { background: #1e8449 !important; transform: translateY(-3px) !important; box-shadow: 0 10px 25px rgba(39, 174, 96, 0.5) !important; }
    .upload-area { border: 2px dashed #ddd !important; padding: 40px !important; border-radius: 20px !important; text-align: center !important; background: #fafafa !important; }
    .footer { border-top: 1px solid #eee !important; background: transparent !important; }
    .card-stats .card-icon i { color: white !important; }
  </style>
</head>

<body class="">
  <div class="wrapper">
    <!-- Sidebar - Menus Unchanged -->
    <div class="sidebar" data-color="green">
      <div class="logo">
        <a href="#" class="simple-text logo-normal"><b>CookSmart</b></a>
      </div>
      <div class="sidebar-wrapper">
        <ul class="nav">
          <li class="nav-item"><a class="nav-link" href="./adminHome.jsp"><i class="material-icons">dashboard</i><p>Dashboard</p></a></li>
          <li class="nav-item"><a class="nav-link" href="./Customers.jsp"><i class="material-icons">people</i><p>Users</p></a></li>
          <li class="nav-item active"><a class="nav-link" href="./AddDataset.jsp"><i class="material-icons">cloud_upload</i><p>Add Dataset</p></a></li>
          <!-- <li class="nav-item"><a class="nav-link" href="#"><i class="material-icons">mail</i><p>Contact Us</p></a></li> -->
          <li class="nav-item"><a class="nav-link" href="index.jsp?logout"><i class="material-icons">power_settings_new</i><p>Logout</p></a></li>
        </ul>
      </div>
    </div>

    <div class="main-panel">
      <!-- Navbar -->
      <nav class="navbar navbar-expand-lg navbar-transparent navbar-absolute fixed-top">
        <div class="container-fluid">
          <div class="navbar-wrapper"><a class="navbar-brand" href="#"><b>Recipe Data Engine</b></a></div>
          <div class="collapse navbar-collapse justify-content-end">
            <ul class="navbar-nav">
              <li class="nav-item dropdown">
                <a class="nav-link" href="#" id="navbarDropdownProfile" data-toggle="dropdown"><i class="material-icons">account_circle</i></a>
                <div class="dropdown-menu dropdown-menu-right">
                  <a class="dropdown-item" href="#">Profile</a><a class="dropdown-item" href="index.jsp?logout">Log out</a>
                </div>
              </li>
            </ul>
          </div>
        </div>
      </nav>

      <br><br><br>
            
          <!-- Main Action Card -->
          <div class="row mt-4">
            <div class="col-lg-1 col-md-0"></div>
            <div class="col-lg-10 col-md-12">
              <div class="card">
                <div class="card-header card-header-primary">
                  <h4 class="card-title">Upload Recipe Intelligence Dataset</h4>
                  <p class="card-category">Importing CSV files for real-time nutritional estimation</p>
                </div>
                <div class="card-body">
                    <div class="upload-area mt-4 mb-4">
                        <i class="material-icons text-success" style="font-size: 60px;">table_chart</i>
                        <h3 class="font-weight-bold">Batch CSV Processing</h3>
                        <p class="text-muted mb-4">Select your recipe dataset CSV file to synchronize the Ingredient-Centric framework.</p>
                        
                        <form action="ProcessCSV" method="post">
                            <div class="mb-4">
                                <label class="btn btn-outline-success btn-lg px-5 rounded-pill">
                                    <i class="material-icons mr-2">attach_file</i> Choose File
                                    <input type="file" hidden accept=".csv">
                                </label>
                            </div>
                            <button type="submit" class="btn-main">
                                <i class="material-icons mr-2">publish</i> UPLOAD & PROCESS DATASET
                            </button>
                        </form>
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
            <ul><li><a href="#">Support</a></li><li><a href="#">Privacy</a></li><li><a href="#">Audit</a></li></ul>
          </nav>
          <div class="copyright float-right">
            &copy; <script>document.write(new Date().getFullYear())</script> <b>CookSmart Intelligence</b>. Built for Precision Nutrition.
          </div>
        </div>
      </footer>
    </div>
  </div>

  <!-- Scripts -->
  <script src="Dashboard/assets/js/core/jquery.min.js"></script>
  <script src="Dashboard/assets/js/core/popper.min.js"></script>
  <script src="Dashboard/assets/js/core/bootstrap-material-design.min.js"></script>
  <script src="Dashboard/assets/material-dashboard.js?v=2.1.1" type="text/javascript"></script>
</body>
</html>