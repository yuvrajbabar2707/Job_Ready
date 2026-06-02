<!DOCTYPE html>
<html>
<head>
    <title>About Us - JobReady</title>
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
            max-width: 800px;
            margin: 0 auto;
            animation: fadeInDown 0.8s ease-out 0.2s both;
        }

        /* Content Section */
        .content-section {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .about-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }

        .about-card {
            background: #fff;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.3s;
            animation: fadeInUp 0.6s ease-out both;
        }

        .about-card:nth-child(2) {
            animation-delay: 0.1s;
        }

        .about-card:nth-child(3) {
            animation-delay: 0.2s;
        }

        .about-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .card-icon {
            font-size: 60px;
            margin-bottom: 20px;
        }

        .about-card h3 {
            font-size: 24px;
            color: #333;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .about-card p {
            color: #666;
            line-height: 1.8;
            font-size: 16px;
        }

        /* Story Section */
        .story-section {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 25px;
            padding: 60px;
            margin-bottom: 60px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.2);
            animation: fadeInUp 0.8s ease-out 0.3s both;
        }

        .story-section h2 {
            font-size: 42px;
            color: #333;
            margin-bottom: 30px;
            text-align: center;
            font-weight: 700;
        }

        .story-section p {
            font-size: 18px;
            color: #555;
            line-height: 1.8;
            margin-bottom: 20px;
        }

        /* Team Section */
        .team-section {
            text-align: center;
            margin-bottom: 60px;
        }

        .team-section h2 {
            font-size: 42px;
            color: #fff;
            margin-bottom: 50px;
            font-weight: 700;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.3);
        }

        .team-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 30px;
        }

        .team-member {
            background: #fff;
            border-radius: 20px;
            padding: 40px 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.3s;
            animation: fadeInUp 0.6s ease-out both;
        }

        .team-member:nth-child(2) {
            animation-delay: 0.1s;
        }

        .team-member:nth-child(3) {
            animation-delay: 0.2s;
        }

        .team-member:nth-child(4) {
            animation-delay: 0.3s;
        }

        .team-member:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .member-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 48px;
            margin: 0 auto 20px;
        }

        .team-member h4 {
            font-size: 22px;
            color: #333;
            margin-bottom: 8px;
            font-weight: 700;
        }

        .team-member .role {
            color: #667eea;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .team-member p {
            color: #666;
            font-size: 14px;
            line-height: 1.6;
        }

        /* Stats Section */
        .stats-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }

        .stat-box {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            animation: fadeInUp 0.6s ease-out both;
        }

        .stat-box:nth-child(2) {
            animation-delay: 0.1s;
        }

        .stat-box:nth-child(3) {
            animation-delay: 0.2s;
        }

        .stat-box:nth-child(4) {
            animation-delay: 0.3s;
        }

        .stat-number {
            font-size: 48px;
            font-weight: 700;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .stat-label {
            color: #555;
            font-size: 16px;
            font-weight: 600;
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

            .hero p {
                font-size: 18px;
            }

            .story-section {
                padding: 40px 30px;
            }

            .about-grid,
            .team-grid {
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
            <li><a href="admin.jsp">Dashboard</a></li>
        </ul>
    </nav>

    <!-- Hero Section -->
    <div class="hero">
        <h1>About JobReady</h1>
        <p>Connecting talented professionals with amazing opportunities since 2024</p>
    </div>

    <!-- Content Section -->
    <div class="content-section">
        <!-- Mission, Vision, Values -->
        <div class="about-grid">
            <div class="about-card">
                <div class="card-icon"></div>
                <h3>Our Mission</h3>
                <p>To bridge the gap between talented job seekers and forward-thinking employers, creating meaningful career connections that drive success for both individuals and organizations.</p>
            </div>
            <div class="about-card">
                <div class="card-icon">🔭</div>
                <h3>Our Vision</h3>
                <p>To become the most trusted and innovative job portal platform, empowering millions of professionals to find their dream careers and helping companies build exceptional teams.</p>
            </div>
            <div class="about-card">
                <div class="card-icon">💎</div>
                <h3>Our Values</h3>
                <p>Integrity, innovation, and inclusivity guide everything we do. We believe in transparency, equal opportunities, and leveraging technology to make job searching simple and effective.</p>
            </div>
        </div>

        <!-- Stats Section -->
        <div class="stats-section">
            <div class="stat-box">
                <div class="stat-number">10K+</div>
                <div class="stat-label">Active Users</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">500+</div>
                <div class="stat-label">Companies</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">1000+</div>
                <div class="stat-label">Job Listings</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">95%</div>
                <div class="stat-label">Success Rate</div>
            </div>
        </div>

        <!-- Story Section -->
        <div class="story-section">
            <h2>Our Story</h2>
            <p>JobReady was founded in 2024 with a simple yet powerful vision: to revolutionize the way people find jobs and companies discover talent. We recognized that the traditional job search process was often frustrating, time-consuming, and inefficient for both job seekers and employers.</p>
            
            <p>Our team of passionate technologists and HR professionals came together to create a platform that leverages cutting-edge technology to make job searching intuitive, personalized, and effective. We built JobReady from the ground up with user experience at its core, ensuring that every feature serves a real need.</p>
            
            <p>Today, JobReady serves thousands of users and hundreds of companies, facilitating meaningful connections that lead to successful careers and thriving businesses. We're proud of how far we've come, but we're even more excited about where we're going.</p>
            
            <p>As we continue to grow, our commitment remains unchanged: to provide the best job search experience possible, powered by innovation, driven by data, and guided by our values of integrity and inclusivity.</p>
        </div>

        <!-- Team Section -->
        <div class="team-section">
            <h2>Meet Our Team</h2>
            <div class="team-grid">
                <div class="team-member">
                    <div class="member-avatar">👨‍💼</div>
                    <h4>Rajesh Kumar</h4>
                    <div class="role">CEO & Founder</div>
                    <p>Visionary leader with 15+ years in tech and HR, passionate about transforming careers.</p>
                </div>
                <div class="team-member">
                    <div class="member-avatar">👩‍💻</div>
                    <h4>Priya Sharma</h4>
                    <div class="role">CTO</div>
                    <p>Tech innovator specializing in AI and machine learning for recruitment solutions.</p>
                </div>
                <div class="team-member">
                    <div class="member-avatar">👨‍🎨</div>
                    <h4>Amit Patel</h4>
                    <div class="role">Head of Design</div>
                    <p>UX expert creating intuitive and beautiful user experiences that delight.</p>
                </div>
                <div class="team-member">
                    <div class="member-avatar">👩‍💼</div>
                    <h4>Sneha Reddy</h4>
                    <div class="role">Head of Operations</div>
                    <p>Operations guru ensuring smooth platform performance and customer satisfaction.</p>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
