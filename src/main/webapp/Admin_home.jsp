<%@page import="madhavproject1.controller.AdminController"%>
<%@page import="madhavproject1.pojo.Admin"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="AdminSession.jsp" %>

<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Profile</title>
<link rel="stylesheet" type="text/css" href="css/adminProfile.css">
</head>
<body>

<!-- ✅ Navbar Start -->
<nav class="navbar">
  <div class="logo">Admin </div>
  <ul class="nav-links">
      <li><a href="Admin_home.jsp">Admin Home</a></li>
    <li><a href="AdminReg.jsp">Register Admin</a></li>
    <li><a href="ShowAdmin.jsp">Show Admin</a></li>
   
    <li><a href="Logout.jsp" class="logout">Logout</a></li>
  </ul>
</nav>
<!-- ✅ Navbar End -->

<h1>Admin Profile</h1>

<div class="profile-container">
<%
   AdminController obj = new AdminController();
   List<Admin> lst = obj.FetchOne(e1);
   for(Admin s: lst) {
%>
    <p><span>Name:</span> <%=s.name%></p>
    <p><span>Address:</span> <%=s.address%></p>
    <p><span>Contact:</span> <%=s.contact%></p>
    <p><span>Email:</span> <%=e1%></p>
<%
   }
%>
</div>

<!-- Buttons -->
<div class="button-group">
  <form method="post" action="AdminChangePass.jsp">
    <input type="hidden" name="email" value="<%= e1 %>">
    <button type="submit">Change Password</button>
  </form>

  <form method="post" action="MedicalReg.jsp">
    <input type="hidden" name="email" value="<%= e1 %>">
    <button type="submit">Register Medical</button>
  </form>

  <form method="post" action="MedicalShow.jsp">
    <input type="hidden" name="email" value="<%= e1 %>">
    <button type="submit">Show Medical</button>
  </form>
</div>

</body>
</html>
<style>
/* ========== Navbar Styling ========== */
.navbar {
    background-color: #2d3436;
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 15px 50px;
    color: white;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
}

.logo {
    font-size: 22px;
    font-weight: bold;
}

.nav-links {
    list-style: none;
    display: flex;
    gap: 25px;
    margin: 0;
    padding: 0;
}

.nav-links li a {
    color: white;
    text-decoration: none;
    font-size: 16px;
    transition: 0.3s;
}

.nav-links li a:hover {
    text-decoration: underline;
    color: #bbdefb;
}

.logout {
    background:purple;
    padding: 6px 12px;
    border-radius: 6px;
    font-weight: bold;
}

.logout:hover {
    background: #b71c1c;
}

/* ========== Rest of your previous CSS (profile + buttons) ========== */
body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: linear-gradient(135deg,white , #bbdefb);
    color: #333;
    margin: 0;
    padding: 0;
}

h1 {
    text-align: center;
    color: #1565c0;
    margin-top: 30px;
}

.profile-container {
    background:white;
    max-width: 500px;
    margin: 40px auto;
    padding: 25px 35px;
    border-radius: 15px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

.profile-container p {
    font-size: 18px;
    line-height: 1.8;
    margin: 10px 0;
}

.profile-container span {
    font-weight: bold;
    color: #0d47a1;
}

.button-group {
    text-align: center;
    margin-top: 20px;
}

form {
    display: inline-block;
    margin: 10px 10px;
}

button {
    background-color: blue;
    color: white;
    border: none;
    padding: 10px 18px;
    border-radius: 8px;
    cursor: pointer;
    font-size: 15px;
    transition: 0.3s ease;
}

button:hover {
    background-color: #0d47a1;
    transform: translateY(-2px);
}

@media (max-width: 600px) {
    .profile-container {
        width: 85%;
        padding: 20px;
    }

    .nav-links {
        flex-direction: column;
        gap: 10px;
    }

    button {
        width: 100%;
    }
}

</style>