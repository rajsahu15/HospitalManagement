<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Admin Login Page</title>
<%@include file="Component/Allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}
</style>
</head>
<body>
	<%@ include file="Component/Navbar.jsp"%>

	<div class="container p-5">
		<%
		String ms = (String) request.getAttribute("msg");
		if (ms != null) {
			out.print("<h1 align=center style='color:red;'>" + ms + "</h1><br><br>");
		}
		%>


		<div class="row">
			<div class="col-md-4 offset-md-4">
				<div class="card paint-card">
					<div class="card-body">
						<p class="fs-4 text-center ">Admin Login</p>
						<form action="adminLogin" method="post">
							<div class="mb-3">
								<label class="form-label">Email address</label> <input required
									name="email" type="email" class="form-control">
							</div>
							<div class="mb-3">
								<label class="form-label">Password</label> <input required
									name="password" type="password" class="form-control">
							</div>
							<center>
								<button type="submit" class="btn btn-success ">Login</button>
							</center>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>

</body>
</html>