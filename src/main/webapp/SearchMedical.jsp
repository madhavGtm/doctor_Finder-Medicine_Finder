<%@page import="madhavproject1.controller.View_Medicine"%>
<%@page import="madhavproject1.pojo.ViewMedicine"%>
<%@page import="java.util.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Medicine Details</title>
<style>
    /* ===== Reset & Base Styles ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Arial, sans-serif;
    }

    body {
        background-color: #f4f7fb;
        color: #333;
    }

    /* ===== Navbar ===== */
    .navbar {
        background-color: #0077b6;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 40px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    }

    .navbar h1 {
        font-size: 22px;
        letter-spacing: 1px;
    }

    .navbar ul {
        list-style: none;
        display: flex;
        gap: 20px;
    }

    .navbar ul li a {
        color: white;
        text-decoration: none;
        font-weight: 500;
        transition: 0.3s;
    }

    .navbar ul li a:hover {
        color: #caf0f8;
    }

    /* ===== Container ===== */
    .container {
        max-width: 1100px;
        margin: 40px auto;
        padding: 20px;
        background: white;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    .heading {
        text-align: center;
        color: #0077b6;
        margin-bottom: 30px;
        font-size: 26px;
        font-weight: bold;
    }

    /* ===== Two Column Layout ===== */
    .details-box {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 30px;
        padding: 20px;
    }

    .section {
        background: #f9fcff;
        border-radius: 10px;
        padding: 20px 25px;
        box-shadow: 0 2px 6px rgba(0,0,0,0.05);
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .section:hover {
        transform: translateY(-3px);
        box-shadow: 0 6px 14px rgba(0,0,0,0.1);
    }

    .section h3 {
        color: #023e8a;
        margin-bottom: 15px;
        border-bottom: 2px solid #0077b6;
        display: inline-block;
        padding-bottom: 5px;
    }

    .section p {
        margin-bottom: 10px;
        line-height: 1.6;
        font-size: 15px;
    }

    .label {
        font-weight: 600;
        color: #0077b6;
    }

    /* ===== Responsive ===== */
    @media (max-width: 800px) {
        .details-box {
            grid-template-columns: 1fr;
        }
    }
</style>
</head>
<body>

    <!-- ===== Navbar ===== -->
    <div class="navbar">
        <h1>Doctor Finder</h1>
        <ul>
             <li><a href="index.jsp">Home</a></li>
              <li><a href="Hospital_in.jsp">Hospital</a></li>
             <li><a href="Doctoe_in.jsp">Doctor</a></li>     
             <li><a href="Medicine_in.jsp">Medicine</a></li>
        <li><a href="LoginForm.jsp">Login</a></li>
      	 
        </ul>
    </div>

    <!-- ===== Page Content ===== -->
    <div class="container">
        <div class="heading">Available Medicine & Medical Store Details</div>

        <%
            String name = request.getParameter("S2");
            View_Medicine obj = new View_Medicine();
            List<ViewMedicine> lst = obj.fetch(name);
                for (ViewMedicine s : lst) {
        %>
            <div class="details-box">
                <!-- Medicine Information (Left) -->
                <div class="section">
                    <h3> Medicine Details</h3>
                    <p><span class="label">Medicine Name:</span> <%= s.getName() %></p>
                    <p><span class="label">Company:</span> <%= s.getCompany() %></p>
                    <p><span class="label">Type:</span> <%= s.getType() %></p>
                    <p><span class="label">Price:</span> ₹<%= s.getPrice() %></p>
                    <p><span class="label">Details:</span> <%= s.getDetails() %></p>
                </div>

                <!-- Medical Store Information (Right) -->
                <div class="section">
                    <h3> Medical Store Details</h3>
                    <p><span class="label">Store Name:</span> <%= s.getStore() %></p>
                    <p><span class="label">Owner:</span> <%= s.getOwner() %></p>
                    <p><span class="label">Address:</span> <%= s.getAddress() %></p>
                    <p><span class="label">Contact:</span> <%= s.getContact() %></p>
                    <p><span class="label">Email:</span> <%= s.getEmail() %></p>
                </div>
            </div>
       
          <%
            }
        %>
    </div>

</body>
</html>
