<%@page import="madhavproject1.controller.DoctorController"%>
<%@page import="madhavproject1.pojo.Doctor"%>
<%@ include file="HospitalSession.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="st" class="madhavproject1.pojo.Doctor"></jsp:useBean>

<%
	String id=request.getParameter("id");
	String name=request.getParameter("name");
	String spec=request.getParameter("spec");
	String time=request.getParameter("time");
	String mon=request.getParameter("mon");
	String tues=request.getParameter("tues");
	String wed=request.getParameter("wed");
	String thus=request.getParameter("thus");
	String fri=request.getParameter("fri");
	String sat=request.getParameter("sat");
	String sun=request.getParameter("sun");
    DoctorController obj=new DoctorController();
    int a=obj.update(Integer.parseInt(id), name, spec, time, mon, tues, wed, thus, fri, sat, sun);
    String	msg="data not saved";
    if(a==1)
    {
    	msg="data saved";
    }
%>

<%=msg %>
</body>
</html>