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
 * Servlet implementation class updateDriverServlet
 */
@WebServlet("/updateDriverServlet")
public class updateDriverServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public updateDriverServlet() {
        super();
    }

    /**
     * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String driverId = request.getParameter("driverId");
        String driverName = request.getParameter("driverName");
        String licenceNumber = request.getParameter("licenceNumber");
        String route = request.getParameter("route");
        String start = request.getParameter("rstart");
        String end = request.getParameter("rend");

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DatabaseConnection.getConnection();

            String updateDriverSQL = "update driver set dr_name = ?, dr_licence = ? where dr_id = ?";
            PreparedStatement pstmt = con.prepareStatement(updateDriverSQL);
            pstmt.setString(1, driverName);
            pstmt.setString(2, licenceNumber);
            pstmt.setString(3, driverId);
            pstmt.executeUpdate();

            String updateRouteSql = "update route set ro_number=? ,ro_start = ?, ro_end = ? where dr_id = ?";
            pstmt = con.prepareStatement(updateRouteSql);
            pstmt.setString(1, route);
            pstmt.setString(2, start);
            pstmt.setString(3, end); 
            pstmt.setString(4, driverId);
            int row = pstmt.executeUpdate();
            
            if(row > 0) {
            response.sendRedirect("driver.jsp");
            }
            pstmt.close();
            con.close();
        } catch (ClassNotFoundException | SQLException e) {
            response.setContentType("text/html");
            response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
        }
    }

}
