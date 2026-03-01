<%@page import="madhavproject1.controller.MedicineController"%>
<%@page import="madhavproject1.pojo.Medicine"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="MedicalSession.jsp" %>
<%@page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show Medicine</title>
<style>
    /* ===== Reset ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: Arial, sans-serif;
    }

    body {
        background-color: #f0f2f5;
    }

    /* ===== Navbar ===== */
    .navbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        background: linear-gradient(90deg, #0d47a1, #1976d2);
        padding: 15px 30px;
        color: white;
    }

    .navbar h2 {
        font-size: 24px;
    }

    .navbar a {
        color: white;
        text-decoration: none;
        margin-left: 20px;
        font-weight: bold;
        transition: color 0.3s ease;
    }

    .navbar a:hover {
        color: #ffeb3b;
    }

    /* ===== Dropdown ===== */
    .dropdown {
        position: relative;
        display: inline-block;
    }

    .dropdown-content {
        display: none;
        position: absolute;
        background-color: #1976d2;
        min-width: 150px;
        border-radius: 5px;
        overflow: hidden;
        z-index: 1;
    }

    .dropdown-content a {
        color: white;
        padding: 10px 15px;
        text-decoration: none;
        display: block;
        transition: background 0.3s ease;
    }

    .dropdown-content a:hover {
        background-color: #0d47a1;
    }

    .dropdown:hover .dropdown-content {
        display: block;
    }

    /* ===== Container ===== */
    .container {
        max-width: 800px;
        margin: 30px auto;
        background-color: #fff;
        padding: 30px;
        border-radius: 10px;
        box-shadow: 0 10px 20px rgba(0,0,0,0.1);
    }

    h1 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    .medicine-info {
        margin-bottom: 25px;
        line-height: 1.6;
        color: #555;
    }

    form {
        display: inline-block;
        margin-right: 10px;
        margin-bottom: 20px;
    }

    button {
        background-color: #1976d2;
        color: white;
        padding: 8px 16px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
        transition: background 0.3s ease;
    }

    button:hover {
        background-color: #0d47a1;
    }

</style>
</head>
<body>

    <!-- Navbar -->
    <div class="navbar">
        <h2>Medical Portal</h2>
        <div>
            <a href="Medical_Home.jsp">Home</a>
            <div class="dropdown">
                <a href="#">Options &#9662;</a>
                <div class="dropdown-content">
                    <a href="MedicalCp.jsp">Change Password</a>
                    <a href="MedicineReg.jsp">Medicine Registration</a>
                    <a href="ShowMedicine.jsp">Show Medicine</a>
                </div>
            </div>
            <a href="Logout.jsp">Logout</a>
        </div>
    </div>

    <div class="container">
        <h1>Show Medicine</h1>
        <%
            MedicineController obj = new MedicineController();
            List<Medicine> lst = obj.fetchOne(e1);
            for(Medicine s : lst) {
        %>
            <div class="medicine-info">
                <strong>Id:</strong> <%= s.getId() %><br>
                <strong>Name:</strong> <%= s.getName() %><br>
                <strong>Type:</strong> <%= s.getType() %><br>
                <strong>Company:</strong> <%= s.getCompany() %><br>
                <strong>Details:</strong> <%= s.getDetails() %><br>
                <strong>Price:</strong> <%= s.getPrice() %><br>
            </div>

            <form method="post" action="UpdateMedicine.jsp">
                <input type="hidden" name="id" value="<%= s.getId() %>"/>
                <button type="submit">Update</button>
            </form>

            <form method="post" action="DeleteMedicine.jsp">
                <input type="hidden" name="id" value="<%= s.getId() %>"/>
                <button type="submit">Delete</button>
            </form>
            <hr style="margin: 20px 0;">
        <%
            }
        %>
    </div>

</body>
</html>
