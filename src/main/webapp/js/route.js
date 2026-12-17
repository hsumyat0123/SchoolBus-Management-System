// route tabl

const busRoutes = [
    { route_no:'Route1', route_address: 'Myeik Taung-Sitt Win-Toe Chat', type_of_car: 'Toyota Townace',capacity_seat:'20',available_seat:'5', fee: 60000 },
    { route_no:'Route2', route_address: 'Kan Khung-Bayrr Ngar Hsuu-Kan Phyar', type_of_car: 'Toyota Townace',capacity_seat:'20',available_seat:'5', fee: 60000 },
    { route_no:'Route3', route_address: 'Tep Pyin-Kaw Late-Kalwin', type_of_car: 'Mazda Bongo',capacity_seat:'20',available_seat:'5', fee: 60000 },
    { route_no:'Route4', route_address: 'San Chaung-Ngwe Pa Lae-Shwe Bay', type_of_car: 'Mazda Bongo',capacity_seat:'20',available_seat:'5', fee: 50000 }
   
];

// Populate the table with bus routes data
const tableBody = document.querySelector('.route-table__body tbody');
busRoutes.forEach(route => {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${route.route_no}</td>
        <td>${route. route_address}</td>
        <td>${route.type_of_car}</td>
        <td>${route.capacity_seat}</td>
        <td>${route.available_seat}</td>
        <td>${route.fee}</td>
    `;
    tableBody.appendChild(row);
});
const searchInput = document.querySelector('.input-group input');
searchInput.addEventListener('input', function() {
    const searchValue = this.value.toLowerCase();
    const tableRows = document.querySelectorAll('tbody tr'); // Updated to re-select rows after they are added
    tableRows.forEach(row => {
        const text = row.textContent.toLowerCase();
        row.style.display = text.includes(searchValue) ? '' : 'none';
    });
});
// route table


// driver table
const drivers = [
    { name:'U Myo Zin Aung',route_no:'Route1', route_address: 'Myeik Taung-Sitt Win-Toe Chat', type_of_car: 'Toyota Townace',driverlicense:'E/000 20/21',phone_no:'09404578419'},
    { name:'U Yu Kyaing',route_no:'Route2', route_address: 'Kan Khung-Bayrr Ngar Hsuu-Kan Phyar', type_of_car: 'Toyota Townace',driverlicense:'D/000 10/09',phone_no:'09666618507'},
    { name:'U Thet Naing',route_no:'Route3', route_address: 'Tep Pyin-Kaw Late-Kalwin', type_of_car: 'Mazda Bongo',driverlicense:'B/00138/15',phone_no:'09422227289'},
    { name:'U Chan Myae Naing',route_no:'Route4', route_address: 'San Chaung-Ngwe Pa Lae-Shwe Bay', type_of_car: 'Mazda Bongo',driverlicense:'B/000 05/11',phone_no:'09422197730'}

];

const dr_tableBody = document.querySelector('.dr-table__body tbody');
drivers.forEach(driver => {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${driver.name}</td>
        <td>${driver. route_no}</td>
        <td>${driver.route_address}</td>
        <td>${driver.type_of_car}</td>
        <td>${driver.driverlicense}</td>
        <td>${driver.phone_no}</td>
    `;
    dr_tableBody.appendChild(row);
});


// student table
/*const students = [
    { no:'1',name:'Nyein Nyei ',route_no:'Route 1',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'2',name:'Thu',route_no:'Route 1',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'3',name:'Thin',route_no:'Route 1',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'4',name:'Hsu',route_no:'Route 1',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'5',name:'Pann',route_no:'Route 2',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'6',name:'Nyein',route_no:'Route 2',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'7',name:'Thu',route_no:'Route 4',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'8',name:'Thin',route_no:'Route 3',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'9',name:'Hsu',route_no:'Route 1',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'10',name:'Pann',route_no:'Route 3',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'11',name:'Nyein',route_no:'Route 1',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'12',name:'Thu',route_no:'Route 4',year:'Third Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'13',name:'Thin',route_no:'Route 4',year:'Third Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'14',name:'Hsu',route_no:'Route 2',year:'Third Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'15',name:'Pann',route_no:'Route 1',year:'Third Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'16',name:'Nyein',route_no:'Route 4',year:'Third Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'17',name:'Thu',route_no:'Route 2',year:'Fourth Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'18',name:'Thin',route_no:'Route 1',year:'Fourth Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'19',name:'Hsu',route_no:'Route 4',year:'Fourth Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'20',name:'Pann',route_no:'Route 1',year:'Fourth Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'21',name:'Nyein',route_no:'Route 2',year:'Fourth Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'22',name:'Thu',route_no:'Route 1',year:'Second Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'23',name:'Thin',route_no:'Route 3',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'24',name:'Hsu',route_no:'Route 1',year:'Second  Year',address: 'Sitt Win', phone_no:'09112233442' },
    { no:'25',name:'Pann',route_no:'Route 2',year:'First Year',address: 'Sitt Win', phone_no:'09112233442' }
    
];

const stu_tableBody = document.querySelector('.student-table__body tbody');
students.forEach(student => {
    const row = document.createElement('tr');
    row.innerHTML = `
        <td>${student.no}</td>
        <td>${student. name}</td>
        <td>${student.route_no}</td>
        <td>${student.year}</td>
        <td>${student.address}</td>
        <td>${student.phone_no}</td>
    `;
    stu_tableBody.appendChild(row);
});*/

// student table






