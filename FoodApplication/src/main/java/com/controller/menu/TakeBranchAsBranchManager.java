package com.controller.menu;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.dao.BranchDao;
import com.dto.Branch;
import com.dto.User;

@WebServlet("/takeBranchAsBranchManager")
public class TakeBranchAsBranchManager extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int branchId = Integer.parseInt(req.getParameter("id"));
		
		
		User branchmanager = (User)req.getSession().getAttribute("branchmanager");
		
		if(branchmanager != null) {
			
			// Find Branch
			
			BranchDao dao = new BranchDao();
			Branch branch = dao.findBranchById(branchId);
			
			// Set Status To True
			
			branch.setStatus(true);
			
			List<User> listOfUser = branch.getUsers();
			
			listOfUser.add(branchmanager); // Mapping
			
			dao.createBranch(branch);
			
			req.getSession().setAttribute("branch", branch);
			req.getSession().setAttribute("branchmanager", branchmanager);
			
			req.getRequestDispatcher("createMenu.jsp").include(req, resp);
		}
		else
		{
			req.getRequestDispatcher("userLogin.jsp").include(req, resp);
		}
	}
}
