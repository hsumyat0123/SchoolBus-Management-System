<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>
<%@ page import="java.math.BigDecimal" %>

<%@ page import="javax.servlet.http.HttpSession" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Admin | Dashboard</title>
    <!-- ---- css ---- -->
    <link rel="stylesheet" href="css/style.css">
    <link rel="shortcut icon" href="images/174237.png" type="x-icon">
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
    
        <div class="cardBox">
            <div class="card">
                <div>
                    <div class="numbers">
<% 
int student = 0;
try {
			Class.forName("com.mysql.cj.jdbc.Driver");

        	Connection conn = DatabaseConnection.getConnection();

        	String sql = "select * from student";

        	Statement stmt = conn.createStatement();

        	ResultSet rs = stmt.executeQuery(sql);
        	
        	
        	while(rs.next()){
        	student++;
        	}
        	stmt.close();
        	conn.close();
}
catch(ClassNotFoundException e){
	e.printStackTrace();
}
catch(SQLException e){
	e.printStackTrace();
}
%>
                        Student<br><%= student %>
                    </div>
                    <div class="cardName"><a href="studentDetail.jsp">Students</a></div>
                </div>

                <div class="iconBx">
                    <ion-icon name="people-outline"></ion-icon>
                </div>
            </div>

            <div class="card">
                <div>
                    <div class="numbers">                  
<% 
int driver = 0;
try {
			Class.forName("com.mysql.cj.jdbc.Driver");

        	Connection conn = DatabaseConnection.getConnection();

        	String sql = "select * from driver";

        	Statement stmt = conn.createStatement();

        	ResultSet rs = stmt.executeQuery(sql);
        	
        	
        	while(rs.next()){
        	driver++;
        	}
        	stmt.close();
        	conn.close();
}
catch(ClassNotFoundException e){
	e.printStackTrace();
}
catch(SQLException e){
	e.printStackTrace();
}
%>
                    Driver<br> <%= driver %>
                    </div>
                    <div class="cardName"><a href="driver.jsp">Driver</a></div>
                </div>

                <div class="iconBx">
                    <ion-icon name="person-outline"></ion-icon>
                </div>
            </div>
            <div class="card">
                <div>
                    <div class="numbers">
<% 
int route = 0;
try {
			Class.forName("com.mysql.cj.jdbc.Driver");

        	Connection conn = DatabaseConnection.getConnection();

        	String sql = "select * from route";

        	Statement stmt = conn.createStatement();

        	ResultSet rs = stmt.executeQuery(sql);
        	
        	
        	while(rs.next()){
        	route++;
        	}
        	stmt.close();
        	conn.close();
}
catch(ClassNotFoundException e){
	e.printStackTrace();
}
catch(SQLException e){
	e.printStackTrace();
}
%>
                    Route<br> <%= route %>
                    </div>
                    <div class="cardName"><a href="adroute.jsp">Route</a></div>
                </div>

                <div class="iconBx">
                    <ion-icon name="location-outline"></ion-icon>
                </div>
            </div>
            <div class="card">
                <div>
                    <div class="numbers">
                    <% 
BigDecimal total = BigDecimal.ZERO;
try {
			Class.forName("com.mysql.cj.jdbc.Driver");

        	Connection conn = DatabaseConnection.getConnection();

        	String sql = "select sum(pay_amount) as total from payment";

        	Statement stmt = conn.createStatement();

        	ResultSet rs = stmt.executeQuery(sql);
        	
        	
        	if (rs.next()) {
                total = rs.getBigDecimal("total");
                if (total == null) {
                    total = BigDecimal.ZERO;
                }
                else{
                	total = total.setScale(0, BigDecimal.ROUND_DOWN);
                }
            }
        	stmt.close();
        	conn.close();
}
catch(ClassNotFoundException e){
	e.printStackTrace();
}
catch(SQLException e){
	e.printStackTrace();
}
%>Payment <br> <%= total %></div>
                    <div class="cardName"><a href="adpayment.jsp">Payment</a></div>
                </div>

                <div class="iconBx">
                    <ion-icon name="wallet-outline"></ion-icon>
                </div>
            </div>
        </div> 
        
    </div>       
    
    <!-- ---- js ----  -->
    <script src="js/admin.js"></script>
    <!-- ----icon-link---- -->
    <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>
</body>
</html>