<%@page import="madhavproject1.controller.AdminController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Save</title>
</head>
<body>


<jsp:useBean id="st" class="madhavproject1.pojo.Admin"></jsp:useBean>
<jsp:setProperty property="*" name="st"/>

<%
    AdminController ad = new AdminController();
    int a = ad.savedata(st);
    String msg = (a == 1) ? "Admin data saved successfully" : "Admin data not saved";
%>


<jsp:useBean id="tr" class="madhavproject1.pojo.Login"></jsp:useBean>
<jsp:setProperty property="*" name="tr"/>

<%
    AdminController add = new AdminController();
   	int b=add.logindata(tr);
    String ms = (b == 1) ? "Login data saved successfully" : "Login data not saved";
%>

<h1><%= msg %></h1>
<h1><%= ms %></h1>

</body>
</html>
