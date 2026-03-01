<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@include file="AdminSession.jsp" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<form method="post" action="AdminChangepass1.jsp">
   <input type="hidden" name="email" value="<%=e1 %>" >
    <p>Old Password: <input type="password" name="opass"></p>
    <p>New Password: <input type="password" name="npass"></p>
    <p>Confirm Password: <input type="password" name="cpass">
	<button type="submit">Change Password</button>
</form>
</body>
</html>