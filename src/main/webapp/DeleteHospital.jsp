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
<jsp:useBean id="st" class="madhavproject1.pojo.Hospital"></jsp:useBean>
<jsp:setProperty property="*" name="st"/>
<%
   String email=request.getParameter("email");
   HospitalController ct= new  HospitalController();
   int a=ct.delete(e1);
   String msg="Data not delete";
   if(a==1)
   {
	   msg="data delete";
   }

%>
<%=msg %>

</body>
</html>