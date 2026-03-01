<%@page import="madhavproject1.controller.MedicalController"%>
<%@page import="madhavproject1.pojo.Medical"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f4f4f4;
    }

    .navbar {
        background-color: #333;
        overflow: hidden;
    }

    .navbar a {
        float: left;
        display: block;
        color: #f2f2f2;
        text-align: center;
        padding: 14px 20px;
        text-decoration: none;
    }

    .navbar a:hover {
        background-color: #ddd;
        color: black;
    }

    .container {
        margin: 80px auto;
        padding: 20px;
        max-width: 500px;
        background-color: white;
        border-radius: 8px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        text-align: center;
    }

    .message {
        font-size: 20px;
        color: #333;
        padding: 10px;
    }

    .success {
        color: green;
    }

    .error {
        color: red;
    }
</style>
</head>
<body>
<div class="navbar">
    <a href="Admin_home.jsp">Admin Home</a>
   <a href="AdminReg.jsp">Register Admin</a>
    <a href="ShowAdmin.jsp">Show Admin</a>
    <a href="MedicalReg.jsp">Register Medical</a>
    <a href="MedicalShow.jsp">Show Medical</a>
    <a href="Logout.jsp" class="logout">Logout</a>
</div>
<div class="container">
<%
    String email=request.getParameter("email");
    MedicalController obj=new MedicalController();
    int a=obj.delete(email);
    String msg="data not delete";
    if(a==1)
    {
    	msg="data Delete";
    }
%>
  <p class="message" ><%= msg %></p>
</div>
</body>
</html>