<nav class="navbar navbar-expand-lg navbar-dark bg-success">
	<div class="container-fluid">
		<a class="navbar-brand" href="index.jsp"><i
			class="fas fa-clinic-medical"></i> MEDI HOME</a>
		<button class="navbar-toggler" type="button" data-bs-toggle="collapse"
			data-bs-target="#navbarSupportedContent"
			aria-controls="navbarSupportedContent" aria-expanded="false"
			aria-label="Toggle navigation">
			<span class="navbar-toggler-icon"></span>
		</button>
		<div class="collapse navbar-collapse" id="navbarSupportedContent">

			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="home.jsp"><i
						class="fa-solid fa-right-to-bracket"></i>HOME</a></li>

				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="Admin/doctor.jsp"><i
						class="fa-solid fa-right-to-bracket"></i>DOCTOR</a></li>

				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="Admin/view_doctor.jsp"><i
						class="fa-solid fa-right-to-bracket"></i>VIEW DOCTOR</a></li>

				<li class="nav-item"><a class="nav-link active"
					aria-current="page" href="Patient.jsp">PATIENT</a></li>

			</ul>

			<form class="d-flex">
				<div class="dropdown">
					<button class="btn btn-light dropdown-toggle" type="button"
						id="dropdownMenuButton1" data-bs-toggle="dropdown"
						aria-expanded="false">Admin</button>
					<ul class="dropdown-menu" aria-labelledby="dropdownMenuButton1">
						<li><a class="dropdown-item" href="LogoutController">Logout</a></li>
					</ul>
				</div>
			</form>
		</div>
	</div>
</nav>