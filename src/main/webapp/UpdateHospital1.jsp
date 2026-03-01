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
    String name=request.getParameter("name");
	String owner=request.getParameter("owner");
	String address=request.getParameter("address");
	String contact=request.getParameter("contact");
	String emergency=request.getParameter("emergency");
	String operation=request.getParameter("operation");
	String non=request.getParameter("nonacbeds");
	String ac=request.getParameter("acbeds");
	String  spec=request.getParameter("speciality");
	

	HospitalController obj=new HospitalController();
	int a=obj.update(name, owner, address,Integer.parseInt(contact), emergency,Integer.parseInt(non), operation, spec, Integer.parseInt(ac), e1);	
    String msg="Data not Update"; 
	if(a==1)
     {
    	 msg="Data Update";
     }
%>
<h1><%=msg %></h1>
</body>
</html>