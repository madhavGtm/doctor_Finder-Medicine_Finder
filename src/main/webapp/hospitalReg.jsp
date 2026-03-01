<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hospital Registration</title>
<style>
    /* ===== Reset & Base ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background: #f5f7fa;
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
        color: #333;
    }

    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 6px;
        margin-top: 5px;
        outline: none;
        transition: border 0.3s;
    }

    input[type="text"]:focus, input[type="password"]:focus {
        border-color: #1976d2;
    }

    input[type="radio"] {
        margin-left: 10px;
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

    <!-- ===== Registration Form ===== -->
    <div class="container">
        <form method="post" action="hospitalReg1.jsp">
            <h1>Hospital Registration</h1>

            <p>Name <input type="text" name="name" required></p>
            <p>Owner <input type="text" name="owner" required></p>
            <p>Address <input type="text" name="address" required></p>
            <p>Contact <input type="text" name="contact" required></p>
            <p>Speciality <input type="text" name="speciality" required></p>

            <p>Emergency
                <input type="radio" name="emergency" value="yes" required/>Yes
                <input type="radio" name="emergency" value="no"/>No
            </p>

            <p>Operation Facility
                <input type="radio" name="operation" value="yes" required/>Yes
                <input type="radio" name="operation" value="no"/>No
            </p>

            <p>AC Beds <input type="text" name="acbeds" required></p>
            <p>Non AC Beds <input type="text" name="nonacbeds" required></p>
            <p>Email <input type="text" name="email" required></p>
            <p>Password <input type="password" name="pass" required></p>
            <p>Confirm Password <input type="password" name="cpass" required></p>

            <p><button type="submit">Submit</button></p>
        </form>
    </div>

</body>
</html>
