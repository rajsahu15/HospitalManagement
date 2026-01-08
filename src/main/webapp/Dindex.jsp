<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="../Component/Allcss.jsp"%>
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<h1>Doctor Dashboard</h1>
	
	<%
							String ms = (String) session.getAttribute("success");
							if (ms != null) {
								out.print(ms);
							}
							%>
</body>
</html>