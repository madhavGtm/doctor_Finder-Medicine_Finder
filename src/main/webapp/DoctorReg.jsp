<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="HospitalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Doctor Registration</title>
<style>
    /* ===== Reset & Base ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background: #f4f6f9;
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


    /* ===== Form Container ===== */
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
        transition: border 0.3s;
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
        margin-top: 10px;
    }

    button:hover {
        background: #0d47a1;
    }

    /* ===== Working Days Section ===== */
    .days {
        background: #f1f4fb;
        padding: 15px;
        border-radius: 8px;
        margin-top: 10px;
    }

    .days p {
        margin-bottom: 10px;
    }
</style>
</head>
<body>

    <!-- ===== Navbar ===== -->
    <div class="navbar">
        <h2>Hospital Dashboard</h2>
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

    <!-- ===== Doctor Registration Form ===== -->
    <div class="container">
        <form method="post" action="doctorReg1.jsp">
            <h1>Doctor Registration</h1>

            <p>Doctor ID
                <input type="text" name="id" required>
            </p>

            <p>Doctor Name
                <input type="text" name="name" required>
            </p>

            <p>Speciality
                <input type="text" name="spec" required>
            </p>

            <p>Timings
                <input type="text" name="time" required>
            </p>

            <div class="days">
                <p><strong>Working Days</strong></p>
                <p>Monday <input type="checkbox" name="mon"></p>
                <p>Tuesday <input type="checkbox" name="tues"></p>
                <p>Wednesday <input type="checkbox" name="wed"></p>
                <p>Thursday <input type="checkbox" name="thus"></p>
                <p>Friday <input type="checkbox" name="fri"></p>
                <p>Saturday <input type="checkbox" name="sat"></p>
                <p>Sunday <input type="checkbox" name="sun"></p>
            </div>

            <button type="submit">Submit</button>
        </form>
    </div>

</body>
</html>
