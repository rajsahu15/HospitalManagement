package com.admin.Servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.SpecialistDao;
import com.db.DBConnect;

@WebServlet("/addSpecialist")
public class AddSpecialist extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String specName = req.getParameter("specName");
		SpecialistDao dao = new SpecialistDao(DBConnect.getconn());
		boolean f = dao.addSpecialist(specName);

			HttpSession session = req.getSession();

			if (f) {
				session.setAttribute("user", "Specialist Added");
				RequestDispatcher rd = req.getRequestDispatcher("Admin/index.jsp");

				rd.forward(req, resp);

			} else {
				RequestDispatcher rd = req.getRequestDispatcher("Admin/index.jsp");
				req.setAttribute("msg", "Login Failed");

				rd.forward(req, resp);

			}

		}
	}
