<%-- Database imports temporarily disabled
<%@ page import="java.sql.*, com.jobportal.util.DBConnection" %>
--%>
<!DOCTYPE html>
<html>
<head>
    <title>Browse Jobs - JobReady</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding-bottom: 50px;
        }

        /* Navbar */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 50px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
            color: #fff;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }

        .logo span {
            color: #ffd700;
        }

        .nav-menu {
            display: flex;
            gap: 30px;
            list-style: none;
        }

        .nav-menu a {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            transition: all 0.3s;
            padding: 8px 16px;
            border-radius: 8px;
        }

        .nav-menu a:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        /* Header Section */
        .header {
            text-align: center;
            padding: 60px 20px 40px;
            color: #fff;
        }

        .header h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 15px;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.3);
            animation: fadeInDown 0.8s ease-out;
        }

        .header p {
            font-size: 20px;
            opacity: 0.95;
            animation: fadeInDown 0.8s ease-out 0.2s both;
        }

        /* Search Bar */
        .search-container {
            max-width: 800px;
            margin: 30px auto;
            padding: 0 20px;
            animation: fadeInUp 0.8s ease-out 0.4s both;
        }

        .search-box {
            display: flex;
            background: #fff;
            border-radius: 50px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
        }

        .search-box input {
            flex: 1;
            padding: 18px 30px;
            border: none;
            font-size: 16px;
            font-family: 'Poppins', sans-serif;
            outline: none;
        }

        .search-box button {
            padding: 18px 40px;
            background: linear-gradient(135deg, #ffd700, #ffed4e);
            border: none;
            color: #333;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }

        .search-box button:hover {
            background: linear-gradient(135deg, #ffed4e, #ffd700);
        }

        /* Jobs Container */
        .jobs-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        /* Job Card */
        .job-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            cursor: pointer;
            animation: fadeInUp 0.6s ease-out both;
        }

        .job-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .job-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .job-header {
            display: flex;
            justify-content: space-between;
            align-items: start;
            margin-bottom: 15px;
        }

        .job-card h3 {
            font-size: 24px;
            color: #333;
            margin-bottom: 8px;
            font-weight: 700;
        }

        .company-badge {
            display: inline-block;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .job-description {
            color: #666;
            line-height: 1.6;
            margin-bottom: 15px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .job-meta {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #888;
            font-size: 14px;
        }

        .meta-item::before {
            content: '';
        }

        .meta-item.date::before {
            content: '';
        }

        /* Apply Button */
        .apply-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
        }

        .apply-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        /* Application Form */
        .application-form {
            margin-top: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 2px solid #667eea;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .application-form h4 {
            color: #667eea;
            margin-bottom: 15px;
            font-size: 18px;
        }

        .application-form input,
        .application-form textarea {
            width: 100%;
            padding: 14px;
            margin: 10px 0;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 15px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
            box-sizing: border-box;
        }

        .application-form input:focus,
        .application-form textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .application-form textarea {
            resize: vertical;
            min-height: 100px;
        }

        .submit-btn:hover {
            background: #229954 !important;
        }

        .cancel-btn:hover {
            background: #c0392b !important;
        }

        .form-actions {
            display: flex;
            gap: 10px;
            margin-top: 15px;
        }

        .submit-btn, .cancel-btn {
            flex: 1;
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 16px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
        }

        .submit-btn {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .cancel-btn {
            background: #f0f0f0;
            color: #666;
        }

        .cancel-btn:hover {
            background: #e0e0e0;
        }

        /* Back Link */
        .back-link {
            display: inline-block;
            margin: 40px auto;
            padding: 14px 40px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            backdrop-filter: blur(10px);
            border: 2px solid #fff;
            transition: all 0.3s;
            text-align: center;
        }

        .back-link:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-3px);
        }

        .back-container {
            text-align: center;
            margin-top: 50px;
        }

        /* Animations */
        @keyframes fadeInDown {
            from {
                opacity: 0;
                transform: translateY(-30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive */
        @media (max-width: 768px) {
            .navbar {
                padding: 15px 20px;
            }

            .nav-menu {
                gap: 15px;
            }

            .header h1 {
                font-size: 32px;
            }

            .jobs-container {
                grid-template-columns: 1fr;
                padding: 15px;
            }

            .search-box {
                flex-direction: column;
                border-radius: 20px;
            }

            .search-box button {
                border-radius: 0 0 20px 20px;
            }
        }
    </style>
    <script>
        function cancelApplication(cardId) {
            const card = document.getElementById('job-card-' + cardId);
            card.classList.remove('expanded');
        }
    </script>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="logo">Job<span>Ready</span></div>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Browse Jobs</a></li>
            <li><a href="addjob.jsp">Post Job</a></li>
            <li><a href="admin.jsp">Dashboard</a></li>
        </ul>
    </nav>

    <!-- Header -->
    <div class="header">
        <h1>Discover Your Next Opportunity</h1>
        <p>Explore thousands of jobs from top companies</p>
    </div>

    <!-- Search Bar -->
    <div class="search-container">
        <div class="search-box">
            <input type="text" placeholder="Search jobs by title, company, or location..." id="searchInput" onkeyup="filterJobs()">
            <button>Search</button>
        </div>
    </div>

    <!-- Jobs Container -->
    <div class="jobs-container" id="jobsContainer">
        <!-- Jobs will be loaded dynamically from the dataset -->
        <div style="text-align:center; color:#fff; padding:50px;">
            <h2>Loading jobs...</h2>
        </div>
    </div>

    <div class="back-container">
        <a href="index.jsp" class="back-link">Back to Home</a>
    </div>

    <script>
        // Job Dataset
        const jobsDataset = [
            { id: 1, title: 'Software Engineer', company: 'Tech Corp', location: 'Bangalore', description: 'Develop and maintain web applications using Java and Spring Boot. Work with a talented team on cutting-edge projects.', date: '2 days ago' },
            { id: 2, title: 'Data Analyst', company: 'Data Solutions Inc', location: 'Mumbai', description: 'Analyze business data and create insightful reports. Experience with SQL, Python, and data visualization tools required.', date: '3 days ago' },
            { id: 3, title: 'Frontend Developer', company: 'WebDev Studio', location: 'Pune', description: 'Build responsive user interfaces with React. Create beautiful, performant web applications for our clients.', date: '1 week ago' },
            { id: 4, title: 'Backend Developer', company: 'CloudTech Solutions', location: 'Hyderabad', description: 'Design and develop scalable backend systems using Node.js and microservices architecture.', date: '4 days ago' },
            { id: 5, title: 'DevOps Engineer', company: 'InfraCloud', location: 'Bangalore', description: 'Manage CI/CD pipelines, cloud infrastructure on AWS/Azure. Experience with Docker and Kubernetes required.', date: '1 day ago' },
            { id: 6, title: 'UI/UX Designer', company: 'Design Hub', location: 'Delhi', description: 'Create stunning user interfaces and experiences. Proficiency in Figma, Adobe XD required.', date: '5 days ago' },
            { id: 7, title: 'Full Stack Developer', company: 'StartupXYZ', location: 'Bangalore', description: 'Work on both frontend and backend. MERN stack experience preferred. Join our fast-growing startup!', date: '2 days ago' },
            { id: 8, title: 'Machine Learning Engineer', company: 'AI Innovations', location: 'Bangalore', description: 'Build ML models and deploy them to production. Python, TensorFlow, PyTorch experience required.', date: '1 week ago' },
            { id: 9, title: 'Product Manager', company: 'ProductCo', location: 'Mumbai', description: 'Lead product strategy and roadmap. 3+ years experience in product management required.', date: '3 days ago' },
            { id: 10, title: 'QA Engineer', company: 'TestPro Solutions', location: 'Pune', description: 'Ensure software quality through automated and manual testing. Selenium, JUnit experience preferred.', date: '6 days ago' },
            { id: 11, title: 'Mobile App Developer', company: 'AppMakers', location: 'Chennai', description: 'Develop native mobile applications for iOS and Android. Flutter or React Native experience is a plus.', date: '4 days ago' },
            { id: 12, title: 'Business Analyst', company: 'Consulting Group', location: 'Gurgaon', description: 'Analyze business requirements and translate them into technical specifications. Strong communication skills required.', date: '1 week ago' },
            { id: 13, title: 'Cybersecurity Analyst', company: 'SecureNet', location: 'Bangalore', description: 'Protect systems from security threats. Experience with penetration testing and security audits required.', date: '2 days ago' },
            { id: 14, title: 'Cloud Architect', company: 'CloudFirst', location: 'Mumbai', description: 'Design cloud solutions on AWS/Azure/GCP. 5+ years experience in cloud architecture required.', date: '5 days ago' }
        ];

        // Load jobs on page load
        window.onload = function() {
            console.log('Loading', jobsDataset.length, 'jobs');
            alert('Page loaded! About to display ' + jobsDataset.length + ' jobs');
            displayJobs(jobsDataset);
            alert('Jobs displayed! Check the page.');
        };

        function displayJobs(jobs) {
            const container = document.getElementById('jobsContainer');
            container.innerHTML = '';
            
            if (jobs.length === 0) {
                container.innerHTML = '<div style="text-align:center; color:#fff; padding:50px;"><h2>No jobs found</h2><p>Try different search terms</p></div>';
                return;
            }
            
            jobs.forEach(job => {
                // Create job card div
                const jobCard = document.createElement('div');
                jobCard.className = 'job-card';
                jobCard.setAttribute('data-title', job.title.toLowerCase());
                jobCard.setAttribute('data-company', job.company.toLowerCase());
                jobCard.setAttribute('data-location', job.location.toLowerCase());
                
                // Build the HTML content using string concatenation
                jobCard.innerHTML = 
                    '<h3>' + job.title + '</h3>' +
                    '<span class="company-badge">' + job.company + '</span>' +
                    '<p class="job-description">' + job.description + '</p>' +
                    
                    '<div class="job-meta">' +
                        '<span class="meta-item">' + job.location + '</span>' +
                        '<span class="meta-item date">' + job.date + '</span>' +
                    '</div>' +
                    
                    '<div id="job-info-' + job.id + '" style="background: linear-gradient(135deg, #667eea, #764ba2); padding: 15px; border-radius: 10px; margin: 15px 0; color: white; display: block;">' +
                        '<h4 style="margin: 0 0 8px 0; font-size: 18px;">Applying for:</h4>' +
                        '<div style="font-size: 16px; margin-bottom: 5px;"><strong>' + job.title + '</strong></div>' +
                        '<div style="font-size: 14px; opacity: 0.9;">' + job.company + ' | ' + job.location + '</div>' +
                    '</div>' +

                    '<button class="apply-btn" onclick="document.getElementById(\'app-form-' + job.id + '\').style.display=\'block\'; this.style.display=\'none\'; document.getElementById(\'job-info-' + job.id + '\').style.display=\'none\';">' +
                        'Apply Now' +
                    '</button>' +

                    '<div class="application-form" id="app-form-' + job.id + '" style="display: none;">' +
                        '<h4 style="color: #667eea; margin-bottom: 15px;">Application Form</h4>' +
                        '<form onsubmit="event.preventDefault(); alert(\'Application Submitted!\\n\\nName: \' + this.name.value + \'\\nEmail: \' + this.email.value + \'\\nJob: ' + job.title + '\\nCompany: ' + job.company + '\'); localStorage.setItem(\'lastApp\', JSON.stringify({name: this.name.value, email: this.email.value, job: \'' + job.title + '\', company: \'' + job.company + '\', location: \'' + job.location + '\', resume: this.resume.value})); this.reset(); document.getElementById(\'app-form-' + job.id + '\').style.display=\'none\'; document.getElementById(\'app-form-' + job.id + '\').previousElementSibling.style.display=\'block\'; document.getElementById(\'job-info-' + job.id + '\').style.display=\'block\';">' +
                            '<input type="text" name="name" placeholder="Full Name" required>' +
                            '<input type="email" name="email" placeholder="Email Address" required>' +
                            '<textarea name="resume" rows="4" placeholder="Paste your resume or cover letter here..." required></textarea>' +
                            '<div style="display: flex; gap: 10px; margin-top: 10px;">' +
                                '<button type="submit" style="flex: 1; padding: 12px; background: #27ae60; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600;">Submit Application</button>' +
                                '<button type="button" onclick="document.getElementById(\'app-form-' + job.id + '\').style.display=\'none\'; document.getElementById(\'app-form-' + job.id + '\').previousElementSibling.style.display=\'block\'; document.getElementById(\'job-info-' + job.id + '\').style.display=\'block\';" style="flex: 1; padding: 12px; background: #e74c3c; color: white; border: none; border-radius: 8px; cursor: pointer; font-weight: 600;">Cancel</button>' +
                            '</div>' +
                        '</form>' +
                    '</div>';
                
                container.appendChild(jobCard);
                
                // Add form submit handler
                var formElement = document.getElementById('form-' + job.id);
                if (formElement) {
                    formElement.addEventListener('submit', function(e) {
                        e.preventDefault();
                        alert('Form submit triggered!');
                        
                        var formData = {
                            appId: Date.now(),
                            jobId: job.id,
                            jobTitle: job.title,
                            company: job.company,
                            applicantName: this.name.value,
                            email: this.email.value,
                            resume: this.resume.value,
                            appliedDate: new Date().toLocaleString('en-IN', { 
                                year: 'numeric', 
                                month: '2-digit', 
                                day: '2-digit', 
                                hour: '2-digit', 
                                minute: '2-digit' 
                            })
                        };
                        
                        alert('About to save: ' + JSON.stringify(formData));
                        
                        // Save to localStorage
                        var apps = JSON.parse(localStorage.getItem('jobApplications') || '[]');
                        apps.push(formData);
                        localStorage.setItem('jobApplications', JSON.stringify(apps));
                        
                        alert('Saved! Total applications: ' + apps.length);
                        
                        // Show success message
                        alert('Application Submitted Successfully!\n\nName: ' + formData.applicantName + '\nEmail: ' + formData.email + '\nJob: ' + formData.jobTitle + '\nCompany: ' + formData.company + '\n\nYour application has been saved! Go to Admin Dashboard to view it.');
                        
                        // Reset and hide form
                        this.reset();
                        document.getElementById('app-form-' + job.id).style.display = 'none';
                        document.getElementById('app-form-' + job.id).previousElementSibling.style.display = 'block';
                        document.getElementById('job-info-' + job.id).style.display = 'block';
                    });
                } else {
                    console.error('Form not found for job', job.id);
                }
            });
        }

        function filterJobs() {
            const searchInput = document.getElementById('searchInput').value.toLowerCase();
            
            const filteredJobs = jobsDataset.filter(job => {
                return job.title.toLowerCase().includes(searchInput) ||
                       job.company.toLowerCase().includes(searchInput) ||
                       job.location.toLowerCase().includes(searchInput) ||
                       job.description.toLowerCase().includes(searchInput);
            });
            
            displayJobs(filteredJobs);
        }

        function toggleApplicationForm(jobId) {
            const form = document.getElementById('app-form-' + jobId);
            console.log('Toggling form for job:', jobId, 'Current display:', form.style.display);
            
            if (form.style.display === 'none' || form.style.display === '') {
                form.style.display = 'block';
                setTimeout(() => {
                    form.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
                }, 100);
            } else {
                form.style.display = 'none';
            }
        }

        function submitApplication(event, jobId) {
            event.preventDefault();
            const form = event.target;
            const name = form.name.value;
            const email = form.email.value;
            const resume = form.resume.value;
            
            // Find the job details
            const job = jobsDataset.find(j => j.id === jobId);
            
            // Create application object
            const application = {
                appId: Date.now(),
                jobId: jobId,
                jobTitle: job.title,
                company: job.company,
                applicantName: name,
                email: email,
                resume: resume,
                appliedDate: new Date().toLocaleString('en-IN', { 
                    year: 'numeric', 
                    month: '2-digit', 
                    day: '2-digit', 
                    hour: '2-digit', 
                    minute: '2-digit' 
                })
            };
            
            // Get existing applications from localStorage
            let applications = JSON.parse(localStorage.getItem('jobApplications') || '[]');
            
            // Add new application
            // Save back to localStorage
            localStorage.setItem('jobApplications', JSON.stringify(applications));
            
            alert('Application Submitted Successfully!\n\nName: ' + name + '\nEmail: ' + email + '\nJob: ' + job.title + '\n\nYour application has been saved! You can view all applications in the Admin Dashboard.');
            
            form.reset();
            toggleApplicationForm(jobId);
        }
    </script>
</body>
</html>
