

// icon
const routes = ["Route1", "Route2", "Route3", "Route4", "Route5", "Route6", "Route7", "Route8"];
const students = ["St1", "St2", "St3", "St4", "St5", "St6", "St7", "St8", "St9", "St10", "St11", "St12", "St13", "St14", "St15", "St16", "ST17"];

// Set counts in the icon boxes
document.getElementById('routeCountbox').value = routes.length;
document.getElementById('busCountbox').value = 4;
document.getElementById('studentCountbox').value = 170;

// Data for bus routes
const busRoutes = [
    { route_no: 'Route 1', route_address: 'Myeik Taung-Sitt Win-Toe Chat', type_of_car: 'Toyota Townace', capacity_seat: '20', available_seat: 'full', fee: 60000 },
    { route_no: 'Route 2', route_address: 'Kan Khung-Bayrr Ngar Hsuu-Kan Phyar', type_of_car: 'Mazda Banog', capacity_seat: '20', available_seat: '5', fee: 60000 },
    { route_no: 'Route 3', route_address: 'Tep Pyin-Kaw Late-Kalwin', type_of_car: 'Toyota Townace', capacity_seat: '20', available_seat: '5', fee: 60000 },
    { route_no: 'Route 4', route_address: 'San Chaung-Ngwe Pa Lae-Shwe Bay', type_of_car: 'Mazda Banog', capacity_seat: '20', available_seat: '8', fee: 60000 },
    { route_no: 'Route 1', route_address: 'Myeik Taung-Sitt Win-Toe Chat', type_of_car: 'Toyota Townace', capacity_seat: '20', available_seat: '10', fee: 60000 },
    { route_no: 'Route 2', route_address: 'Kan Khung-Bayrr Ngar Hsuu-Kan Phyar', type_of_car: 'Mazda Banog', capacity_seat: '20', available_seat: '7', fee: 60000 },
    { route_no: 'Route 3', route_address: 'Tep Pyin-Kaw Late-Kalwin', type_of_car: 'Mazda Banog', capacity_seat: '20', available_seat: '5', fee: 60000 },
    { route_no: 'Route 4', route_address: 'San Chaung-Ngwe Pa Lae-Shwe Bay', type_of_car: 'Toyota Townace', capacity_seat: '20', available_seat: '5', fee: 60000 }
];

// Populate the table with bus routes data
const tableBody = document.querySelector('tbody');
function populateTable(routes) {
    tableBody.innerHTML = ''; // Clear table body
    routes.forEach(route => {
        const row = document.createElement('tr');
        row.innerHTML = `
            <td>${route.route_no}</td>
            <td>${route.route_address}</td>
            <td>${route.type_of_car}</td>
            <td>${route.capacity_seat}</td>
            <td>${route.available_seat}</td>
            <td>${route.fee}</td>
        `;
        tableBody.appendChild(row);
    });
}
populateTable(busRoutes); // Initially populate the table

// Implement search functionality
const searchInput = document.getElementById('routeSearch');
searchInput.addEventListener('input', function () {
    const searchTerm = searchInput.value.toLowerCase();
    const filteredRoutes = busRoutes.filter(route =>
        route.route_no.toLowerCase().includes(searchTerm) ||
        route.route_address.toLowerCase().includes(searchTerm)
    );
    populateTable(filteredRoutes); // Repopulate the table with filtered data
});
// route table

// for footer
document.querySelectorAll('.social-icons a').forEach(icon => {
    icon.addEventListener('mouseover', () => {
        icon.style.transform = 'scale(1.2)';
    });
    
    icon.addEventListener('mouseout', () => {
        icon.style.transform = 'scale(1)';
    });
});
// for footer
