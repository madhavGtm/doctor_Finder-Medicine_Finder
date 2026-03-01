<%@page import="java.awt.print.Printable"%>
<%@page import="madhavproject1.controller.MedicalController"%>
<%@page import="madhavproject1.pojo.Medical"%>
<%@ include file="AdminSession.jsp" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="st" class="madhavproject1.pojo.Medical"></jsp:useBean>
<%

  	String store=request.getParameter("store");
	String lic=request.getParameter("license");
	String owner=request.getParameter("owner");
	String address=request.getParameter("address");
	String contact=request.getParameter("contact");
	String email=request.getParameter("email");
   MedicalController obj=new MedicalController();
   int a=obj.update(email, owner, address, lic, contact, store);
   String msg="data not saved";
   if(a==1)
   {
	   msg="data saved";
   }
   

%>
<%=msg %>
</body>
</html>