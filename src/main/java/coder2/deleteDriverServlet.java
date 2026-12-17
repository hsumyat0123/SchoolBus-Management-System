package coder2;

import db.DatabaseConnection;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;

/**
 * Servlet implementation class deleteDriverServlet
 */
@WebServlet("/deleteDriverServlet")
public class deleteDriverServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public deleteDriverServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String driverId = request.getParameter("driverId");
		String studentId = request.getParameter("studentId");

	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        java.sql.Connection con = DatabaseConnection.getConnection();

	        String del = "delete from driver where dr_id=?";
	        PreparedStatement ps = con.prepareStatement(del);
	        ps.setString(1, driverId);
	        int row=ps.executeUpdate();

	        if(row>0) {
	        	response.sendRedirect("driver.jsp");
	        }
	        ps.close();
	        
	        String del1 = "delete from student where s_id=?";
	        PreparedStatement ps1 = con.prepareStatement(del1);
	        ps1.setString(1, studentId);
	        int row1 = ps1.executeUpdate();
	        
	        if(row1>0) {
	        	response.sendRedirect("studentDetail.jsp");
	        }
	        ps1.close();
	        con.close();
	    }catch (ClassNotFoundException | SQLException e) {
        	response.setContentType("text/html");
            response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
        }
	}

}
