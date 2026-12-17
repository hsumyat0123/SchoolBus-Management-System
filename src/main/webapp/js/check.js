document.getElementById('myForm').addEventListener('submit', function(event) {
	event.preventDefault();
            const phoneInput = document.getElementById('phone').value;

            
            if (phoneInput.length != 11) {
                Swal.fire({
                    icon: 'error',
                    title: 'Oops...',
                    text: 'Phone number must be exactly 11 digits!',
                });
            }
            else{
				Swal.fire({
                    icon: 'success',
                    title: 'Success!',
                    text: 'form Successfully!',
                });
			}
        });