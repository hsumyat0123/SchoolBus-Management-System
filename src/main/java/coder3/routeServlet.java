package coder3;

import db.DatabaseConnection;

import java.sql.*;
import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * Servlet implementation class routeServlet
 */
@WebServlet("/routeServlet")
public class routeServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public routeServlet() {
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
//		String driverName = request.getParameter("driverName");
//        String driverLicence = request.getParameter("driverLicence");
//        String carType = request.getParameter("carType");
        String route = request.getParameter("route");
//        String routeStart = request.getParameter("rstart");
//	    String routeEnd = request.getParameter("rend"); 
	    
	    try {
	        Class.forName("com.mysql.cj.jdbc.Driver");
	        Connection conn = DatabaseConnection.getConnection();
	        String sql = "select d.dr_name, d.dr_licence, c.car_licence, r.ro_number, r.ro_start, r.ro_end"
	        		+ "from route join driver d ON r.dr_id = d.dr_id join car c ON r.car_id = c.car_id"
	        		+ " where r.ro_number = ?";

	        
			PreparedStatement pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, route);
			ResultSet rs = pstmt.executeQuery();
			int seat = 20;
			if (rs.next()) {
				HttpSession s = request.getSession();
				String driverName = rs.getString("dr_name");
		        String driverLicence = rs.getString("dr_licence");
		        String carType = rs.getString("car_type");
		        String routeNumber = rs.getString("ro_number");
		        String routeStart = rs.getString("ro_start");
		        String routeEnd = rs.getString("ro_end");
			   
   
			   request.getRequestDispatcher("register.jsp").forward(request, response);
}
	    } catch (ClassNotFoundException | SQLException e) {
	        response.setContentType("text/html");
	        response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
	    } 
	}

}
