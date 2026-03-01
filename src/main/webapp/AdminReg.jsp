<%@ include file="AdminSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Registration</title>
    <style>
        /* Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background-color: #f4f6f8;
        }

        /* Navbar */
        .navbar {
            background-color: #2c3e50;
            color: white;
            padding: 15px 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .navbar .logo {
            font-size: 20px;
            font-weight: bold;
        }

        .navbar ul {
            list-style-type: none;
            display: flex;
            gap: 15px;
        }

        .navbar ul li {
            position: relative;
        }

        .navbar ul li a {
            color: white;
            text-decoration: none;
            font-weight: 500;
            padding: 5px 10px;
            display: block;
        }

        .navbar ul li a:hover {
            text-decoration: underline;
        }

        /* Dropdown */
        .navbar ul li .dropdown-content {
            display: none;
            position: absolute;
            top: 100%;
            left: 0;
            background-color: #34495e;
            min-width: 180px;
            border-radius: 5px;
            overflow: hidden;
            z-index: 1000;
        }

        .navbar ul li .dropdown-content a {
            padding: 10px 15px;
            color: white;
            font-weight: normal;
        }

        .navbar ul li .dropdown-content a:hover {
            background-color: #2c3e50;
        }

        .navbar ul li:hover .dropdown-content {
            display: block;
        }

        /* Form Container */
        .form-container {
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 85vh;
            padding: 20px;
        }

        .form {
            background-color: #ffffff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px;
        }

        .form h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #333;
        }

        .form label {
            display: block;
            margin-bottom: 6px;
            font-weight: bold;
            color: #444;
        }

        .form input {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
            transition: border-color 0.3s;
        }

        .form input:focus {
            border-color: #2980b9;
            outline: none;
        }

        .form button {
            width: 100%;
            padding: 10px;
            background-color: #2980b9;
            color: white;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .form button:hover {
            background-color: #2471a3;
        }

        @media (max-width: 500px) {
            .navbar {
                flex-direction: column;
                align-items: flex-start;
            }

            .navbar ul {
                flex-direction: column;
                gap: 10px;
                margin-top: 10px;
            }
        }
    </style>
</head>
<body>

    <!-- Navbar -->
    <!-- Navbar -->
<div class="navbar">
    <div class="logo">Admin Panel</div>
    <ul>
        <li><a href="Admin_home.jsp">Admin Home</a></li>

        <!-- Dropdown for Registration -->
        <li>
            <a href="#">Register &#9662;</a>
            <div class="dropdown-content">
                <a href="AdminReg.jsp">Register Admin</a>
                <a href="MedicalReg.jsp">Register Medical</a>
            </div>
        </li>

        <!-- Dropdown for Show/Manage -->
        <li>
            <a href="#">Manage &#9662;</a>
            <div class="dropdown-content">
                <a href="ShowAdmin.jsp">Show Admin</a>
                <a href="MedicalShow.jsp">Show Medical</a>
            </div>
        </li>

        <li><a href="AdminChangePass.jsp">Change Password</a></li>
        <li><a href="Logout.jsp">Logout</a></li>
    </ul>
</div>


    <!-- Registration Form -->
    <div class="form-container">
        <form method="post" action="AdminReg1.jsp" class="form">
            <h2>Admin Registration</h2>

            <label for="name">Name:</label>
            <input type="text" name="name" id="name" required>

            <label for="address">Address:</label>
            <input type="text" name="address" id="address" required>

            <label for="contact">Contact:</label>
            <input type="text" name="contact" id="contact">

            <label for="email">Email:</label>
            <input type="email" name="email" id="email" required>

            <label for="password">Password:</label>
            <input type="password" name="password" id="password" required minlength="6">

            <button type="submit">Submit</button>
        </form>
    </div>

</body>
</html>
