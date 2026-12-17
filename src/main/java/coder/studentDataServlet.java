package coder;

import db.DatabaseConnection;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class studentDataServlet
 */
@WebServlet("/studentDataServlet")
public class studentDataServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public studentDataServlet() {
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
		PrintWriter out = response.getWriter();
		String name = request.getParameter("name");
		String rollno = request.getParameter("rollno");
		String year = request.getParameter("year");
		String gender = request.getParameter("gender");
		String route = request.getParameter("route");
		String phone = request.getParameter("phone");
		String address = request.getParameter("address");
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			java.sql.Connection con = DatabaseConnection.getConnection();
			String routeSql = "SELECT ro_id FROM route WHERE ro_number = ?";
		    PreparedStatement routeStmt = con.prepareStatement(routeSql);
		    routeStmt.setString(1, route);
		    ResultSet routeRs = routeStmt.executeQuery();
		    Integer roId = null;
		    if (routeRs.next()) {
		        roId = routeRs.getInt("ro_id");
		    }
		    routeStmt.close();
		    
		    String sql = "INSERT INTO student (s_name, s_rollno, year, phone, address,gender, ro_id) VALUES (?, ?, ?, ?, ?, ?,?)";
		    PreparedStatement ps = con.prepareStatement(sql);
		    ps.setString(1, name);
		    ps.setString(2, rollno);
		    ps.setString(3, year);
		    ps.setString(4, phone);
		    ps.setString(5, address);
		    ps.setString(6, gender);
		    ps.setObject(7, roId); 
		    int rows = ps.executeUpdate();
		    
		    if (rows > 0) {
		        response.sendRedirect("register.html");
		    }
            ps.close();
            con.close();
		}
		catch (ClassNotFoundException | SQLException e) {
        	response.setContentType("text/html");
            response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
        }
	}

}
