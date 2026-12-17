<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="db.DatabaseConnection" %>  
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1"> 
<title>Add Driver</title>
<!-- ---- css ---- -->
<link rel="stylesheet" href="css/style.css">
<link rel="shortcut icon" href="images/174237.png" type="x-icon">

<!-- SweetAlert2 CDN -->
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    
<!-- ---- icon-link ----  -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" integrity="sha512-Kc323vGBEqzTmouAECnVceyQqyqdsSiqLQISBL29aUW4U/M7pSPA/gEUZQqv1cwx4OnYxTxve5UMg5GT6L4JJg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
    <!-- =============== Navigation ================ -->
    <div class="container">
        <!-- navigation-start  -->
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

        <!-- ========================= Main ==================== -->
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
                        <h2>Driver</h2>
                        <div class="search-container">
                			<input type="text" id="search-input" placeholder="Search by any field..." onkeyup="searchTable()">
                			<span class="search-icon">&#128269;</span>
            			</div>
                        <button id="addDriverBtn" class="btn">Add Driver<span><i class="fa-solid fa-plus"></i></span></button>
                        
                    </div>
                    <!-- add-driver  -->

                    <div id="driverModal" class="modal">

                        <!-- Modal content -->
                        <div class="modal-content">
                            <span class="close">&times;</span>
                            <h3>Register New Driver</h3>
                            <form action="driverDataServlet" method="post" id="myForm" name="myForm">
                                <div class="form-group">
                                    <label for="name">Driver Name:</label>
                                    <input type="text" id="driverName" name="driverName" pattern="[A-Z] ([A-Z][a-z]+ )*[A-Z][a-z]+" title="Please enter your name and don't fill number." required>
                                </div>
                                <div class="form-group">
                                    <label for="name">Driver Licence:</label>
                                    <input type="text" id="driverLicence" name="driverLicence" pattern="[A-Z]/\d{5}/\d{2}" title="Please enter a valid driver's license (e.g., D/00000/17)" required>
                                </div>
                                <div class="form-group">
                                    <label for="licenseNumber">Car licence:</label>
                                    <input type="text" id=""carLicence"" name="carLicence"  pattern="\d[A-Z]-\d{4}" title="Please enter a license number in the formate: 33W-6654" required>
                                </div>
                                <div class="form-group">
                                    <label for="carType">Car Type:</label>
                                    <select id="carType" name="carType" required>
                                        <option value="">Select Vehicle Type</option>
                                        <option value="Hijet">Hijet</option>
                                        <option value="Town Ace">Town Ace</option>
                                    </select>
                                </div>
                                <div class="form-group">
                                    <label for="route">Route:</label>
                                    <select id="route" name="route" required>
                                        <option value="">Select Route</option>
                                        <option value="Route1">Route 1</option>
                                        <option value="Route2">Route 2</option>
                                        <option value="Route3">Route 3</option>
                                        <option value="Route4">Route 4</option>
                                    </select>
                                </div>
                                <div class="form-group">
									<label for="rstart">Route Start:</label>
									<input type="text" id="rstart" name="rstart" required>
								</div>
								<div class="form-group">
									<label for="rend">Route End:</label>
									<input type="text" id="rend" name="rend" required>
								</div>
                                <div class="form-group">
                                    <label for="phone">Phone Number:</label>
                                    <input type="text" id="phone" name="phone" pattern="^\d{6,11}$" title="Phone number must be at least 6 and at most 11" required>
                                </div>
                                <div class="form-group">
                                    <label for="address">Address:</label>
                                    <textarea id="address" name="address" required></textarea>
                                </div>
                                <div class="form-group">
                                    <button type="submit">Register</button>
                                </div>
                            </form>
                        </div>
            
                    </div>

                    <table>
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>License Number</th>
                                <th>Vehicle Type</th>
                                <th>Route</th>
                                <th>Phone Number</th>
                                <th>Address</th>
                                <th colspan="2">Actions</th>
                            </tr>
                        </thead>

                        <tbody>                  
<% 
try { 
			Class.forName("com.mysql.cj.jdbc.Driver");

        	Connection conn = DatabaseConnection.getConnection();

        	String sql = "SELECT driver.dr_id,driver.dr_name, driver.dr_licence, car.car_type,route.ro_id, route.ro_number,route.ro_start, route.ro_end,driver.dr_phone, driver.dr_address " +
                    "FROM driver  "
        			+
                    "JOIN car  ON driver.car_id = car.car_id " +
                    "LEFT JOIN route  ON driver.dr_id = route.dr_id AND car.car_id = route.car_id";

        	PreparedStatement stmt = conn.prepareStatement(sql);

        	ResultSet rs = stmt.executeQuery();

			while (rs.next()) {
				int id = rs.getInt("dr_id");
				int ro = rs.getInt("ro_id");
                String name = rs.getString("dr_name");
                String licenceNo = rs.getString("dr_licence");
                String carType = rs.getString("car_type");
                String route = rs.getString("ro_number");
                String phone = rs.getString("dr_phone");
                String address = rs.getString("dr_address");
                String start = rs.getString("ro_start");
                String end = rs.getString("ro_end");
        %>
        <tr>
            <td><%= name %></td>
            <td><%= licenceNo %></td>
            <td><%= carType %></td>
            <td><%= route %></td>
            <td><%= phone %></td>
            <td><%= address %></td>
            <td>
    	<input type="hidden" name="driverId" value="<%= id %>">
		<button type="button" class="edit" id="editDriverBtn" onclick="openEditModal('<%= id %>', '<%= name %>', '<%= licenceNo %>', '<%= route %>', '<%= start %>', '<%= end %>')">
    	<i class="fa-solid fa-pen-to-square"></i>Edit
		</button>
<div id="editDriver" class="modal">
    <div class="modal-content">
        <span class="close" onclick="closeEditModal()">&times;</span>
        <h3>Edit Driver</h3>
        <form id="editForm" action="updateDriverServlet" method="post">
            <input type="hidden" id="editDriverId" value="<%=id %>" name="driverId">
            <div class="form-group">
                <label for="driverName">Driver Name:</label>
                <input type="text" id="editDriverName" name="driverName" required>
            </div>
            <div class="form-group">
                <label for="licenceNumber">Car Licence:</label>
                <input type="text" id="editLicenceNumber" name="licenceNumber" required>
            </div>
            <div class="form-group">
                <label for="route">Route:</label>
                <select id="editRoute" name="route" required>
                    <option value="Route1">Route 1</option>
                    <option value="Route2">Route 2</option>
                    <option value="Route3">Route 3</option>
                    <option value="Route4">Route 4</option>
                </select>
            </div>
            <div class="form-group">
                <label for="rstart">Route Start:</label>
                <input type="text" id="editStart" name="rstart" required>
            </div>
            <div class="form-group">
                <label for="rend">Route End:</label>
                <input type="text" id="editEnd" name="rend" required>
            </div>
            <div class="form-group">
                <button type="submit">Update</button>
            </div>
        </form>
    </div>
</div>
			</td>
            <td>
            	<form action="deleteDriverServlet" method="post">
            		<input type="hidden" name="driverId" value="<%= id%>">
            		<button type="submit" class="delete" id="deleteDriverBtn"><i class="fa-solid fa-trash"></i>Delete</button>
        		</form>       
            </td>
        </tr>
        <% }
			stmt.close();
			conn.close();
		}
catch (ClassNotFoundException | SQLException e) {
	response.setContentType("text/html");
    response.getWriter().println("<h3>Database error: " + e.getMessage() + "</h3>");
} %>
                        </tbody>
                    </table>
                </div>

            </div>
        </div>
    </div>


<!-- ---- js ----  -->
	<script>
	function openEditModal(id, name, licenceNo, route, start, end) {
	    document.getElementById('editDriverId').value = id;
	    document.getElementById('editDriverName').value = name;
	    document.getElementById('editLicenceNumber').value = licenceNo;
	    document.getElementById('editRoute').value = route;
	    document.getElementById('editStart').value = start;
	    document.getElementById('editEnd').value = end;
	    
	    document.getElementById('editDriver').style.display = 'block';
	}

	function closeEditModal() {
	    document.getElementById('editDriver').style.display = 'none';
	}
	</script>
    <script src="js/admin.js"></script>
    <script src="js/driver.js"></script>
    <script src="js/search.js"></script>
    <!-- ----icon-link---- -->
    <script type="module" src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.esm.js"></script>
    <script nomodule src="https://unpkg.com/ionicons@5.5.2/dist/ionicons/ionicons.js"></script>      
</body>
</html>