package coder3;

import db.DatabaseConnection;

import java.io.IOException;
import java.math.BigDecimal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.*;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Servlet implementation class paymentServlet
 */
@WebServlet("/paymentServlet")
public class paymentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public paymentServlet() {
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
		
		String name = request.getParameter("stuname");
		String route = request.getParameter("route");
		String payT = request.getParameter("payType");
		String amount = request.getParameter("fee");
		LocalDateTime now = LocalDateTime.now();
		DateTimeFormatter dateFormat = DateTimeFormatter.ofPattern("yyyy-MM-dd HH:mm:ss");
		String date = now.format(dateFormat);
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con = DatabaseConnection.getConnection();
			String sql = "SELECT s_id FROM student WHERE s_name = ?";
		    PreparedStatement pstmt = con.prepareStatement(sql);
		    pstmt.setString(1, name);
		    ResultSet rs = pstmt.executeQuery();
		    int s_id = 0;
		    if (rs.next()) {
		        s_id = rs.getInt("s_id");
		    }

		    sql = "SELECT ro_id FROM route WHERE ro_number = ?";
		    pstmt = con.prepareStatement(sql);
		    pstmt.setString(1, route);
		    rs = pstmt.executeQuery();
		    int ro_id = 0;
		    if (rs.next()) {
		        ro_id = rs.getInt("ro_id");
		    }

		    sql = "INSERT INTO payment (pay_date, pay_amount, pay_type, s_id) VALUES (?, ?, ?, ?)";
		    pstmt = con.prepareStatement(sql);
		    pstmt.setString(1 , date);
		    pstmt.setBigDecimal(2, new BigDecimal(amount));
		    pstmt.setString(3, payT);
		    pstmt.setInt(4, s_id);

		    int rowsAffected = pstmt.executeUpdate();
		    if (rowsAffected > 0) {
		        response.sendRedirect("payment.html");
		    }
		    con.close();
		}
		catch(ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
	}

}
