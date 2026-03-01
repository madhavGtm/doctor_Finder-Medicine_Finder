<%@page import="madhavproject1.controller.AdminController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ include file="AdminSession.jsp" %>
<% 
   String oldpass=request.getParameter("opass");
   String newpass=request.getParameter("npass");
   String cpass=request.getParameter("cpass");
  
   
   AdminController ac=new AdminController();
   int a=ac.changePass(e1, oldpass, newpass);
   String msg="Data not saved";
   if(a==1)
   {
	   msg="Data  saved";
   }
   
%>
 
<%=msg %>
</body>
</html>