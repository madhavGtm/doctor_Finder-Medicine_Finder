<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="AdminSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Medical Registration</title>

<style>
    /* ====== Base Page Styling ====== */
    body {
        font-family: 'Segoe UI', Arial, sans-serif;
        background: linear-gradient(135deg, #81ecec, #74b9ff);
        margin: 0;
        padding: 0;
    }

    /* ====== Navbar ====== */
    .navbar {
        background-color: #2d3436;
        color: white;
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 14px 40px;
        box-shadow: 0 2px 8px rgba(0,0,0,0.3);
        position: sticky;
        top: 0;
        z-index: 100;
    }

    .navbar h2 {
        margin: 0;
        font-size: 22px;
        letter-spacing: 1px;
    }

    .nav-links {
        list-style: none;
        display: flex;
        gap: 25px;
        margin: 0;
        padding: 0;
    }

    .nav-links li {
        position: relative;
    }

    .nav-links li a {
        color: white;
        text-decoration: none;
        font-size: 16px;
        transition: color 0.3s;
        padding: 5px 10px;
        display: block;
    }

    .nav-links li a:hover {
        color: #74b9ff;
    }

    /* ===== Dropdown ===== */
    .nav-links li .dropdown-content {
        display: none;
        position: absolute;
        top: 100%;
        left: 0;
        background-color: #34495e;
        min-width: 160px;
        border-radius: 5px;
        overflow: hidden;
        z-index: 1000;
    }

    .nav-links li .dropdown-content a {
        padding: 10px 15px;
        color: white;
        font-weight: normal;
    }

    .nav-links li .dropdown-content a:hover {
        background-color: #2d3436;
    }

    .nav-links li:hover .dropdown-content {
        display: block;
    }

    /* ====== Form Container ====== */
    .container {
        background: #fff;
        width: 400px;
        margin: 70px auto;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 6px 15px rgba(0,0,0,0.2);
    }

    h1 {
        text-align: center;
        color: #2d3436;
        margin-bottom: 25px;
    }

    .input-field {
        margin-bottom: 15px;
    }

    label {
        display: block;
        margin-bottom: 6px;
        color: #2d3436;
        font-weight: bold;
        font-size: 14px;
    }

    input[type="text"], input[type="password"], input[type="email"] {
        width: 100%;
        padding: 10px;
        border: 1px solid #b2bec3;
        border-radius: 6px;
        font-size: 14px;
        transition: border-color 0.3s;
    }

    input:focus {
        outline: none;
        border-color: #0984e3;
    }

    /* ====== Submit Button ====== */
    button {
        width: 100%;
        background: #0984e3;
        color: white;
        border: none;
        padding: 12px;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s;
    }

    button:hover {
        background: #74b9ff;
    }

</style>
</head>

<body>
    <!-- ===== Navbar ===== -->
    <nav class="navbar">
        <h2>Admin Panel</h2>
        <ul class="nav-links">
            <li><a href="Admin_home.jsp">Admin Home</a></li>

            <!-- Dropdown for Registration -->
            <li>
                <a href="#">Register &#9662;</a>
                <div class="dropdown-content">
                    <a href="AdminReg.jsp">Register Admin</a>
                    <a href="MedicalReg.jsp">Register Medical</a>
                </div>
            </li>

            <!-- Dropdown for Show -->
            <li>
                <a href="#">Manage &#9662;</a>
                <div class="dropdown-content">
                    <a href="ShowAdmin.jsp">Show Admin</a>
                    <a href="MedicalShow.jsp">Show Medical</a>
                </div>
            </li>
			<li><a href="AdminChangePass.jsp">Change password</a></li>	
            <li><a href="Logout.jsp">Logout</a></li>
        </ul>
    </nav>

    <!-- ===== Medical Registration Form ===== -->
    <div class="container">
        <h1>Medical Registration</h1>
        <form method="post" action="MedicalReg1.jsp">
            <div class="input-field">
                <label for="store">Store Name</label>
                <input type="text" name="store" id="store" required>
            </div>

            <div class="input-field">
                <label for="owner">Owner</label>
                <input type="text" name="owner" id="owner" required>
            </div>

            <div class="input-field">
                <label for="address">Address</label>
                <input type="text" name="address" id="address" required>
            </div>

            <div class="input-field">
                <label for="license">License</label>
                <input type="text" name="license" id="license" required>
            </div>

            <div class="input-field">
                <label for="contact">Contact</label>
                <input type="text" name="contact" id="contact">
            </div>

            <div class="input-field">
                <label for="email">Email</label>
                <input type="email" name="email" id="email" required>
            </div>

            <div class="input-field">
                <label for="pass">Password</label>
                <input type="password" name="pass" id="pass" required>
            </div>

            <div class="input-field">
                <label for="cpass">Confirm Password</label>
                <input type="password" name="cpass"  required>
            </div>

            <button type="submit">Register</button>
            
        </form>
    </div>
</body>
</html>
