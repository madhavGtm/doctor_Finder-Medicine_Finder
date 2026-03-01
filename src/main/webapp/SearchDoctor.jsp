<%@page import="madhavproject1.controller.HospitalController"%>
<%@page import="madhavproject1.controller.DoctorController"%>
<%@page import="madhavproject1.pojo.Doctor"%>
<%@page import="madhavproject1.pojo.Hospital"%>
<%@page import="java.util.*"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Search Result</title>

<style>
    /* ====== Reset & Base ====== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Poppins', sans-serif;
    }

    body {
        background-color: #f5f7fa;
        color: #333;
    }

    /* ====== Navbar ====== */
    .navbar {
        background-color: #0077b6;
        padding: 15px 40px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 3px 6px rgba(0,0,0,0.1);
    }

    .navbar h1 {
        color: white;
        font-size: 22px;
        font-weight: 600;
    }

    .navbar ul {
        list-style: none;
        display: flex;
        gap: 25px;
    }

    .navbar ul li a {
        color: white;
        text-decoration: none;
        font-weight: 500;
        transition: color 0.3s ease;
    }

    .navbar ul li a:hover {
        color: #caf0f8;
    }

    /* ====== Container (Main Layout) ====== */
    .container {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        max-width: 1100px;
        margin: 40px auto;
        gap: 30px;
    }

    .section {
        background: white;
        width: 42%;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }
      .section1 {
        background: white;
        width: 50%;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    h3 {
        color: #0077b6;
        border-bottom: 2px solid #90e0ef;
        padding-bottom: 5px;
        margin-bottom: 15px;
    }

    p {
        margin: 8px 0;
        line-height: 1.5;
    }

    hr {
        border: none;
        height: 1px;
        background-color: #ddd;
        margin: 20px 0;
    }

    .highlight {
        background-color: #e3f2fd;
        padding: 3px 8px;
        border-radius: 6px;
    }

    /* Responsive */
    @media (max-width: 900px) {
        .container {
            flex-direction: column;
        }
        .section {
            width: 100%;
        }
    }
</style>
</head>
<body>

    <!-- ===== NAVBAR ===== -->
    <div class="navbar">
        <h1>Hospital Finder</h1>
        <ul>
            <li><a href="index.jsp">Home</a></li>
       		<li><a href="Hospital_in.jsp">Hospital</a></li>
            <li><a href="Doctoe_in.jsp">Doctor</a></li>     
            <li><a href="Medicine_in.jsp">Medicine</a></li>
        <li><a href="LoginForm.jsp">Login</a></li>
        </ul>
    </div>

    <!-- ===== MAIN CONTENT ===== -->
    <div class="container">
        <!-- ===== DOCTOR SECTION ===== -->
        <div class="section">
            <%
                String spec = request.getParameter("S1");
                DoctorController doctorController = new DoctorController();
                List<Doctor> doctorList = doctorController.fetch(spec);

                
                    for (Doctor d : doctorList) {
            %>
                <h3>Doctor Details</h3>
                <p><b>Name:</b> <span class="highlight"><%= d.getName() %></span></p>
                <p><b>Available Time:</b> <%= d.getTime() %></p>
                <p><b>Speciality:</b> <%= spec %></p>
                <p><b>Available Days:</b>
                <%
                    if ("Yes".equalsIgnoreCase(d.getMon())) out.print(" Monday ");
                    if ("Yes".equalsIgnoreCase(d.getTues())) out.print(" Tuesday ");
                    if ("Yes".equalsIgnoreCase(d.getWed())) out.print(" Wednesday ");
                    if ("Yes".equalsIgnoreCase(d.getThus())) out.print(" Thursday ");
                    if ("Yes".equalsIgnoreCase(d.getFri())) out.print(" Friday ");
                    if ("Yes".equalsIgnoreCase(d.getSat())) out.print(" Saturday ");
                    if ("Yes".equalsIgnoreCase(d.getSun())) out.print(" Sunday ");
                %>
                </p>
                <hr>
            <%
                    }
                
            %>
        </div>

        <!-- ===== HOSPITAL SECTION ===== -->
        <div class="section1">
            <%
                HospitalController hospitalController = new HospitalController();
                List<Hospital> hospitalList = hospitalController.fetch(spec);

            
              
           
                    for (Hospital h : hospitalList) {
            %>
                <h3>Hospital Details</h3>
                <p><b>Name:</b> <span class="highlight"><%= h.getName() %></span></p>
                <p><b>Address:</b> <%= h.getAddress() %></p>
                <p><b>Contact:</b> <%= h.getContact() %></p>
                <p><b>Owner:</b> <%= h.getOwner() %></p>
                <hr>
            <%
                    
                }
            %>
        </div>
    </div>

</body>
</html>
