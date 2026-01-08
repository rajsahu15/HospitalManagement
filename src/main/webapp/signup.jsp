<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="Component/Allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@include file="Component/Navbar.jsp"%>
	<div class="container p-5">
		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card paint-card">
					<div class="card-body">
					<%String ms=(String)request.getAttribute("msg"); %>
					<% if(ms==null){%>
						<p class="fs-4 text-center ">User Register</p>

						<form action="User_register" method="post">
							<div class="mb-3">
								<label class="form-label">Full Name</label> <input required
									name="fullname" type="text" class="form-control">
							</div>
							<label class="form-label">Email Address</label> <input required
								name="email" type="email" class="form-control">
					</div>
					<div class="mb-3">
						<label class="form-label">Password</label> <input required
							name="password" type="password" class="form-control">
					</div>
					<center>
						<button type="Submit" class="btn btn-success ">Register</button>
					</center>
					</form>
					<%}else
					{
						out.print("<h1 style='color:green;'>"+ms+"</h1>");
					}%>
				</div>
			</div>
		</div>
	</div>
	</div>

</body>

</html>