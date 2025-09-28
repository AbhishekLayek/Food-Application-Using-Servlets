package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.dao.BranchDao;
import com.dao.UserDao;
import com.dto.Branch;
import com.dto.User;

@WebServlet("/deleteBranch")
public class DeleteBranchServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		User admin = (User)req.getSession().getAttribute("admin");
		
		if(admin != null) {
			int branchId = Integer.parseInt(req.getParameter("id"));
			
			// Find By Branch Id
			
			BranchDao dao = new BranchDao();
			Branch branch = dao.findBranchById(branchId);
			
			
			// Delete
			dao.deleteBranch(branch);
			
			
			int adminId = admin.getId();
			UserDao dao1 = new UserDao();
			
			User adminUser = dao1.findUserById(adminId);
			List<Branch> listofBranches = adminUser.getBranchs();
			
			req.getSession().setAttribute("list", listofBranches);
			
			req.getRequestDispatcher("adminDashboard.jsp").include(req, resp);
		}
		else {
			req.getRequestDispatcher("userLogin.jsp").include(req, resp);
		}
	}
}
