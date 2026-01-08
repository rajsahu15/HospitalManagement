package com.admin.Servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.DoctorDao;
import com.db.DBConnect;

@WebServlet("/deleteDoctor")
public class DeleteDoctor extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		DoctorDao dao = new DoctorDao(DBConnect.getconn());
		HttpSession session = req.getSession();

		if (dao.deleteDoctor(id)) {
			session.setAttribute("user", "Doctor Delete Successfully");
			RequestDispatcher rd = req.getRequestDispatcher("Admin/view_doctor.jsp");

			rd.forward(req, resp);
		} else {
			RequestDispatcher rd = req.getRequestDispatcher("Admin/view_doctor.jsp");
			req.setAttribute("msg", "Something Went Wrong");
			rd.forward(req, resp);
		}

		super.doGet(req, resp);
	}

}
