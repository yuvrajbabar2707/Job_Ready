<%-- Database imports temporarily disabled
<%@ page import="java.sql.*, com.jobportal.util.DBConnection" %>
--%>
<!DOCTYPE html>
<html>
<head>
    <title>My Profile - JobReady</title>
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

        /* Main Container */
        .main-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 30px;
        }

        /* Profile Sidebar */
        .profile-sidebar {
            animation: fadeInLeft 0.8s ease-out;
        }

        .profile-card {
            background: #fff;
            border-radius: 25px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-bottom: 20px;
        }

        .profile-avatar {
            width: 150px;
            height: 150px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 60px;
            margin: 0 auto 20px;
            border: 5px solid #fff;
            box-shadow: 0 8px 20px rgba(0,0,0,0.15);
        }

        .profile-name {
            font-size: 28px;
            font-weight: 700;
            color: #333;
            margin-bottom: 8px;
        }

        .profile-title {
            color: #667eea;
            font-weight: 600;
            margin-bottom: 20px;
            font-size: 16px;
        }

        .profile-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-top: 25px;
        }

        .stat-item {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 12px;
        }

        .stat-number {
            font-size: 24px;
            font-weight: 700;
            color: #667eea;
        }

        .stat-label {
            font-size: 13px;
            color: #666;
            margin-top: 5px;
        }

        .profile-actions {
            display: flex;
            flex-direction: column;
            gap: 10px;
            margin-top: 25px;
        }

        .btn {
            padding: 14px;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
            font-size: 15px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        .btn-secondary {
            background: #f8f9fa;
            color: #333;
        }

        .btn-secondary:hover {
            background: #e9ecef;
        }

        /* Main Content */
        .profile-content {
            animation: fadeInRight 0.8s ease-out;
        }

        .content-card {
            background: #fff;
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-bottom: 25px;
        }

        .content-card h2 {
            font-size: 28px;
            color: #333;
            margin-bottom: 25px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .section-icon {
            font-size: 32px;
        }

        /* Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 25px;
        }

        .info-item {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
        }

        .info-label {
            font-size: 13px;
            color: #666;
            margin-bottom: 8px;
            font-weight: 600;
        }

        .info-value {
            font-size: 16px;
            color: #333;
            font-weight: 600;
        }

        /* Skills */
        .skills-container {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
        }

        .skill-tag {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            padding: 10px 20px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        /* Experience Timeline */
        .timeline {
            position: relative;
            padding-left: 40px;
        }

        .timeline::before {
            content: '';
            position: absolute;
            left: 15px;
            top: 0;
            bottom: 0;
            width: 3px;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .timeline-item {
            position: relative;
            margin-bottom: 30px;
        }

        .timeline-item::before {
            content: '';
            position: absolute;
            left: -32px;
            top: 5px;
            width: 15px;
            height: 15px;
            border-radius: 50%;
            background: #667eea;
            border: 3px solid #fff;
            box-shadow: 0 0 0 3px #667eea;
        }

        .timeline-content {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
        }

        .timeline-title {
            font-size: 18px;
            font-weight: 700;
            color: #333;
            margin-bottom: 5px;
        }

        .timeline-company {
            color: #667eea;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .timeline-date {
            font-size: 13px;
            color: #999;
            margin-bottom: 10px;
        }

        .timeline-description {
            color: #666;
            line-height: 1.6;
        }

        /* Applications List */
        .applications-list {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .application-item {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: all 0.3s;
        }

        .application-item:hover {
            background: #e9ecef;
            transform: translateX(5px);
        }

        .application-info h4 {
            font-size: 18px;
            color: #333;
            margin-bottom: 5px;
        }

        .application-info p {
            color: #666;
            font-size: 14px;
        }

        .status-badge {
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-reviewed {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-accepted {
            background: #d4edda;
            color: #155724;
        }

        /* Animations */
        @keyframes fadeInLeft {
            from {
                opacity: 0;
                transform: translateX(-50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes fadeInRight {
            from {
                opacity: 0;
                transform: translateX(50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        /* Responsive */
        @media (max-width: 968px) {
            .main-container {
                grid-template-columns: 1fr;
            }

            .navbar {
                padding: 15px 20px;
            }

            .nav-menu {
                gap: 15px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>
    <!-- Navbar -->
    <nav class="navbar">
        <div class="logo">Job<span>Ready</span></div>
        <ul class="nav-menu">
            <li><a href="index.jsp">Home</a></li>
            <li><a href="jobs.jsp">Browse Jobs</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
            <li><a href="profile.jsp">Profile</a></li>
        </ul>
    </nav>

    <!-- Main Container -->
    <div class="main-container">
        <!-- Profile Sidebar -->
        <div class="profile-sidebar">
            <div class="profile-card">
                <div class="profile-avatar">👤</div>
                <div class="profile-name">John Doe</div>
                <div class="profile-title">Senior Software Engineer</div>
                
                <div class="profile-stats">
                    <div class="stat-item">
                        <div class="stat-number">12</div>
                        <div class="stat-label">Applications</div>
                    </div>
                    <div class="stat-item">
                        <div class="stat-number">5</div>
                        <div class="stat-label">Interviews</div>
                    </div>
                </div>

                <div class="profile-actions">
                    <button class="btn btn-primary">✏️ Edit Profile</button>
                    <button class="btn btn-secondary">📄 Download Resume</button>
                    <button class="btn btn-secondary">⚙️ Settings</button>
                </div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="profile-content">
            <!-- Personal Information -->
            <div class="content-card">
                <h2><span class="section-icon">👤</span> Personal Information</h2>
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-label">Email</div>
                        <div class="info-value">john.doe@example.com</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Phone</div>
                        <div class="info-value">+91 98765 43210</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Location</div>
                        <div class="info-value">Bangalore, India</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Experience</div>
                        <div class="info-value">8 Years</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Current Salary</div>
                        <div class="info-value">₹15 LPA</div>
                    </div>
                    <div class="info-item">
                        <div class="info-label">Expected Salary</div>
                        <div class="info-value">₹20 LPA</div>
                    </div>
                </div>
            </div>

            <!-- Skills -->
            <div class="content-card">
                <h2><span class="section-icon"></span> Skills & Expertise</h2>
                <div class="skills-container">
                    <span class="skill-tag">Java</span>
                    <span class="skill-tag">Spring Boot</span>
                    <span class="skill-tag">JavaScript</span>
                    <span class="skill-tag">React</span>
                    <span class="skill-tag">SQL</span>
                    <span class="skill-tag">MongoDB</span>
                    <span class="skill-tag">AWS</span>
                    <span class="skill-tag">Docker</span>
                    <span class="skill-tag">Git</span>
                    <span class="skill-tag">Agile</span>
                </div>
            </div>

            <!-- Work Experience -->
            <div class="content-card">
                <h2><span class="section-icon">💼</span> Work Experience</h2>
                <div class="timeline">
                    <div class="timeline-item">
                        <div class="timeline-content">
                            <div class="timeline-title">Senior Software Engineer</div>
                            <div class="timeline-company">Tech Solutions Pvt Ltd</div>
                            <div class="timeline-date">Jan 2021 - Present</div>
                            <div class="timeline-description">
                                Leading development of enterprise applications using Java Spring Boot and React. Managing a team of 5 developers and implementing best practices.
                            </div>
                        </div>
                    </div>
                    <div class="timeline-item">
                        <div class="timeline-content">
                            <div class="timeline-title">Software Engineer</div>
                            <div class="timeline-company">Innovation Labs</div>
                            <div class="timeline-date">Jun 2018 - Dec 2020</div>
                            <div class="timeline-description">
                                Developed and maintained web applications, worked on microservices architecture, and collaborated with cross-functional teams.
                            </div>
                        </div>
                    </div>
                    <div class="timeline-item">
                        <div class="timeline-content">
                            <div class="timeline-title">Junior Developer</div>
                            <div class="timeline-company">StartUp Inc</div>
                            <div class="timeline-date">Jul 2016 - May 2018</div>
                            <div class="timeline-description">
                                Started career as a junior developer, learned full-stack development, and contributed to multiple client projects.
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Recent Applications -->
            <div class="content-card">
                <h2><span class="section-icon">📨</span> Recent Applications</h2>
                <div class="applications-list">
                    <div class="application-item">
                        <div class="application-info">
                            <h4>Senior Java Developer</h4>
                            <p>Tech Corp • Applied 2 days ago</p>
                        </div>
                        <span class="status-badge status-reviewed">Under Review</span>
                    </div>
                    <div class="application-item">
                        <div class="application-info">
                            <h4>Full Stack Engineer</h4>
                            <p>Innovation Hub • Applied 5 days ago</p>
                        </div>
                        <span class="status-badge status-pending">Pending</span>
                    </div>
                    <div class="application-item">
                        <div class="application-info">
                            <h4>Lead Developer</h4>
                            <p>Digital Solutions • Applied 1 week ago</p>
                        </div>
                        <span class="status-badge status-accepted">Interview Scheduled</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
