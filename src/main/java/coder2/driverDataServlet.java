package coder2;

import db.DatabaseConnection;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class driverDataServlet
 */
@WebServlet("/driverDataServlet")
public class driverDataServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public driverDataServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String driverName = request.getParameter("driverName");
        String driverLicence = request.getParameter("driverLicence");
        String carLicence = request.getParameter("carLicence");
        String carType = request.getParameter("carType");
        String route = request.getParameter("route");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String routeStart = request.getParameter("rstart");
	    String routeEnd = request.getParameter("rend");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DatabaseConnection.getConnection();

            Integer carId = null;
            String insertCarSQL = "INSERT INTO car (car_licence, car_type) VALUES (?, ?)";
            PreparedStatement carStmt = conn.prepareStatement(insertCarSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            carStmt.setString(1, carLicence);
            carStmt.setString(2, carType);
            carStmt.executeUpdate();

            ResultSet rs = carStmt.getGeneratedKeys();
            if (rs.next()) {
                carId = rs.getInt(1);
            }
            carStmt.close();

            Integer driverId = null;
            String insertDriverSQL = "INSERT INTO driver (dr_name, dr_licence, dr_phone, dr_address,car_id) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement driverStmt = conn.prepareStatement(insertDriverSQL, PreparedStatement.RETURN_GENERATED_KEYS);
            driverStmt.setString(1, driverName);
            driverStmt.setString(2, driverLicence);
            driverStmt.setString(3, phone);
            driverStmt.setString(4, address);
            driverStmt.setInt(5, carId); 
            driverStmt.executeUpdate();
            rs = driverStmt.getGeneratedKeys();
            if (rs.next()) {
                driverId = rs.getInt(1);
            }
            driverStmt.close();

            String insertRouteSQL = "INSERT INTO route (ro_number,ro_start,ro_end,dr_id, car_id) VALUES (?,?,?,?,?)";
            PreparedStatement routeStmt = conn.prepareStatement(insertRouteSQL);
            routeStmt.setString(1, route);
            routeStmt.setString(2, routeStart);
            routeStmt.setString(3, routeEnd);
            routeStmt.setInt(4, driverId);
            routeStmt.setInt(5, carId);
            routeStmt.executeUpdate();
            routeStmt.close();
            conn.close();


            response.sendRedirect("driver.jsp");
        }
		catch (ClassNotFoundException | SQLException e) {
        	response.setContentType("text/html");
            response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
        }
	}

}
