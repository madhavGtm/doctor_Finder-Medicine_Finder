<%@page import="madhavproject1.controller.MedicalController"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ include file="AdminSession.jsp"  %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<jsp:useBean id="st" class="madhavproject1.pojo.Medical"></jsp:useBean>
<jsp:setProperty property="*" name="st"/>
<%
	MedicalController obj=new MedicalController();
	int a=obj.savedata(st);
	String msg="Data not saved";
	if(a==1)
	{
		msg="data saved";
	}

%>
<%=msg %>
<jsp:useBean id="tr" class="madhavproject1.pojo.Login"></jsp:useBean>
<jsp:setProperty property="*" name="tr"/>
<%
      MedicalController ad = new MedicalController();
      int b=ad.data(tr);
      String ms="Login data not saved";
	if(a==1 && b==1)
	{
		ms="login data Saved";
	}
     
%>
<%=ms %>

</body>
</html>