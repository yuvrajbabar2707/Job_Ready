<%-- Database imports temporarily disabled
<%@ page import="java.sql.*, com.jobportal.util.DBConnection" %>
--%>
<!DOCTYPE html>
<html>
<head>
    <title>Top Companies - JobReady</title>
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

        /* Header */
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
            max-width: 700px;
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

        /* Companies Container */
        .companies-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 30px;
        }

        /* Company Card */
        .company-card {
            background: #fff;
            border-radius: 20px;
            padding: 35px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.6s ease-out both;
            cursor: pointer;
        }

        .company-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .company-card:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .company-header {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 20px;
        }

        .company-logo {
            width: 80px;
            height: 80px;
            border-radius: 15px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            flex-shrink: 0;
        }

        .company-info h3 {
            font-size: 22px;
            color: #333;
            margin-bottom: 5px;
            font-weight: 700;
        }

        .company-industry {
            color: #667eea;
            font-size: 14px;
            font-weight: 600;
        }

        .company-description {
            color: #666;
            line-height: 1.6;
            margin-bottom: 20px;
            font-size: 14px;
        }

        .company-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 20px;
        }

        .stat-box {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 12px;
            text-align: center;
        }

        .stat-number {
            font-size: 24px;
            font-weight: 700;
            color: #667eea;
        }

        .stat-label {
            font-size: 12px;
            color: #666;
            margin-top: 5px;
        }

        .company-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-bottom: 20px;
        }

        .tag {
            background: #e9ecef;
            color: #555;
            padding: 6px 14px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 600;
        }

        .view-jobs-btn {
            width: 100%;
            padding: 14px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
        }

        .view-jobs-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }

        /* Featured Badge */
        .featured-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: linear-gradient(135deg, #ffd700, #ffed4e);
            color: #333;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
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

            .companies-container {
                grid-template-columns: 1fr;
                padding: 15px;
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
            <li><a href="companies.jsp">Companies</a></li>
            <li><a href="about.jsp">About</a></li>
            <li><a href="contact.jsp">Contact</a></li>
        </ul>
    </nav>

    <!-- Header -->
    <div class="header">
        <h1>Top Companies Hiring</h1>
        <p>Explore leading companies and find your perfect workplace</p>
    </div>

    <!-- Search Bar -->
    <div class="search-container">
        <div class="search-box">
            <input type="text" placeholder="Search companies by name or industry..." id="searchInput" onkeyup="filterCompanies()">
            <button>Search</button>
        </div>
    </div>

    <!-- Companies Container -->
    <div class="companies-container" id="companiesContainer">
        <!-- Company 1 -->
        <div class="company-card" data-name="tech corp" data-industry="technology">
            <span class="featured-badge">⭐ Featured</span>
            <div class="company-header">
                <div class="company-logo">🚀</div>
                <div class="company-info">
                    <h3>Tech Corp</h3>
                    <div class="company-industry">Technology • Software</div>
                </div>
            </div>
            <p class="company-description">
                Leading technology company specializing in cloud solutions, AI, and enterprise software. Join our innovative team!
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">45</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">5K+</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Remote Work</span>
                <span class="tag">Health Insurance</span>
                <span class="tag">Stock Options</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>

        <!-- Company 2 -->
        <div class="company-card" data-name="innovation labs" data-industry="research">
            <div class="company-header">
                <div class="company-logo">🔬</div>
                <div class="company-info">
                    <h3>Innovation Labs</h3>
                    <div class="company-industry">Research & Development</div>
                </div>
            </div>
            <p class="company-description">
                Cutting-edge R&D company working on breakthrough technologies in AI, robotics, and quantum computing.
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">28</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">2K+</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Flexible Hours</span>
                <span class="tag">Learning Budget</span>
                <span class="tag">Gym Membership</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>

        <!-- Company 3 -->
        <div class="company-card" data-name="digital solutions" data-industry="consulting">
            <span class="featured-badge">⭐ Featured</span>
            <div class="company-header">
                <div class="company-logo">💼</div>
                <div class="company-info">
                    <h3>Digital Solutions</h3>
                    <div class="company-industry">IT Consulting</div>
                </div>
            </div>
            <p class="company-description">
                Global IT consulting firm helping businesses transform digitally with innovative solutions and expert guidance.
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">62</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">10K+</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Travel Opportunities</span>
                <span class="tag">401K Match</span>
                <span class="tag">Paid Training</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>

        <!-- Company 4 -->
        <div class="company-card" data-name="fintech pro" data-industry="finance">
            <div class="company-header">
                <div class="company-logo">💰</div>
                <div class="company-info">
                    <h3>FinTech Pro</h3>
                    <div class="company-industry">Financial Technology</div>
                </div>
            </div>
            <p class="company-description">
                Revolutionary fintech company building the future of digital payments, banking, and financial services.
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">35</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">3K+</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Performance Bonus</span>
                <span class="tag">Work From Home</span>
                <span class="tag">Equity</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>

        <!-- Company 5 -->
        <div class="company-card" data-name="healthcare tech" data-industry="healthcare">
            <div class="company-header">
                <div class="company-logo">🏥</div>
                <div class="company-info">
                    <h3>HealthCare Tech</h3>
                    <div class="company-industry">Healthcare Technology</div>
                </div>
            </div>
            <p class="company-description">
                Healthcare technology leader developing innovative solutions for patient care, telemedicine, and health analytics.
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">22</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">1.5K</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Health Benefits</span>
                <span class="tag">Parental Leave</span>
                <span class="tag">Wellness Programs</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>

        <!-- Company 6 -->
        <div class="company-card" data-name="edutech solutions" data-industry="education">
            <div class="company-header">
                <div class="company-logo">📚</div>
                <div class="company-info">
                    <h3>EduTech Solutions</h3>
                    <div class="company-industry">Education Technology</div>
                </div>
            </div>
            <p class="company-description">
                EdTech pioneer creating engaging learning platforms and tools that empower students and educators worldwide.
            </p>
            <div class="company-stats">
                <div class="stat-box">
                    <div class="stat-number">18</div>
                    <div class="stat-label">Open Positions</div>
                </div>
                <div class="stat-box">
                    <div class="stat-number">800</div>
                    <div class="stat-label">Employees</div>
                </div>
            </div>
            <div class="company-tags">
                <span class="tag">Learning Culture</span>
                <span class="tag">Flexible Schedule</span>
                <span class="tag">Free Courses</span>
            </div>
            <button class="view-jobs-btn" onclick="location.href='jobs.jsp'">View Open Positions</button>
        </div>
    </div>

    <script>
        function filterCompanies() {
            const searchInput = document.getElementById('searchInput').value.toLowerCase();
            const companyCards = document.querySelectorAll('.company-card');
            
            companyCards.forEach(card => {
                const name = card.getAttribute('data-name');
                const industry = card.getAttribute('data-industry');
                
                if (name.includes(searchInput) || industry.includes(searchInput)) {
                    card.style.display = 'block';
                } else {
                    card.style.display = 'none';
                }
            });
        }
    </script>
</body>
</html>
