<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="madhavproject1.controller.MedicineController"%>
<%@page import="madhavproject1.pojo.Medicine"%>
<%@ include file="MedicalSession.jsp" %>
<%@page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Medicine</title>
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
        max-width: 500px;
        margin: 50px auto;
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

    form p {
        margin-bottom: 15px;
        font-size: 14px;
        color: #555;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
    }

    button {
        width: 100%;
        background-color: #1976d2;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 16px;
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
        <h1>Update Medicine</h1>
        <%
            String id = request.getParameter("id");
            MedicineController obj = new MedicineController();
            List<Medicine> lst = obj.fetchID(Integer.parseInt(id));
            for(Medicine s : lst) {
        %>
        <form method="post" action="UpdateMedicine1.jsp">
            <p>Medicine Id:</p>
            <input type="text" name="id" value="<%= s.getId() %>" readonly>
            <p>Medicine Name:</p>
            <input type="text" name="name" value="<%= s.getName() %>" required>
            <p>Medicine Company:</p>
            <input type="text" name="company" value="<%= s.getCompany() %>" required>
            <p>Medicine Type:</p>
            <input type="text" name="type" value="<%= s.getType() %>" required>
            <p>Unit Price:</p>
            <input type="text" name="price" value="<%= s.getPrice() %>" required>
            <p>Medicine Details:</p>
            <input type="text" name="details" value="<%= s.getDetails() %>" required>
            <p>Email:</p>
            <input type="text" name="email" value="<%= e1 %>" readonly>
            <button type="submit">Update</button>
        </form>
        <%
            }
        %>
    </div>

</body>
</html>
