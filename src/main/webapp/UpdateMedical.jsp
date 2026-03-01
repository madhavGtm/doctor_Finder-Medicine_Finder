<%@page import="madhavproject1.controller.MedicalController"%>
<%@page import="madhavproject1.pojo.Medical"%>
<%@page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Medical Store Details</title>
<style>
    body {
       font-family: 'Segoe UI', Arial, sans-serif;
       background: linear-gradient(135deg, #74b9ff, #a29bfe);
       margin: 0;
       padding: 0;
    }

    /* ===== Navbar ===== */
    .navbar {
        background-color: #2d3436;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 20px;
        color: white;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        position: relative;
    }

    .navbar h2 {
        margin: 0;
        font-size: 22px;
    }

    .nav-links {
        list-style: none;
        display: flex;
        margin: 0;
        padding: 0;
        gap: 20px;
    }

    .nav-links li {
        position: relative;
    }

    .nav-links a {
        color: white;
        text-decoration: none;
        padding: 5px 10px;
        display: block;
        transition: 0.3s;
    }

    .nav-links a:hover {
        background-color: #34495e;
        border-radius: 4px;
    }

    /* Dropdown */
    .dropdown-content {
        display: none;
        position: absolute;
        top: 100%;
        left: 0;
        background-color: #34495e;
        min-width: 160px;
        border-radius: 4px;
        overflow: hidden;
        z-index: 1000;
    }

    .dropdown-content a {
        padding: 10px 15px;
        color: white;
    }

    .dropdown-content a:hover {
        background-color: #2d3436;
    }

    .nav-links li:hover .dropdown-content {
        display: block;
    }

    /* Hamburger */
    .hamburger {
        display: none;
        flex-direction: column;
        cursor: pointer;
        gap: 4px;
    }

    .hamburger div {
        width: 25px;
        height: 3px;
        background-color: white;
    }

    /* ===== Container ===== */
    .container {
        margin: 40px auto;
        padding: 20px;
        background-color: white;
        max-width: 400px;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }


    form p {
        margin: 15px 0;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        background-color: #4CAF50;
        color: white;
        padding: 12px 20px;
        border: none;
        border-radius: 4px;
        cursor: pointer;
        width: 100%;
    }

    button:hover {
        background-color: #45a049;
    }

    /* ===== Responsive ===== */
    @media (max-width: 768px) {
        .nav-links {
            display: none;
            flex-direction: column;
            width: 100%;
            background-color: #2d3436;
            position: absolute;
            top: 60px;
            left: 0;
            padding: 10px 0;
        }

        .nav-links li {
            text-align: center;
        }

        .nav-links li:hover .dropdown-content {
            position: relative;
        }

      

        .nav-links.active {
            display: flex;
        }
    }
</style>
</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <h2>Admin Panel</h2>
   
    <ul class="nav-links">
        <li><a href="Admin_home.jsp">Admin Home</a></li>

        <!-- Dropdown for Register -->
        <li>
            <a href="#">Register &#9662;</a>
            <div class="dropdown-content">
                <a href="AdminReg.jsp">Register Admin</a>
                <a href="MedicalReg.jsp">Register Medical</a>
            </div>
        </li>

        <!-- Dropdown for Manage -->
        <li>
            <a href="#">Manage &#9662;</a>
            <div class="dropdown-content">
                <a href="ShowAdmin.jsp">Show Admin</a>
                <a href="MedicalShow.jsp">Show Medical</a>
            </div>
        </li>

        <li><a href="AdminChangepass.jsp">Change password</a></li>
        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</div>

<div class="container">
    <h2>Update Medical Store Details</h2>
<%
    String email = request.getParameter("email");
    MedicalController obj = new MedicalController();
    List<Medical> lst = obj.fetchOne(email);
    for (Medical s : lst) {
%>
    <form method="post" action="UpdateMedical1.jsp">
        <p>Store Name:<input type="text" name="store" value="<%=s.getStore()%>"></p>
        <p>Owner:<input type="text" name="owner" value="<%=s.getOwner()%>"></p>
        <p>Address:<input type="text" name="address" value="<%=s.getAddress()%>"></p>
        <p>License:<input type="text" name="license" value="<%=s.getLicense()%>"></p>
        <p>Contact:<input type="text" name="contact" value="<%=s.getContact()%>"></p>
        <p>Email:<input type="text" readonly name="email" value="<%=s.getEmail()%>"></p>
        <button type="submit">Update</button>
    </form>
<%
    }
%>
</div>

<script>
    function toggleMenu() {
        document.querySelector('.nav-links').classList.toggle('active');
    }
</script>

</body>
</html>
