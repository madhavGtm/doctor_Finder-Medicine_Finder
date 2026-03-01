<%@page import="madhavproject1.controller.HospitalController"%>
<%@page import="madhavproject1.pojo.Hospital"%>
<%@page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="HospitalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hospital Profile</title>
<style>
    /* ===== Reset & Base ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background: #f4f7fb;
        color: #333;
        padding: 0;
    }

    /* ===== Navbar ===== */
    .navbar {
        background: linear-gradient(90deg, #0d47a1, #1976d2);
        color: white;
        padding: 15px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
    }

    .navbar .logo {
        font-size: 24px;
        font-weight: bold;
    }

    .navbar ul {
        list-style: none;
        display: flex;
        align-items: center;
        margin: 0;
    }

    .navbar li {
        position: relative;
        margin-left: 20px;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        padding: 8px 12px;
        display: block;
        font-weight: bold;
        transition: 0.3s;
    }

    .navbar a:hover {
        background: rgba(255,255,255,0.2);
        border-radius: 5px;
    }

    /* ===== Dropdown ===== */
    .dropdown-content {
        display: none;
        position: absolute;
        background-color: white;
        min-width: 180px;
        box-shadow: 0px 4px 8px rgba(0,0,0,0.1);
        border-radius: 8px;
        top: 100%;
        left: 0;
        z-index: 1;
    }

    .dropdown-content a {
        color: #0d47a1;
        padding: 10px 15px;
        text-decoration: none;
        display: block;
        font-weight: normal;
    }

    .dropdown-content a:hover {
        background-color: #f1f1f1;
    }

    .dropdown:hover .dropdown-content {
        display: block;
    }

    /* ===== Profile Container ===== */
    .profile-container {
        max-width: 600px;
        margin: 50px auto 50px auto;
        background: white;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .profile-container h1 {
        text-align: center;
        color: #0d47a1;
        margin-bottom: 25px;
    }

    .profile-container p {
        font-size: 16px;
        margin-bottom: 12px;
    }

    .profile-container button {
        margin-top: 10px;
        padding: 10px 15px;
        background: #1976d2;
        color: white;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        font-size: 16px;
        transition: 0.3s;
        margin-right: 10px;
    }

    .profile-container button:hover {
        background: #0d47a1;
    }

    form {
        display: inline-block;
    }

    /* ===== Responsive ===== */
    @media screen and (max-width: 768px) {
        .navbar {
            flex-direction: column;
            align-items: flex-start;
        }

        .navbar ul {
            flex-direction: column;
            width: 100%;
        }

        .navbar li {
            margin-left: 0;
            width: 100%;
        }

        .navbar a {
            width: 100%;
        }

        .dropdown-content {
            position: relative;
            top: 0;
        }

        .profile-container button {
            width: 100%;
            margin-bottom: 10px;
        }

        form {
            display: block;
        }
    }
</style>
</head>
<body>

<!-- ===== Navbar ===== -->
<div class="navbar">
    <div class="logo">Hospital</div>
    <ul>
        <li><a href="Hospital_Home.jsp">Home</a></li>

        <li class="dropdown">
            <a href="#">Hospital ▾</a>
            <div class="dropdown-content">
                <a href="hospitalReg.jsp">Register Hospital</a>
                <a href="ShowHospital.jsp">Show Hospital</a>
                <a href="HospitalCp.jsp">Change Password</a>
            </div>
        </li>

        <li class="dropdown">
            <a href="#">Doctor ▾</a>
            <div class="dropdown-content">
                <a href="DoctorReg.jsp">Doctor Register</a>
                <a href="ShowDoctor.jsp">Show Doctor</a>
            </div>
        </li>

        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</div>

<!-- ===== Hospital Profile ===== -->
<div class="profile-container">
<h1>Hospital Profile</h1>
<%
   HospitalController obj = new HospitalController();
   List<Hospital> lst = obj.fetchOne(e1); 
   for(Hospital s : lst) {
%>
<p><strong>Name:</strong> <%= s.getName() %></p>
<p><strong>Address:</strong> <%= s.getAddress() %></p>
<p><strong>Contact:</strong> <%= s.getContact() %></p>
<p><strong>Owner:</strong> <%= s.getOwner() %></p>
<p><strong>Speciality:</strong> <%= s.getSpeciality() %></p>
<% } %>
</div>
</body>
</html>
