<%@page import="madhavproject1.controller.DoctorController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="madhavproject1.pojo.Doctor" %>
    <%@ include file="HospitalSession.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="tr" class="madhavproject1.pojo.Doctor"></jsp:useBean>
<jsp:setProperty property="*" name="tr"/>
<%
	
	DoctorController obj = new DoctorController();
	int a = obj.savedata(tr);
	String msg = "data not saved";
	if (a == 1) {
	    msg = "data saved";
	}
	%>
	
	

	<h1><%=msg %></h1>
</body>
</html>