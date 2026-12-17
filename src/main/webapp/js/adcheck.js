document.getElementById('adminLoginLink').addEventListener('click', function(event) {
    event.preventDefault(); // Prevent the default link behavior
  
    Swal.fire({
        title: 'Admin Login',
        text: "Are you sure you want to proceed to the Admin Login?",
        icon: 'warning',
        showCancelButton: true,
        confirmButtonColor: '#3085d6',
        cancelButtonColor: '#d33',
        confirmButtonText: 'Yes, proceed'
    }).then((result) => {
        if (result.isConfirmed) {
            window.location.href = 'adminLogin.html'; // Redirect to the admin login page
        }
    });
  });