document.addEventListener('DOMContentLoaded', function () {
  const cashOption = document.getElementById('cash');
  const onlineOption = document.getElementById('online');
  const cashOptionsDiv = document.getElementById('cashOptions');
  const onlineOptionsDiv = document.getElementById('onlineOptions');
  const cashOkButton = document.getElementById('cashOkButton');
  const onlineOkButton = document.getElementById('onlineOkButton');

  cashOptionsDiv.style.display = 'none';
  onlineOptionsDiv.style.display = 'none';

  cashOption.addEventListener('change', function () {
      if (cashOption.checked) {
          cashOptionsDiv.style.display = 'block';
          onlineOptionsDiv.style.display = 'none';
      }
  });

  onlineOption.addEventListener('change', function () {
      if (onlineOption.checked) {
          cashOptionsDiv.style.display = 'none';
          onlineOptionsDiv.style.display = 'block';
      }
  });

  cashOkButton.addEventListener('click', function () {
    Swal.fire({
        icon: 'success',
        title: 'Cash Payment Selected',
        text: 'Please call us to complete the payment.',
        timer: 5000, // Display for 5 seconds
        timerProgressBar: true,
        didClose: () => {
            document.getElementById('paymentForm').submit();
        }
    });
});

onlineOkButton.addEventListener('click', function () {
    Swal.fire({
        icon: 'success',
        title: 'Online Payment Selected',
        text: 'Your payment is being processed.',
        timer: 8000,
        timerProgressBar: true,
        didClose: () => {
            document.getElementById('paymentForm').submit();
        }
    });
});

});
