<%@page import="madhavproject1.controller.DoctorController"%>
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
<jsp:useBean id="st" class="madhavproject1.pojo.Doctor"></jsp:useBean>
<%
   String id=request.getParameter("id");
   DoctorController  obj=new DoctorController();
   int a=obj.delete(Integer.parseInt(id));
   String msg="data not delete";
   if(a==1)
   {
	   msg="data delete";
   }
   

%>
<%=msg %>

</body>
</html>