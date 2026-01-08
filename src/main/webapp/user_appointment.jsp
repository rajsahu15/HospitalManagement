
<%@page import="java.util.List"%>
<%@page import="com.entity.Doctor"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.DoctorDao"%>
<%
response.setHeader("Cache-Control", "no-cache");
response.setHeader("Cache-Control", "no-store");
response.setHeader("Pragma", "no-cache");
response.setDateHeader("Expires", 0);
%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Appointment</title>
<%@include file="../Component/Allcss.jsp"%>
<style type="text/css">
.paint-card {
	box-shadow: 0 0 10px 0 rgba(0, 0, 0, 0.3);
}

.backImg {
	background: Linear-gradient(rgba(0, 0, 0, .4), rgba(0, 0, 0, .4)),
		url("img/hospital.jpg");
	height: 20vh;
	width: 100%;
}
</style>
</head>
<body>
	<%@ include file="Component/Navbar.jsp"%>
	<div class="container-fluid backImg p-5">
		<p class="text-center fs-2 text-white"></p>
	</div>
	<div class="container p-3">
		<div class="row">
			<div class="col-md-6 p-5">
				<img alt="" src="Image/Doctor1.jpg">
			</div>
			<div class="col-md-6">
				<div class="card paint-card">
					<div class="card-body">
						<p class="text-center fs-3">User Appointment</p>
						
						<form class="row g-3" action="appAppointment" method="post">
							
							<input type="hidden" name="userid" value="${userObj.id}">
							
							<div class="col-md-6">
								<label for="inputEmail4" class="form-Label">FULL NAME</label> <input
									required type="text" class="form-control" name="fullname">
							</div>
							<div class="col-md-6">
								<label>GENDER </label> <select class="form-control"
									name="gender" required>
									<option value="male">Male</option>
									<option value="female">Female</option>
								</select>
							</div>
							<div class="col-md-6">
								<label for="inputEmail4" class="form-Label">AGE</label> <input
									required type="number" class="form-control" name="age">
							</div>
							<div class="col-md-6">
								<label for="inputEmail4" class="form-Label">APPOINTMENT
									DATE</label> <input required type="date" class="form-control"
									name="appoint_date">
							</div>
							<div class="col-md-6">
								<label for="inputEmail4" class="form-Label">EMAIL</label> <input
									required type="email" class="form-control" name="email">
							</div>
							<div class="col-md-6">
								<label for="inputEmail4" class="form-Label">Phone NO.</label> <input
									required type="number" max length="10" class="form-control"
									name="phno">
								<div class="col-md-6">
									<label for="inputEmail4" class="form-Label">DISEASES</label> <input
										required type="text" class="form-control" name="diseases">
								</div>
								<div class="col-md-6">
									<label for="inputPassword4" class="form-Label">DOCTOR</label> <select
										required class="form-control" name="doct">
										<option value="">--select--</option>
										
										<%
										DoctorDao dao = new DoctorDao(DBConnect.getconn());
											List<Doctor> list = dao.getAllDoctor();
											for(Doctor d : list){
										%>
										<option value="<%=d.getId()%> "><%=d.getFullName()%>(<%=d.getSpecialist()%>)</option>
										<%
										 }
										 %>
										
									</select>
								</div>
								<div class="col-md-12">
									<label>Full Address</label>
									<textarea required name="address" class="form-control" rows="3"
										cols=""></textarea>
								</div>
								<button class="col-md-6 offset-md-3 btn btn-success">Submit</button>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>