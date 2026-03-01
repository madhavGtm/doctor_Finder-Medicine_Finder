<%@page import="madhavproject1.controller.MedicineController"%>
<%@page import="madhavproject1.pojo.Medicine"%>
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
<jsp:useBean id="st" class="madhavproject1.pojo.Medicine"></jsp:useBean>
<jsp:setProperty property="*" name="st"/>
<%
    MedicineController obj=new MedicineController();
    int a=obj.savedata(st);
    String msg="Data not saved";
    if(a==1)
    {
    	msg="data Saved";
    }
%>
<%=msg %>
</body>
</html>