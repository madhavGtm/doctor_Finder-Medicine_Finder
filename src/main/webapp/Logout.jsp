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
     session=request.getSession(false);
     if(session==null)
     {
         response.sendRedirect("index.jsp");
     }
     else
     {
         try
         {
             session.removeAttribute("email");
             session.removeAttribute("usertype");
             session.invalidate();
             response.sendRedirect("index.jsp");
         }
         catch(NullPointerException e)
         {
             response.sendRedirect("index.jsp");
         }
     }

%>
</body>
</html>