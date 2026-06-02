<!DOCTYPE html>
<html>
<head>
    <title>FAQ - JobReady</title>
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

        /* Hero Section */
        .hero {
            text-align: center;
            padding: 80px 20px 60px;
            color: #fff;
        }

        .hero h1 {
            font-size: 56px;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.3);
            animation: fadeInDown 0.8s ease-out;
        }

        .hero p {
            font-size: 22px;
            opacity: 0.95;
            animation: fadeInDown 0.8s ease-out 0.2s both;
        }

        /* Main Container */
        .main-container {
            max-width: 900px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Category Tabs */
        .category-tabs {
            display: flex;
            gap: 15px;
            margin-bottom: 40px;
            flex-wrap: wrap;
            justify-content: center;
            animation: fadeInUp 0.8s ease-out 0.4s both;
        }

        .tab-btn {
            padding: 12px 30px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            border: 2px solid #fff;
            border-radius: 50px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            backdrop-filter: blur(10px);
            font-family: 'Poppins', sans-serif;
            font-size: 15px;
        }

        .tab-btn:hover,
        .tab-btn.active {
            background: #fff;
            color: #667eea;
            transform: translateY(-2px);
        }

        /* FAQ Container */
        .faq-container {
            animation: fadeInUp 0.8s ease-out 0.6s both;
        }

        /* FAQ Item */
        .faq-item {
            background: #fff;
            border-radius: 15px;
            margin-bottom: 20px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }

        .faq-item:hover {
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
        }

        .faq-question {
            padding: 25px 30px;
            cursor: pointer;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: #fff;
            transition: all 0.3s;
        }

        .faq-question:hover {
            background: #f8f9fa;
        }

        .faq-question h3 {
            font-size: 18px;
            color: #333;
            font-weight: 600;
            flex: 1;
            padding-right: 20px;
        }

        .faq-icon {
            font-size: 24px;
            color: #667eea;
            transition: transform 0.3s;
        }

        .faq-item.active .faq-icon {
            transform: rotate(180deg);
        }

        .faq-answer {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease, padding 0.3s ease;
            background: #f8f9fa;
        }

        .faq-item.active .faq-answer {
            max-height: 500px;
            padding: 25px 30px;
        }

        .faq-answer p {
            color: #666;
            line-height: 1.8;
            font-size: 16px;
        }

        /* Contact CTA */
        .contact-cta {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            margin-top: 50px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            animation: fadeInUp 0.8s ease-out 0.8s both;
        }

        .contact-cta h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .contact-cta p {
            color: #666;
            margin-bottom: 25px;
            font-size: 16px;
        }

        .contact-btn {
            display: inline-block;
            padding: 16px 40px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s;
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .contact-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(102, 126, 234, 0.6);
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

            .hero h1 {
                font-size: 36px;
            }

            .faq-question h3 {
                font-size: 16px;
            }
        }
    </style>
    <script>
        function toggleFAQ(element) {
            element.classList.toggle('active');
        }

        function filterFAQs(category) {
            const allFAQs = document.querySelectorAll('.faq-item');
            const allTabs = document.querySelectorAll('.tab-btn');
            
            allTabs.forEach(tab => tab.classList.remove('active'));
            event.target.classList.add('active');
            
            allFAQs.forEach(faq => {
                if (category === 'all' || faq.getAttribute('data-category') === category) {
                    faq.style.display = 'block';
                } else {
                    faq.style.display = 'none';
                }
            });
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
            <li><a href="companies.jsp">Companies</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="faq.jsp">FAQ</a></li>
        </ul>
    </nav>

    <!-- Hero Section -->
    <div class="hero">
        <h1>Frequently Asked Questions</h1>
        <p>Find answers to common questions about JobReady</p>
    </div>

    <!-- Main Container -->
    <div class="main-container">
        <!-- Category Tabs -->
        <div class="category-tabs">
            <button class="tab-btn active" onclick="filterFAQs('all')">All Questions</button>
            <button class="tab-btn" onclick="filterFAQs('general')">General</button>
            <button class="tab-btn" onclick="filterFAQs('jobseeker')">For Job Seekers</button>
            <button class="tab-btn" onclick="filterFAQs('employer')">For Employers</button>
            <button class="tab-btn" onclick="filterFAQs('account')">Account & Billing</button>
        </div>

        <!-- FAQ Container -->
        <div class="faq-container">
            <!-- General FAQs -->
            <div class="faq-item" data-category="general" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>What is JobReady?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>JobReady is a comprehensive job portal platform that connects talented professionals with top employers. We provide an intuitive platform for job seekers to find their dream careers and for companies to discover exceptional talent.</p>
                </div>
            </div>

            <div class="faq-item" data-category="general" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>Is JobReady free to use?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Yes! JobReady is completely free for job seekers. You can create an account, browse jobs, and apply to positions at no cost. Employers have access to both free and premium posting options.</p>
                </div>
            </div>

            <!-- Job Seeker FAQs -->
            <div class="faq-item" data-category="jobseeker" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How do I create a profile?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Click on the "Register" button on the homepage, fill in your details including name, email, and password. Once registered, you can complete your profile with your work experience, skills, education, and upload your resume.</p>
                </div>
            </div>

            <div class="faq-item" data-category="jobseeker" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How do I apply for jobs?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Browse available jobs on the "Browse Jobs" page. When you find a position you're interested in, hover over the job card and click "Apply Now". Fill in the application form with your details and submit. You can track all your applications in your profile dashboard.</p>
                </div>
            </div>

            <div class="faq-item" data-category="jobseeker" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>Can I edit my application after submitting?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Once submitted, applications cannot be edited directly. However, you can contact the employer through the platform or withdraw and resubmit your application if the position is still open.</p>
                </div>
            </div>

            <div class="faq-item" data-category="jobseeker" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How will I know if my application is reviewed?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>You'll receive email notifications when your application status changes. You can also check your application status anytime in your profile dashboard under "My Applications".</p>
                </div>
            </div>

            <!-- Employer FAQs -->
            <div class="faq-item" data-category="employer" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How do I post a job?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Navigate to the "Post Job" page, fill in the job details including title, description, company name, and location. Click "Publish Job" and your listing will be live immediately for candidates to view and apply.</p>
                </div>
            </div>

            <div class="faq-item" data-category="employer" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How long do job postings stay active?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Job postings remain active for 30 days by default. You can renew, edit, or close postings anytime from your employer dashboard. Premium accounts get extended visibility and featured placement.</p>
                </div>
            </div>

            <div class="faq-item" data-category="employer" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How do I review applications?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Access the Admin Dashboard to view all applications. You can filter by job posting, review candidate details, download resumes, and manage application status (accept/reject).</p>
                </div>
            </div>

            <!-- Account FAQs -->
            <div class="faq-item" data-category="account" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>How do I reset my password?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Click on "Forgot Password" on the login page. Enter your registered email address and we'll send you a password reset link. Follow the instructions in the email to create a new password.</p>
                </div>
            </div>

            <div class="faq-item" data-category="account" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>Can I delete my account?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Yes, you can delete your account anytime from your profile settings. Please note that this action is permanent and will remove all your data, applications, and saved jobs.</p>
                </div>
            </div>

            <div class="faq-item" data-category="account" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>Is my data secure?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Absolutely! We use industry-standard encryption and security measures to protect your personal information. Your data is never shared with third parties without your explicit consent. Read our Privacy Policy for more details.</p>
                </div>
            </div>

            <div class="faq-item" data-category="general" onclick="toggleFAQ(this)">
                <div class="faq-question">
                    <h3>Do you have a mobile app?</h3>
                    <span class="faq-icon">▼</span>
                </div>
                <div class="faq-answer">
                    <p>Our website is fully responsive and works great on mobile devices. We're currently developing native iOS and Android apps which will be launched soon. Stay tuned for updates!</p>
                </div>
            </div>
        </div>

        <!-- Contact CTA -->
        <div class="contact-cta">
            <h2>Still Have Questions?</h2>
            <p>Can't find the answer you're looking for? Our support team is here to help!</p>
            <a href="contact.jsp" class="contact-btn">Contact Support</a>
        </div>
    </div>
</body>
</html>
