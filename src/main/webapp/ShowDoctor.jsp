<%@page import="java.util.*"%>
<%@page import="madhavproject1.controller.DoctorController"%>
<%@page import="madhavproject1.pojo.Doctor"%>
<%@ include file="HospitalSession.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor List</title>
<style>
/* ===== Navbar ===== */
.navbar {
    background: linear-gradient(90deg, #0d47a1, #1976d2);
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 12px 30px;
    color: white;
}
.navbar h1 {
    font-size: 22px;
    margin: 0;
}
.navbar ul {
    list-style: none;
    margin: 0;
    padding: 0;
    display: flex;
}
.navbar li {
    position: relative;
    margin: 0 10px;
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

/* ===== Dropdown Menu ===== */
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

/* Show dropdown on hover */
.dropdown:hover .dropdown-content {
    display: block;
}

/* ===== Page Layout ===== */
body {
    font-family: "Segoe UI", sans-serif;
    margin: 0;
    background: #f4f7fc;
}

/* ===== Container ===== */
.container {
    width: 50%;
    max-width: 1000px;
    margin: 40px auto;
}

/* ===== Doctor Card ===== */
.card {
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 3px 8px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}
.card h3 {
    margin-top: 0;
    color: #0d47a1;
}
.card p {
    margin: 6px 0;
}


button {
    padding: 8px 18px;
    border: none;
    border-radius: 8px;
    font-weight: bold;
    cursor: pointer;
    transition: 0.3s;
}
button[type="submit"] {
    margin-right: 10px;
}
button:hover {
    transform: scale(1.05);
}
.update-btn {
    background: #1976d2;
    color: white;
}
.delete-btn {
    background: #d32f2f;
    color: white;
}
</style>
</head>
<body>

<!-- ===== Navbar ===== -->
<div class="navbar">
    <h1>Hospital Dashboard</h1>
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
                <a href="DoctorReg.jsp">Register Doctor</a>
                <a href="ShowDoctor.jsp">Show Doctor</a>
            </div>
        </li>

        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</div>

<!-- ===== Content ===== -->
<div class="container">
    <h2>Doctor List</h2>
    <%
        DoctorController obj = new DoctorController();
        List<Doctor> lst = obj.FechAll();
        for(Doctor s : lst) {
    %>
        <div class="card">
            <h3><%= s.getName() %> (<%= s.getSpec() %>)</h3>
            <p><b>ID:</b> <%= s.getId() %></p>
            <p><b>Time:</b> <%= s.getTime() %></p>
            <p><b>Monday:</b> <%= s.getMon() %></p>
            <p><b>Tuesday:</b> <%= s.getTues() %></p>
            <p><b>Wednesday:</b> <%= s.getWed() %></p>
            <p><b>Thursday:</b> <%= s.getThus() %></p>
            <p><b>Friday:</b> <%= s.getFri() %></p>
            <p><b>Saturday:</b> <%= s.getSat() %></p>
            <p><b>Sunday:</b> <%= s.getSun() %></p>
            
            <form method="post" action="UpdateDoctor.jsp" style="display:inline;">
                <input type="hidden" name="id" value="<%= s.getId()%>">
                <button type="submit" class="update-btn">Update</button>
            </form>
            
            <form method="post" action="DeleteDoctor.jsp" style="display:inline;">
                <input type="hidden" name="id" value="<%= s.getId()%>">
                <button type="submit" class="delete-btn">Delete</button>
            </form>
        </div>
    <%
        }
    %>
</div>

</body>
</html>
