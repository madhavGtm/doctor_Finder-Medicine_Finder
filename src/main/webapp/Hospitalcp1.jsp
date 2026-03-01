<%@page import="madhavproject1.controller.HospitalController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="HospitalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
  String oldpass=request.getParameter("opass");
  String newpass=request.getParameter("npass");
  String cpass=request.getParameter("cpass");
  
  HospitalController obj = new HospitalController();
   int a= obj.changepass(e1, oldpass, newpass);
   String msg="Password do not update";
   if(a==1)
   {
	   msg="password change";
   }
%>
<%=msg %>
</body>
</html>