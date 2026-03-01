<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<style>
    /* ===== Body & Layout ===== */
    body {
        font-family: Arial, sans-serif;
        
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* ===== Form Container ===== */
    form {
        background-color:white;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.2);
        width: 300px;
    }

    /* ===== Form Heading ===== */
    form h2 {
        text-align: center;
        margin-bottom: 30px;
        color: #333;
    }

    /* ===== Input Fields ===== */
    input[type="text"], input[type="password"] {
        width: 100%;
        padding: 12px 15px;
        margin: 8px 0 20px 0;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
        font-size: 14px;
    }

    /* ===== Submit Button ===== */
    button {
        width: 100%;
        background-color: #2575fc;
        color: white;
        padding: 12px;
        border: none;
        border-radius: 5px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s ease;
    }

    button:hover {
        background-color: #6a11cb;
    }

    /* ===== Paragraph Styling ===== */
    p {
        font-size: 14px;
        color: #555;
    }
</style>
</head>
<body>
    <form method="post" action="Check_login.jsp">
        <h2>Login</h2>
        <p>Email:</p>
        <input type="text" name="T1" required>
        <p>Password:</p>
        <input type="password" name="T2" required>
        <button type="submit">Login</button>
    </form>
</body>
</html>
