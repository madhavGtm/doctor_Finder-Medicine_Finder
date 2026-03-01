<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Change Password</title>
<style>
    /* ===== Reset ===== */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-ser
    }

    /* ===== Navbar ===== */
    .navbar {
        background: linear-gradient(90deg, #0d47a1, #1976d2);
        color: white;
        padding: 10px 50px;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 3px 6px rgba(0,0,0,0.2);
        margin-top: -22px;
        margin-left: -22px;
        margin-right: -20px;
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


    /* ===== Form Styling ===== */
    body {
        background: #f5f5f5;
        padding: 20px;
    }

    h1 {
        text-align: center;
        margin-bottom: 20px;
        color: #0d47a1;
    }

    form {
        max-width: 400px;
        margin: 0 auto;
        background: #fff;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }

    form p {
        margin-bottom: 15px;
    }

    input[type="text"] {
        width: 100%;
        padding: 8px 10px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    button {
        width: 100%;
        padding: 10px;
        border: none;
        background: #0d47a1;
        color: #fff;
        font-size: 16px;
        border-radius: 4px;
        cursor: pointer;
        transition: background 0.3s;
    }

    button:hover {
        background: #1976d2;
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

<!-- ===== Change Password Form ===== -->
<br>
<h1>Change Password</h1>
<form method="post" action="Hospitalcp1.jsp">
    <p>Old Password
        <input type="text" name="opass">
    </p>
    <p>New Password
        <input type="text" name="npass">
    </p>
    <p>Confirm Password
        <input type="text" name="cpass">
    </p>
    <button type="submit">Update</button>
</form>

</body>
</html>
