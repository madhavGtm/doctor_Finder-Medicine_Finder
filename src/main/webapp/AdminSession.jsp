<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
    String e1 = "", ut = "";
    session = request.getSession(false);
	if (session == null) {
      
       //out.println("Hello1<br/>");
        response.sendRedirect("../author.jsp");
      
    } 
    else 
    {
        try 
        {
            e1 = session.getAttribute("email").toString();
            ut = session.getAttribute("usertype").toString();

            if (!ut.equalsIgnoreCase("Admin")) {
              out.println("Hello2<br/>");
                //response.sendRedirect("../author.jsp");
               
            }
        } 
        catch (NullPointerException e) 
        {
           
            //out.println("Hello3<br/>");
            response.sendRedirect("../author.jsp");
            
        }
    }
%>


</body>
</html>