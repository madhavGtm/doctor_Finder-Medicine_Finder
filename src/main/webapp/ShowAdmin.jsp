<%@page import="madhavproject1.controller.AdminController"%>
<%@page import="madhavproject1.pojo.Admin"%>
<%@page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin List</title>

<style>
    /* ====== Base Styling ====== */
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
       background-color: #f4f6f8;
        margin: 0;
        padding: 0;
    }

    /* ====== Navbar ====== */
    .navbar {
        background-color: #2d3436;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 14px 40px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.3);
        position: sticky;
        top: 0;
        z-index: 100;
    }

    .navbar h2 {
        margin: 0;
        font-size: 22px;
        letter-spacing: 1px;
    }

    .nav-links {
        list-style: none;
        display: flex;
        gap: 25px;
        margin: 0;
        padding: 0;
    }

    .nav-links li {
        position: relative;
    }

    .nav-links li a {
        color: white;
        text-decoration: none;
        font-size: 16px;
        transition: color 0.3s;
        padding: 5px 10px;
        display: block;
    }

    .nav-links li a:hover {
        color: #74b9ff;
    }

    /* ===== Dropdown ===== */
    .nav-links li .dropdown-content {
        display: none;
        position: absolute;
        top: 100%;
        left: 0;
        background-color: #34495e;
        min-width: 160px;
        border-radius: 5px;
        overflow: hidden;
        z-index: 1000;
    }

    .nav-links li .dropdown-content a {
        padding: 10px 15px;
        color: white;
        font-weight: normal;
    }

    .nav-links li .dropdown-content a:hover {
        background-color: #2d3436;
    }

    .nav-links li:hover .dropdown-content {
        display: block;
    }

    /* ====== Page Heading ====== */
    h1 {
        text-align: center;
        color: #2d3436;
        margin-top: 40px;
        margin-bottom: 30px;
    }

    /* ====== Admin Cards ====== */
    .admin-container {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 50px;
        padding: 20px 50px;
    }

    .admin-card {
        background: #fff;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.2);
        width: 280px;
        padding: 20px;
        height:180px;
        transition: transform 0.3s, box-shadow 0.3s;
    }

    .admin-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    .admin-card p {
        font-size: 20px;
        color: #2d3436;
        margin: 8px 0;
    }

    .admin-card p span {
        font-weight: bold;
        color: #0984e3;
    }

    /* ====== Footer ====== */
    footer {
        text-align: center;
        padding: 15px;
        background-color: #2d3436;
        color: white;
        margin-top: 40px;
        font-size: 14px;
    }
</style>
</head>

<body>
    <!-- ===== Navbar ===== -->
    <nav class="navbar">
        <h2>Admin Panel</h2>
        <ul class="nav-links">
            <li><a href="Admin_home.jsp">Admin Home</a></li>

            <!-- Dropdown for Registration -->
            <li>
                <a href="#">Register &#9662;</a>
                <div class="dropdown-content">
                    <a href="AdminReg.jsp">Register Admin</a>
                    <a href="MedicalReg.jsp">Register Medical</a>
                </div>
            </li>

            <!-- Dropdown for Show -->
            <li>
                <a href="#">Manage &#9662;</a>
                <div class="dropdown-content">
                    <a href="ShowAdmin.jsp">Show Admin</a>
                    <a href="MedicalShow.jsp">Show Medical</a>
                </div>
            </li>
			<li><a href="AdminChangePass">Change password</a></li>	
            <li><a href="Logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <h1>All Registered Admins</h1>

    <div class="admin-container">
    <%
        AdminController controller = new AdminController();
        List<Admin> lst = controller.fetchAll();
        for(Admin s : lst) {
    %>
        <div class="admin-card">
            <p><span>Name:</span> <%= s.getName() %></p>
            <p><span>Address:</span> <%= s.getAddress() %></p>
            <p><span>Contact:</span> <%= s.getContact() %></p>
            <p><span>Email:</span> <%= s.getEmail() %></p>
        </div>
    <%
        }
    %>
    </div>
</body>
</html>
