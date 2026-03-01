<%@page import="madhavproject1.controller.HospitalController"%>
<%@page import="madhavproject1.pojo.Hospital"%>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="HospitalSession.jsp"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hospital Profile</title>
<style>
    /* ===== Base Styles ===== */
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
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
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
    /* ===== Dropdown ===== */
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

/* Show dropdown on hover */
.dropdown:hover .dropdown-content {
    display: block;
}



    /* ===== Profile Card ===== */
    .profile-container {
        max-width: 600px;
        margin: 50px auto;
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

    .info {
        margin-bottom: 15px;
        font-size: 16px;
        line-height: 1.6;
    }

    .info span {
        font-weight: bold;
        color: #0d47a1;
    }

    /* ===== Buttons ===== */
    .btn {
        display: inline-block;
        padding: 10px 25px;
        border: none;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
        margin: 10px 5px;
        transition: 0.3s;
    }

    .btn-update {
        background-color: #1976d2;
        color: white;
    }

    .btn-update:hover {
        background-color: #0d47a1;
    }

    .btn-delete {
        background-color: #d32f2f;
        color: white;
    }

    .btn-delete:hover {
        background-color: #b71c1c;
    }

</style>
</head>
<body>

    <!-- ===== Navbar ===== -->
    <div class="navbar">
        <h2>Hospital</h2>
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

    <!-- ===== Profile Section ===== -->
    <div class="profile-container">
        <h1>Hospital Profile</h1>
        <%
            HospitalController st = new HospitalController();
            List<Hospital> lst = st.fetchOne(e1);
            for(Hospital s : lst) {
        %>
            <div class="info"><span>Name:</span> <%= s.getName() %></div>
            <div class="info"><span>Owner:</span> <%= s.getOwner() %></div>
            <div class="info"><span>Email:</span> <%= e1 %></div>
            <div class="info"><span>Address:</span> <%= s.getAddress() %></div>
            <div class="info"><span>Contact:</span> <%= s.getContact() %></div>
            <div class="info"><span>Emergency:</span> <%= s.getEmergency() %></div>
            <div class="info"><span>Operation Facility:</span> <%= s.getOperation() %></div>
            <div class="info"><span>Speciality:</span> <%= s.getSpeciality() %></div>
            <div class="info"><span>AC Beds:</span> <%= s.getAcbeds() %></div>
            <div class="info"><span>Non AC Beds:</span> <%= s.getNonacbeds() %></div>

            <form method="post" action="UpdateHospital.jsp" style="display:inline;">
                <input type="hidden" name="email" value="<%= e1 %>">
                <button class="btn btn-update" type="submit">Update</button>
            </form>

            <form method="post" action="DeleteHospital.jsp" style="display:inline;">
                <input type="hidden" name="email" value="<%= e1 %>">
                <button class="btn btn-delete" type="submit">Delete</button>
            </form>
        <%
            }
        %>
    </div>

</body>
</html>
