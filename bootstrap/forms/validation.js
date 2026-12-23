
const forms = document.querySelectorAll('.needs-validation');

forms.forEach(form => {

    const password = form.querySelector('#password');
    const confirmPassword = form.querySelector('#confirmPassword');

    // Password Matching
    function validatePasswords() {

        if (password && confirmPassword) {

            if (password.value !== confirmPassword.value) {

                confirmPassword.setCustomValidity('Passwords do not match.');

            } else {

                confirmPassword.setCustomValidity('');

            }

        }

    }

    // Validate when passwords change
    if (password && confirmPassword) {

        password.addEventListener('input', validatePasswords);

        confirmPassword.addEventListener('input', validatePasswords);

    }

    // Form Submission
    form.addEventListener('submit', event => {

        event.preventDefault();

        validatePasswords();

        form.classList.add('was-validated');

        if (!form.checkValidity()) {
            return;
        }

        alert('Validation successful!');

    });

});
