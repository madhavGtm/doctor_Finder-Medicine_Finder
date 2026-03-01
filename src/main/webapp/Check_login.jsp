<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="madhavproject1.controller.CheckLogin" %>
<%@ page import="madhavproject1.pojo.Login" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Check</title>
</head>
<body>

<%
    String email = request.getParameter("T1");
    String pass = request.getParameter("T2");

    CheckLogin obj = new CheckLogin();
    List<Login> lst = obj.login(email, pass); 

    String usertype = null;

    if (lst != null && !lst.isEmpty()) {  
        Login user = lst.get(0);           
        usertype = user.getUsertype();     

        session = request.getSession(true);
        session.setAttribute("email", email);
        session.setAttribute("usertype", usertype);

        if (usertype.equalsIgnoreCase("Admin")) {
            response.sendRedirect("Admin_home.jsp");
        } else if (usertype.equalsIgnoreCase("Hospital")) {
            response.sendRedirect("Hospital_Home.jsp");
        } 
        else if (usertype.equalsIgnoreCase("Medical")) {
            response.sendRedirect("Medical_Home.jsp");
    } 
    else {
       
        response.sendRedirect("LoginError.jsp");
    }
}
%>

</body>
</html>
