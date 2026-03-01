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
    MedicineController obj=new MedicineController();
    int a=obj.delete(Integer.parseInt(id));
    String msg="Data not delete";
    if(a==1)
    {
    	msg="data delete";
    }
%>
<%=msg %>
</body>
</html>