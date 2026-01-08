package com.user.Servlet;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.UserDao;
import com.db.DBConnect;
import com.entity.User;

@WebServlet("/LoginUser")
public class LoginUser extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String email = request.getParameter("email");
		String password = request.getParameter("password");
		System.out.println(email);
		System.out.println(password);
		// String full_name=request.getParameter("full_name");

		UserDao ud = new UserDao(DBConnect.getconn());
		int i = ud.loginUser(email, password);
		System.out.println("Value of i:" + i);
		if (i != 0) {
			HttpSession session = request.getSession();
			session.setAttribute("email", email);
			session.setAttribute("ms", "Welcome To User Login");
			response.sendRedirect("index.jsp");
		} else {
			RequestDispatcher rd = request.getRequestDispatcher("userLogin.jsp");
			request.setAttribute("msg2", "Incorrect email or password");
		    User u=new User();
			request.setAttribute("user",u.getFullname());
			rd.forward(request, response);
		}

	}

}
