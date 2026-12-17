<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %> 
<%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin | Route</title>
    <!-- ---- css ---- -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="shortcut icon" href="images/174237.png" type="x-icon">

    <!-- ---- icon-link ----  -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
<!-- navigation-start  -->
        <div class="container">
            <div class="navigation">
                <ul>
                    <li>
                        <a href="#">
                            <span class="icon">
                            <img src="images/user.png" width="30px" height="30px">
                            </span>
                            <% HttpSession s = request.getSession(); 
                             String admin =(String) s.getAttribute("adminName");
                            %>
                            <span class="title">Welcome <%=admin %></span>
                        </a>
                    </li>
                    <li>
                        <a href="adminDashboard.jsp">
                            <span class="icon"><ion-icon name="laptop-outline"></ion-icon></span>
                            <span class="title">DashBoard</span>
                        </a>
                    </li>
                    <li>
                        <a href="studentDetail.jsp">
                            <span class="icon"><ion-icon name="people-outline"></ion-icon></span>
                            <span class="title">Student Details</span>
                        </a>
                    </li>
                    <li>
                        <a href="driver.jsp">
                            <span class="icon"><ion-icon name="person-outline"></ion-icon></span>
                            <span class="title">Add Drivers</span>
                        </a>
                    </li>
                    <li>
                        <a href="adroute.jsp">
                            <span class="icon"><ion-icon name="location-outline"></ion-icon></span>
                            <span class="title">Route Details</span>
                        </a>
                    </li>
                    <li>
                        <a href="adpayment.jsp">
                            <span class="icon"><ion-icon name="wallet-outline"></ion-icon></span>
                            <span class="title">Payment</span>
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    <!-- navigation-end  -->
    <div class="main">
        <div class="topbar">
            <div class="toggle">
                <ion-icon name="menu-outline"></ion-icon>
            </div>

            <div class="user">
                <a href="adminLogin.html"><ion-icon name="log-out-outline"></ion-icon></a>
            </div>
        </div>    
        <div class="details">
            <div class="table-list">
                <div class="cardHeader">
            		<h2>Route List</h2>
            		<div class="search-container">
                		<input type="text" id="search-input" placeholder="Search by any field..." onkeyup="searchTable()">
                		<span class="search-icon">&#128269;</span>
            		</div>
            	</div>
                <table>
                    <thead>
                        <tr>
                        	<th>No</th>
                        	<th>Student</th>
                        	<th>Driver</th>
                            <th>Route</th>
                            <th>Route Start</th>
                            <th>Route End</th>
                        </tr>
                    </thead>

                    <tbody>
<%
try{
	Class.forName("com.mysql.cj.jdbc.Driver");
	Connection con = DatabaseConnection.getConnection();
	String sql = "SELECT  s.s_name, d.dr_name, r.ro_number, r.ro_start , r.ro_end "+
			"FROM student s JOIN route r ON s.ro_id = r.ro_id JOIN driver d ON r.dr_id = d.dr_id";
	PreparedStatement stmt = con.prepareStatement(sql);

	ResultSet rs = stmt.executeQuery();
	int no = 0;
	while(rs.next()){
		no= no+1;
		String stuName = rs.getString("s_name");
		String drName = rs.getString("dr_name");
		String route = rs.getString("ro_number");
		String start = rs.getString("ro_start");
		String end = rs.getString("ro_end");
%>
<tr>
<td><%=no %>
<td><%=stuName %></td>
<td><%=drName %></td>
<td><%=route %></td>
<td><%=start %></td>
<td><%=end %></td>
</tr>
<%
	}
}catch (ClassNotFoundException | SQLException e) {
	response.setContentType("text/html");
    response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
}
%>
                    </tbody>
                </table>
    </div>    
    <!-- ---- js ----  -->
    <script src="js/driver.js"></script>
    <script src="js/admin.js"></script>
    <script src="js/search.js"></script>
    <!-- ----icon-link---- -->
    <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>
</body>
</html>