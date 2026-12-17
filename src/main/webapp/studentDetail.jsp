<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Student Detail</title>
<!-- ---- css ---- -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="shortcut icon" href="images/174237.png" type="x-icon">
    
<!-- --- icon-link ---- -->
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
                            <span class="title">Dashboard</span>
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
            		<h2>Student List</h2>
            		<div class="search-container">
                		<input type="text" id="search-input" placeholder="Search by any field..." onkeyup="searchTable()">
                		<span class="search-icon">&#128269;</span>
            		</div>
            	</div>
            
                <table>
                    <thead>
                        <tr>
                        	<th>No</th>
                            <th>Name</th>
                            <th>Roll No</th>
                            <th>Year</th>
                            <th>Gender</th>
                            <th>Route</th>
                            <th>Phone Number</th>
                            <th>Address</th>
                            <th colspan="2">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
<%@ page import="java.sql.*" %>                    
<% 
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DatabaseConnection.getConnection();

    String sql = "select s.s_id,s.s_name, s.s_rollno, s.year, s.gender, s.phone, s.address, r.ro_number "
    +"from student s join route r on s.ro_id = r.ro_id";
    	    


    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery(sql);
	int no =0;
    while (rs.next()) {
    	no =no+1;
        int id = rs.getInt("s_id");
        String name = rs.getString("s_name");
        String rollno = rs.getString("s_rollno");
        String year = rs.getString("year");
        String gender = rs.getString("gender");
        String route= rs.getString("ro_number");
        String phone = rs.getString("phone");
        String address = rs.getString("address");
%>
        <tr>
        	<td><%=no %></td>
            <td><%= name %></td>
            <td><%= rollno %></td>
            <td><%= year %></td>
            <td><%= gender %></td>
            <td><%= route %>
            <td><%= phone %></td>
            <td><%= address %></td>
            <td>
                <form action="deleteDriverServlet" method="post">
                    <input type="hidden" name="studentId" value="<%= id %>">
                    <button type="submit" class="delete" onclick="return confirm('Are you sure you want to delete this student?');"><i class="fa-solid fa-trash"></i>Delete</button>
                </form>       
            </td>
        </tr>
<%
    } 
    stmt.close(); 
    conn.close(); 
} catch (ClassNotFoundException | SQLException e) {
	response.setContentType("text/html");
    response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
}
%>

                    </tbody>
                </table>
            </div>
        </div>
</div>
        <!-- ---- js ----  -->
    <script src="js/admin.js"></script>
    <script src="js/search.js"></script>
    <script src="js/top_up.js"></script>
    <!-- ----icon-link---- -->
    <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>
</body>
</html>