<!DOCTYPE html>
<html>
<head>
    <title>Test Apply Button</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 50px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .job-card {
            background: white;
            color: #333;
            padding: 30px;
            border-radius: 15px;
            max-width: 600px;
            margin: 20px auto;
        }
        .apply-btn {
            background: #27ae60;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            width: 100%;
            margin-top: 20px;
        }
        .apply-btn:hover {
            background: #229954;
        }
        .application-form {
            margin-top: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 2px solid #667eea;
        }
        .application-form input,
        .application-form textarea {
            width: 100%;
            padding: 12px;
            margin: 10px 0;
            border: 2px solid #ddd;
            border-radius: 8px;
            box-sizing: border-box;
        }
        .form-buttons {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }
        .submit-btn {
            flex: 1;
            background: #27ae60;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
        }
        .cancel-btn {
            flex: 1;
            background: #e74c3c;
            color: white;
            padding: 12px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1 style="text-align: center;">Test Apply Button Functionality</h1>
    
    <div class="job-card">
        <h2>Test Job - Software Engineer</h2>
        <p>This is a test to verify the apply button works correctly.</p>
        
        <button class="apply-btn" id="testApplyBtn">Click Here to Apply</button>
        
        <div class="application-form" id="testForm" style="display: none;">
            <h3>Application Form</h3>
            <form id="applicationForm">
                <input type="text" name="name" placeholder="Your Name" required>
                <input type="email" name="email" placeholder="Your Email" required>
                <textarea name="resume" rows="4" placeholder="Your Resume" required></textarea>
                <div class="form-buttons">
                    <button type="submit" class="submit-btn">Submit</button>
                    <button type="button" class="cancel-btn" id="cancelBtn">Cancel</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        console.log('JavaScript loaded!');
        
        // Get elements
        const applyBtn = document.getElementById('testApplyBtn');
        const form = document.getElementById('testForm');
        const cancelBtn = document.getElementById('cancelBtn');
        const applicationForm = document.getElementById('applicationForm');
        
        console.log('Apply button:', applyBtn);
        console.log('Form:', form);
        
        // Apply button click
        applyBtn.addEventListener('click', function() {
            console.log('Apply button clicked!');
            if (form.style.display === 'none' || form.style.display === '') {
                form.style.display = 'block';
                console.log('Form shown');
            } else {
                form.style.display = 'none';
                console.log('Form hidden');
            }
        });
        
        // Cancel button click
        cancelBtn.addEventListener('click', function() {
            console.log('Cancel clicked');
            form.style.display = 'none';
        });
        
        // Form submit
        applicationForm.addEventListener('submit', function(e) {
            e.preventDefault();
            const name = e.target.name.value;
            const email = e.target.email.value;
            alert('Application Submitted!\n\nName: ' + name + '\nEmail: ' + email);
            e.target.reset();
            form.style.display = 'none';
        });
        
        console.log('Event listeners added successfully!');
    </script>
</body>
</html>
