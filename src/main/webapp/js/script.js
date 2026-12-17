
// ==== adminDashboard hover ==== 
let list = document.querySelectorAll(".navigation li");

function activeLink() {
  list.forEach((item) => {
    item.classList.remove("hovered");
  });
  this.classList.add("hovered");
}

list.forEach((item) => item.addEventListener("mouseover", activeLink));

let toggle = document.querySelector(".toggle");
let navigation = document.querySelector(".navigation");
let main = document.querySelector(".main");

toggle.onclick = function () {
  navigation.classList.toggle("active");
  main.classList.toggle("active");
};



// ==== driver ===


	function openEditModal(id) {
        document.getElementById('editDriverId').value = id;
        document.getElementById('editDriver').style.display = 'block';
    }

    function closeEditModal() {
        document.getElementById('editDriver').style.display = 'none';
    }


// ==== valided ===

function validateForm() {
    const name = document.getElementById('name').value;
    const rollno = document.getElementById('rollno').value;
    const phone = document.getElementById('phone').value;

    const namePattern = /^([A-Za-z]{2,10}\s?){1,3}[A-Za-z]{2,10}$/;
    if (!namePattern.test(name)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Name',
            text: 'Name must at least 2 letter and one space.',
        });
        return false;
    }

    const rollnoPattern = /^KPTMYK-\d{6}$/;
    if (!rollnoPattern.test(rollno)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Roll Number',
            text: 'Roll number must start with "KPTMYK-" and only 6 digits',
        });
        return false;
    }

    const phonePattern = /^\d{6,11}$/;
    if (!phonePattern.test(phone)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Phone Number',
            text: 'Phone number must be at most 11',
        });
        return false;
    }
    /*setTimeout(() => {
        Swal.fire({
            icon: 'success',
            title: 'Registeration Success!',
            text: 'All fields are correctly!',
        });
    }, 500);
    return false;*/
    return true;
}

function validateDriverForm() {
    const driverName = document.getElementById('driverName').value;
    const licenceNumber = document.getElementById('licenceNumber').value;
    const start = document.getElementById('start').value;
    const stop = document.getElementById('stop').value;
    const phone = document.getElementById('phone').value;

    const namePattern = /^([A-Za-z]{2,10}\s?){1,3}[A-Za-z]{2,10}$/;
    if (!namePattern.test(driverName)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Driver Name',
            text: 'Driver name must be between 2 and 10 characters per word and can include spaces.',
        });
        return false;
    }

    const licencePattern = /^\d{2}[A-Za-z]\d{4}$/;
    if (!licencePattern.test(licenceNumber)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid License Number',
            text: 'License number must start with 2 digits, 1 letter and 4digits',
        });
        return false;
    }

    if (!start || !stop) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Route Details',
            text: 'Start and Stop fields cannot be empty.',
        });
        return false;
    }

    // Phone Number Validation (6 to 11 digits)
    const phonePattern = /^\d{6,11}$/;
    if (!phonePattern.test(phone)) {
        Swal.fire({
            icon: 'error',
            title: 'Invalid Phone Number',
            text: 'Phone number must be between 6 and 11 digits.',
        });
        return false;
    }

    return true;
}

