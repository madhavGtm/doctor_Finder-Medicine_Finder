<%@page import="madhavproject1.controller.DoctorController"%>
<%@page import="madhavproject1.pojo.Doctor"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="HospitalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Doctor</title>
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
    }

    /* ===== Navbar ===== */
    .navbar {
        background: linear-gradient(90deg, #0d47a1, #1976d2);
        color: white;
        padding: 15px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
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

    /* ===== Container ===== */
    .container {
        width: 500px;
        margin: 60px auto;
        background: white;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        color: #0d47a1;
        margin-bottom: 25px;
    }

    p {
        margin-bottom: 15px;
        font-weight: 500;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-top: 5px;
        outline: none;
    }

    input[type="text"]:focus {
        border-color: #1976d2;
    }

    input[type="checkbox"] {
        margin-left: 10px;
        transform: scale(1.1);
    }

    button {
        width: 100%;
        padding: 10px;
        background: #1976d2;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        background: #0d47a1;
    }

    /* ===== Responsive Navbar ===== */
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

<!-- ===== Update Form ===== -->
<div class="container">
    <h1>Update Doctor</h1>
    <%
        String id = request.getParameter("id");
        DoctorController obj = new DoctorController();
        List<Doctor> lst = obj.fetchOne(Integer.parseInt(id));
        for (Doctor s : lst) {
    %>
    <form method="post" action="UpdateDoctor1.jsp">
        <p>Doctor ID
            <input type="text" readonly name="id" value="<%= s.getId() %>">
        </p>
        <p>Doctor Name
            <input type="text" name="name" value="<%= s.getName() %>">
        </p>
        <p>Speciality
            <input type="text" name="spec" value="<%= s.getSpec() %>">
        </p>
        <p>Timings
            <input type="text" name="time" value="<%= s.getTime() %>">
        </p>

        <h3>Working Days</h3>
        <p>Monday
            <input type="checkbox" name="mon" value="yes">
        </p>
        <p>Tuesday
            <input type="checkbox" name="tues" value="yes">
        </p>
        <p>Wednesday
            <input type="checkbox" name="wed" value="yes">
        </p>
        <p>Thursday
            <input type="checkbox" name="thus" value="yes">
        </p>
        <p>Friday
            <input type="checkbox" name="fri" value="yes">
        </p>
        <p>Saturday
            <input type="checkbox" name="sat" value="yes">
        </p>
        <p>Sunday
            <input type="checkbox" name="sun" value="yes">
        </p>

        <button type="submit">Submit</button>
    </form>
    <% } %>
</div>

</body>
</html>
