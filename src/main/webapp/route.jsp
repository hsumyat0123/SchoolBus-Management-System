<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Route</title>

    <link rel="stylesheet" href="css/route.css">
    <script src="https://unpkg.com/boxicons@2.1.4/dist/boxicons.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <link rel="shortcut icon" href="images/174237.png" type="x-icon">
    <link href='https://unpkg.com/boxicons@2.1.1/css/boxicons.min.css' rel='stylesheet'>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>

    <header>
        <h2 class="logo"><span>Smart</span>School Transporation<i class="fa-solid fa-bus"></i></i></h2>
             <div class="nav-bar">
                 <ul class="nav-link" > 
                     <li><a href="index.html">Home</a></li>
                     <li><a href="about-us.html">About us</a></li>
                     <li><a href="route.html">Route</a></li>
                     <li><a href="payment.html">Payment</a></li>
                     <li><a href="contact-us.html">Contact us</a></li>
                     <li><a href="adminLogin.html" id="adminLoginLink">Login</a></li>
                 </ul>
         </div>
     </header>

    <div class="container">
        <h2>Route</h2>
        <section class="services">
            <div class="card">
                <div class="content" id="route" onclick="route()">
                    <div class="icon"><ion-icon name="trail-sign"></ion-icon></div>
                    <div class="title">Routes</div>
                    
                </div>
            </div>
            <div class="card" id="driver" onclick=" driver()">
                <div class="content">
                    <div class="icon"><ion-icon name="bus"></ion-icon></div>
                    <div class="title">Drivers</div>
                    
                </div>
            </div>
            <div class="card" id="student" onclick="student()">
                <div class="content">
                    <div class="icon"><ion-icon name="school"></ion-icon></div>
                    <div class="title">Students</div>
                </div>
            </div>
        </section>
    </div>



    <!-- route table -->
   
<div class="route table">
    <main class="routetable" id="route_table">
        <section class="table__header">
            <h1>Route Information</h1>
            <div class="input-group">
                <input type="search" placeholder="Search the route...">
                <ion-icon name="search"></ion-icon>
            </div>
        </section>
        <section class="route-table__body">
            <table>
                <thead>
                    <tr>
                        <th>Route-No</th>
                        <th>Route-Address</th>
                        <th>Type of Car</th>
                        <th>Capacity Seats</th>
                        <th>Available Seats</th>
                        <th>Fee</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Rows will be inserted here by JavaScript -->
                </tbody>
            </table>
        </section>
    </main>
</div>
    <!-- route table -->

<!-- driver table -->
<div class="driver table">
    <main class="dr_table" id="driver_table">
        <section class="table__header">
            <h1>Driver Information</h1>
        </section>
        <section class="dr-table__body">
            <table>
                <thead>
                    <tr>
                        <th>Name</th>
                        <th>Route_No</th>
                        <th>Route_Address</th>
                        <th>Type of Car</th>
                        <th>Driver License</th>
                        <th>Phone_No</th>
                      
                    </tr>
                </thead>
                <tbody>
                    <!-- Rows will be inserted here by JavaScript -->
                </tbody>
            </table>
        </section>
    </main>
</div>
<!-- driver table -->

    <!-- student table -->
<div class="student table">
    <main class="stu_table" id="student_table">
        <section class="table__header">
            <h1>Student Information</h1>
        </section>
        <section class="student-table__body">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Name</th>
                        <th>Route-No</th>
                        <th>Year</th>
                        <th>Address</th>
                        <th>Phone_No</th>
                    </tr>
                </thead>
                <tbody>
                    <% 
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection conn = DatabaseConnection.getConnection();

    String sql = "select s.s_id,s.s_name,  s.year,  s.phone, s.address, r.ro_number "
    +"from student s join route r on s.ro_id = r.ro_id";
    	    


    Statement stmt = conn.createStatement();
    ResultSet rs = stmt.executeQuery(sql);
	int no =0;
    while (rs.next()) {
    	no =no+1;
        int id = rs.getInt("s_id");
        String name = rs.getString("s_name");
        String year = rs.getString("year");
        String route= rs.getString("ro_number");
        String phone = rs.getString("phone");
        String address = rs.getString("address");
%>
        <tr>
        	<td><%=no %></td>
            <td><%= name %></td>
            <td><%= route %></td>
            <td><%= year %>
            <td><%= address %></td>
            <td><%= phone %></td>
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
        </section>
    </main>
</div>
      <!-- student table -->
      
         <!-- for footer -->
      <section class="footer">
        <footer>
           <div class="footer-container">
               <div class="footer-column">
                   <img src="images/174237.png" alt="Your Logo" class="logo">
                   <p>Join our vibrant online community and stay connected with the latest updates, news, and insights from Group-I. Follow us on</p>
                   <div class="social-icons">
                       <a href="#"><i class="fab fa-facebook-f"></i></a>
                       <a href="#"><i class="fab fa-twitter"></i></a>
                     
                       <a href="#"><i class="fab fa-instagram"></i></a>
                   </div>
               </div>
               <div class="footer-column">
                   <h3>Quick Links</h3>
                   <ul>
                    <li><a href="index.html">Home</a></li>
                    <li><a href="about-us.html">About us</a></li>
                    <li><a href="route.html">Route</a></li>
                    <li><a href="contact-us.html">Contact us</a></li>
                    <li><a href="payment.html">Payment</a></li>
                   </ul>
               </div>
               
           </div>
           <div class="footer-bottom">
               <p>&copy;2024 School Bus System by Group-I. All rights reserved</p>
           </div>
       </footer>
       </section>
       <!-- for footer -->

       <script src="js/adcheck.js"></script>
<script src="js/route.js"></script>
<script type="module" src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.esm.js"></script>
<script nomodule src="https://unpkg.com/ionicons@7.1.0/dist/ionicons/ionicons.js"></script>

</body>
</html>