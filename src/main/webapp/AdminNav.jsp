<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<head>
    <link href="../boot/bootstrap.min.css" rel="stylesheet"/>
    <script src="..boot/popper/popper.min.js"></script>
    <script src="../boot/bootstrap-5.3.3-dist/js/bootstrap.bundle.min.js" ></script>
    
</head>

<nav class="navbar navbar-expand-lg bg-primary" data-bs-theme="dark">
  <div class="container-fluid">
    <a class="navbar-brand" href="#">Doctor Finder</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarColor01" aria-controls="navbarColor01" aria-expanded="false" aria-label="Toggle navigation">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarColor01">
      <ul class="navbar-nav me-auto">
        <li class="nav-item">
            <a class="nav-link active" href="admin_home.jsp">Home
            <span class="visually-hidden">(current)</span>
          </a>
        </li>   
           <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Manage Admin</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="AdminReg.jsp">Admin Registration</a>
              <a class="dropdown-item" href="ShowAdmin.jsp">Show Admin</a>
          </div>
        </li>
        
         <li class="nav-item dropdown">
          <a class="nav-link dropdown-toggle" data-bs-toggle="dropdown" href="#" role="button" aria-haspopup="true" aria-expanded="false">Manage Medical</a>
          <div class="dropdown-menu">
              <a class="dropdown-item" href="MedicalReg.jsp">Medical Registration</a>
              <a class="dropdown-item" href="ShowMedical.jsp">Show Medical</a>
          </div>
        </li>
        <li class="nav-item">
            <a class="nav-link active" href="../logout.jsp">Logout
            <span class="visually-hidden">(current)</span>
          </a>
        </li>  
      
    </div>
  </div>
</nav>
<div class="container-fluid" style="min-height: 20px"></div>

</body>
</html>