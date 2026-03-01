<%@page import="madhavproject1.controller.HospitalController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
     HospitalController ad=new HospitalController();
      int a=ad.savedata(st);
      String msg="data not saved";
      if(a==1)
      {
    	   msg="data saved";
      }
%>
<%= msg %>
<jsp:useBean id="tr" class="madhavproject1.pojo.Login"></jsp:useBean>
<jsp:setProperty property="*" name="tr"/>
<%
	HospitalController add = new HospitalController();
	int b=add.logindata(tr);
String ms = (b == 1) ? "Login data saved successfully" : "Login data not saved";
%>

<%=ms %>

</body>
</html>