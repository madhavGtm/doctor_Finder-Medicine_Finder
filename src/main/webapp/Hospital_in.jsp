<%@page import="madhavproject1.controller.HospitalController"%>
<%@page import="madhavproject1.pojo.Hospital"%>
<%@page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hospital List</title>
<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background-color: #f8f9fa;
    }

    /* ===== Navbar ===== */
    nav {
        background-color: #007bff;
        color: white;
        padding: 15px 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    nav h1 {
        margin: 0;
        font-size: 22px;
    }

    nav ul {
        list-style: none;
        margin: 0;
        padding: 0;
        display: flex;
        gap: 20px;
    }

    nav ul li {
        display: inline;
    }

    nav ul li a {
        color: white;
        text-decoration: none;
        font-weight: 500;
    }

    nav ul li a:hover {
        text-decoration: underline;
    }

    /* ===== Hospital Container ===== */
    .container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 20px;
        padding: 30px;
    }

    .card {
        background-color: white;
        border-radius: 12px;
        box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        padding: 20px;
        transition: transform 0.2s;
    }

    .card:hover {
        transform: translateY(-5px);
    }

    .card h2 {
        color: #007bff;
        margin-bottom: 10px;
        font-size: 20px;
    }

    .card p {
        margin: 5px 0;
        color: #333;
    }

    .label {
        font-weight: 600;
        color: #555;
    }
</style>
</head>
<body>

<!-- ===== Navigation Bar ===== -->
<nav>
    <h1>Hospital Directory</h1>
    <ul>
       <li><a href="index.jsp">Home</a></li>
              <li><a href="Hospital_in.jsp">Hospital</a></li>
             <li><a href="Doctoe_in.jsp">Doctor</a></li>
             <li><a href="Medicine_in.jsp">Medicine</a></li>
        <li><a href="LoginForm.jsp">Login</a></li>
    </ul>
</nav>

<!-- ===== Hospital List ===== -->
<div class="container">
<%
    HospitalController obj = new HospitalController();
    List<Hospital> lst = obj.fetchAll();

    for(Hospital s : lst) {
%>
    <div class="card">
        <h2><%= s.getName() %></h2>
        <p><span class="label">Owner:</span> <%= s.getOwner() %></p>
        <p><span class="label">Address:</span> <%= s.getAddress() %></p>
        <p><span class="label">Contact:</span> <%= s.getContact() %></p>
        <p><span class="label">Email:</span> <%= s.getEmail() %></p>
        <p><span class="label">Emergency Services:</span> <%= s.getEmergency() %></p>
        <p><span class="label">Operation Hours:</span> <%= s.getOperation() %></p>
    </div>
<%
    }
%>
</div>

</body>
</html>
