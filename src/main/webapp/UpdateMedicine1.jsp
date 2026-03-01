<%@page import="madhavproject1.controller.MedicineController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
    String id=request.getParameter("id");
	String company=request.getParameter("company");
	String type=request.getParameter("type");
	String details=request.getParameter("details");
	String price=request.getParameter("price");
	String name=request.getParameter("name");
    MedicineController obj=new MedicineController();
    int a=obj.update(Integer.parseInt(id), name, type, company, details, price);
    String msg="data not update";
    if(a==1)
    {
    	msg="data update";
    }
    
%>
<%= msg %>
</body>
</html>