<%@page import="madhavproject1.controller.MedicalController"%>
<%@page import="madhavproject1.pojo.Medical"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="MedicalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
    String pass=request.getParameter("pass");
    String npass=request.getParameter("newpass");
    String cpass=request.getParameter("cpass");
    MedicalController obj=new MedicalController();
    
    int a=obj.changePass(e1, pass, npass);
    String msg="Password not Change";
    if(a==1)
    {
    	msg="Password Change";
    }
    
%>
<%=msg %>
</body>
</html>