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

@WebServlet("/updatebranch")
public class UpdateBranchServlet extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		User admin = (User)req.getSession().getAttribute("admin");
		
		if(admin != null) {
			int id = Integer.parseInt(req.getParameter("id"));
			String branchName = req.getParameter("bn");
			String address = req.getParameter("address");
			long phoneNumber = Long.parseLong(req.getParameter("mob"));
			
			// Find Branch Object
			BranchDao dao = new BranchDao();
			Branch b = dao.findBranchById(id);
			
			// Set New Values
			b.setBranchname(branchName);
			b.setAddress(address);
			b.setPhonenumber(phoneNumber);
			
			// Update
			dao.createBranch(b);
			
			
			// Based On Admin Id Find All Branches
			int adminId = admin.getId();
			UserDao dao1 = new UserDao();
			
			User adminUser = dao1.findUserById(adminId);
			List<Branch> listofBranches = adminUser.getBranchs();
			
			// Store In Session Object
			req.getSession().setAttribute("list", listofBranches);
			
			resp.getWriter().print("<h1>Branch Updated Successfull</h1>");
			req.getRequestDispatcher("adminDashboard.jsp").include(req, resp);
		}
		else {
			req.getRequestDispatcher("userLogin.jsp").include(req, resp);
		}
	}
}
