<%@page import="madhavproject1.controller.MedicalController"%>
<%@page import="madhavproject1.controller.HospitalController"%>
<%@page import="java.util.*"%>
<%@page import="madhavproject1.pojo.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Select Doctor Type & Medicine</title>
<style>
    /* ===== Reset & Base Styles ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Arial, sans-serif;
    }

    body {
        background: #f4f7fb;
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

    .navbar ul li {
        display: inline;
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
        max-width: 800px;
        background: white;
        margin: 50px auto;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h2 {
        text-align: center;
        color: #0077b6;
        margin-bottom: 30px;
    }

    form {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
    }

    select {
        padding: 10px;
        font-size: 15px;
        width: 60%;
        border: 1px solid #ccc;
        border-radius: 6px;
        outline: none;
        transition: 0.3s;
    }

    select:focus {
        border-color: #0077b6;
        box-shadow: 0 0 5px rgba(0, 119, 182, 0.3);
    }

    input[type="submit"] {
        background-color: #0077b6;
        color: white;
        border: none;
        padding: 10px 20px;
        font-size: 15px;
        border-radius: 6px;
        cursor: pointer;
        transition: background 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #023e8a;
    }

    hr {
        border: none;
        height: 1px;
        background-color: #ddd;
        margin: 30px 0;
    }

    /* ===== Responsive ===== */
    @media (max-width: 700px) {
        form {
            flex-direction: column;
            gap: 15px;
        }

        select {
            width: 100%;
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
      	  
    </div>

    <!-- ===== Page Content ===== -->
    <div class="container">
        <h2>Search Doctor or Medicine</h2>

        <!-- Doctor Selection -->
        <form method="post" action="SearchDoctor.jsp">
            <label for="S1">Select Doctor Type:</label>
            <select name="S1" id="S1" required>
                <option>-- Select Speciality --</option>
                <%
                    HospitalController obj = new HospitalController();
                    List<String> lst = obj.fetchSpecialities();
                    for (String speciality : lst) {
                %>
                    <option><%= speciality %></option>
                <%
                    }
                %>
            </select>
            <input type="submit" value="Search">
        </form>

        <hr>

        <!-- Medicine Selection -->
        <form method="post" action="SearchMedical.jsp">
            <label for="S2">Select Medicine:</label>
            <select name="S2" id="S2" required>
                <option>-- Select Medicine --</option>
                <%
                    MedicalController obj1 = new MedicalController();
                    List<String> lst1 = obj1.fetchmedical();
                    for (String name : lst1) {
                %>
                    <option><%= name %></option>
                <%
                    }
                %>
            </select>
            <input type="submit" value="Search">
        </form>
    </div>

</body>
</html>
