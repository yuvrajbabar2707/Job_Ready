<%-- Database imports temporarily disabled
<%@ page import="java.sql.*, com.jobportal.util.DBConnection" %>
--%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard - JobReady</title>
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
            font-size: 18px;
            opacity: 0.95;
            animation: fadeInDown 0.8s ease-out 0.2s both;
        }

        /* Stats Cards */
        .stats-container {
            max-width: 1200px;
            margin: 0 auto 40px;
            padding: 0 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 30px;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.3s;
            animation: fadeInUp 0.6s ease-out both;
        }

        .stat-card:nth-child(2) {
            animation-delay: 0.1s;
        }

        .stat-card:nth-child(3) {
            animation-delay: 0.2s;
        }

        .stat-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.25);
        }

        .stat-icon {
            font-size: 48px;
            margin-bottom: 15px;
        }

        .stat-number {
            font-size: 42px;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 10px;
        }

        .stat-label {
            font-size: 16px;
            color: #666;
            font-weight: 500;
        }

        /* Applications Container */
        .applications-container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: 25px;
        }

        /* Application Card */
        .application-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.6s ease-out both;
        }

        .application-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, #667eea, #764ba2);
        }

        .application-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .app-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
        }

        .app-id {
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .app-date {
            color: #999;
            font-size: 13px;
        }

        .job-title {
            font-size: 20px;
            font-weight: 700;
            color: #333;
            margin-bottom: 15px;
        }

        .applicant-info {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 12px;
            margin-bottom: 15px;
        }

        .info-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 8px;
            color: #555;
            font-size: 14px;
        }

        .info-row:last-child {
            margin-bottom: 0;
        }

        .info-icon {
            font-size: 18px;
        }

        .resume-section {
            margin-top: 20px;
        }

        .resume-label {
            font-weight: 600;
            color: #333;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .resume-content {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 12px;
            max-height: 150px;
            overflow-y: auto;
            font-size: 14px;
            line-height: 1.6;
            color: #555;
            white-space: pre-wrap;
            word-wrap: break-word;
        }

        .resume-content::-webkit-scrollbar {
            width: 6px;
        }

        .resume-content::-webkit-scrollbar-track {
            background: #e0e0e0;
            border-radius: 10px;
        }

        .resume-content::-webkit-scrollbar-thumb {
            background: #667eea;
            border-radius: 10px;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 20px;
        }

        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 10px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
        }

        .btn-accept {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: #fff;
        }

        .btn-accept:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(40, 167, 69, 0.4);
        }

        .btn-reject {
            background: linear-gradient(135deg, #dc3545, #c82333);
            color: #fff;
        }

        .btn-reject:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(220, 53, 69, 0.4);
        }

        /* Back Link */
        .back-container {
            text-align: center;
            margin-top: 50px;
        }

        .back-link {
            display: inline-block;
            padding: 14px 40px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            backdrop-filter: blur(10px);
            border: 2px solid #fff;
            transition: all 0.3s;
        }

        .back-link:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-3px);
        }

        /* Empty State */
        .empty-state {
            text-align: center;
            padding: 80px 20px;
            color: #fff;
        }

        .empty-state-icon {
            font-size: 80px;
            margin-bottom: 20px;
        }

        .empty-state h3 {
            font-size: 28px;
            margin-bottom: 15px;
        }

        .empty-state p {
            font-size: 18px;
            opacity: 0.9;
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

        /* Tab Buttons */
        .tab-btn {
            padding: 15px 30px;
            background: rgba(255, 255, 255, 0.2);
            color: #fff;
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 50px;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            backdrop-filter: blur(10px);
        }

        .tab-btn:hover {
            background: rgba(255, 255, 255, 0.3);
            transform: translateY(-2px);
        }

        .tab-btn.active {
            background: rgba(255, 255, 255, 0.95);
            color: #667eea;
            border-color: #fff;
        }

        /* Contact Card Specific Styles */
        .contact-card {
            background: #fff;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            animation: fadeInUp 0.6s ease-out both;
        }

        .contact-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 5px;
            background: linear-gradient(135deg, #28a745, #20c997);
        }

        .contact-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.25);
        }

        .subject-badge {
            display: inline-block;
            padding: 6px 14px;
            background: linear-gradient(135deg, #28a745, #20c997);
            color: #fff;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 15px;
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

            .applications-container {
                grid-template-columns: 1fr;
                padding: 15px;
            }

            .stats-container {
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
            <li><a href="addjob.jsp">Post Job</a></li>
            <li><a href="admin.jsp">Dashboard</a></li>
        </ul>
    </nav>

    <!-- Header -->
    <div class="header">
        <h1>Admin Dashboard</h1>
        <p>Manage and review all job applications</p>
    </div>

    <!-- Stats Cards -->
    <%-- Database stats temporarily disabled --%>
    <%
        int totalApps = 0;
        int totalJobs = 14;
        int totalContacts = 0;
    %>
    
    <div class="stats-container">
        <div class="stat-card">
            <div class="stat-icon">📋</div>
            <div class="stat-number" id="totalApps"><%= totalApps %></div>
            <div class="stat-label">Job Applications</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">💼</div>
            <div class="stat-number"><%= totalJobs %></div>
            <div class="stat-label">Active Jobs</div>
        </div>
        <div class="stat-card">
            <div class="stat-icon">💬</div>
            <div class="stat-number" id="totalContacts"><%= totalContacts %></div>
            <div class="stat-label">Contact Messages</div>
        </div>
    </div>

    <!-- Tab Navigation -->
    <div style="max-width: 1400px; margin: 0 auto 30px; padding: 0 20px;">
        <div style="display: flex; gap: 15px; justify-content: center;">
            <button class="tab-btn active" onclick="showTab('applications')" id="appTab">
                📋 Job Applications (<span id="appCount">0</span>)
            </button>
            <button class="tab-btn" onclick="showTab('contacts')" id="contactTab">
                💬 Contact Messages (<span id="contactCount">0</span>)
            </button>
        </div>
    </div>

    <!-- Applications Container -->
    <div class="applications-container" id="applicationsContainer">
        <!-- Applications will be loaded from localStorage -->
        <div style="text-align:center; color:#fff; padding:50px;">
            <h2>Loading applications...</h2>
        </div>
    </div>

    <!-- Contacts Container -->
    <div class="applications-container" id="contactsContainer" style="display: none;">
        <!-- Contact messages will be loaded from localStorage -->
        <div style="text-align:center; color:#fff; padding:50px;">
            <h2>Loading contact messages...</h2>
        </div>
    </div>

    <div class="back-container">
        <a href="index.jsp" class="back-link">Back to Home</a>
    </div>

    <script>
        let currentTab = 'applications';

        // Load all data from localStorage
        window.onload = function() {
            loadApplications();
            loadContacts();
            updateStats();
        };

        function showTab(tab) {
            currentTab = tab;
            const appContainer = document.getElementById('applicationsContainer');
            const contactContainer = document.getElementById('contactsContainer');
            const appTab = document.getElementById('appTab');
            const contactTab = document.getElementById('contactTab');

            if (tab === 'applications') {
                appContainer.style.display = 'grid';
                contactContainer.style.display = 'none';
                appTab.classList.add('active');
                contactTab.classList.remove('active');
            } else {
                appContainer.style.display = 'none';
                contactContainer.style.display = 'grid';
                appTab.classList.remove('active');
                contactTab.classList.add('active');
            }
        }

        function loadApplications() {
            const container = document.getElementById('applicationsContainer');
            const applications = JSON.parse(localStorage.getItem('jobApplications') || '[]');
            
            console.log('Found ' + applications.length + ' applications in storage');
            
            container.innerHTML = '';
            
            if (applications.length === 0) {
                container.innerHTML = `
                    <div style="text-align:center; color:#fff; padding:50px; background: rgba(255,255,255,0.1); border-radius: 20px; grid-column: 1 / -1;">
                        <h2>📋 No Applications Yet</h2>
                        <p>Job applications will appear here once candidates start applying</p>
                        <p style="margin-top: 20px;">Submit an application from the Jobs page to see it here.</p>
                        <a href="jobs.jsp" style="color: #ffd700; text-decoration: underline; font-size: 18px; font-weight: bold; margin-top: 15px; display: inline-block;">Go to Jobs Page</a>
                    </div>
                `;
                return;
            }
            
            // Sort by date (newest first)
            applications.sort((a, b) => b.appId - a.appId);
            
            applications.forEach(app => {
                const appCard = document.createElement('div');
                appCard.className = 'application-card';
                appCard.innerHTML = `
                    <div class="app-header">
                        <span class="app-id">#${app.appId}</span>
                        <span class="app-date">${app.appliedDate}</span>
                    </div>
                    
                    <div class="job-title">${app.jobTitle}</div>
                    <div style="color: #95a5a6; margin: 5px 0;">${app.company}</div>
                    
                    <div class="applicant-info">
                        <div class="info-row">
                            <span class="info-icon">👤</span>
                            <strong>${app.applicantName}</strong>
                        </div>
                        <div class="info-row">
                            <span class="info-icon">📧</span>
                            ${app.email}
                        </div>
                        <div class="info-row">
                            <span class="info-icon">🆔</span>
                            Job ID: ${app.jobId}
                        </div>
                    </div>
                    
                    <div class="resume-section">
                        <div class="resume-label">📄 Resume / Cover Letter</div>
                        <div class="resume-content">${app.resume}</div>
                    </div>
                    
                    <div class="action-buttons">
                        <button class="btn btn-accept" onclick="acceptApplication(${app.appId})">✓ Accept</button>
                        <button class="btn btn-reject" onclick="deleteApplication(${app.appId})">✗ Delete</button>
                    </div>
                `;
                container.appendChild(appCard);
            });
        }

        function loadContacts() {
            const container = document.getElementById('contactsContainer');
            const contacts = JSON.parse(localStorage.getItem('contactMessages') || '[]');
            
            console.log('Found ' + contacts.length + ' contact messages in storage');
            
            container.innerHTML = '';
            
            if (contacts.length === 0) {
                container.innerHTML = `
                    <div style="text-align:center; color:#fff; padding:50px; background: rgba(255,255,255,0.1); border-radius: 20px; grid-column: 1 / -1;">
                        <h2>💬 No Contact Messages Yet</h2>
                        <p>Contact form submissions will appear here</p>
                        <p style="margin-top: 20px;">Submit a message from the Contact page to see it here.</p>
                        <a href="contact.jsp" style="color: #ffd700; text-decoration: underline; font-size: 18px; font-weight: bold; margin-top: 15px; display: inline-block;">Go to Contact Page</a>
                    </div>
                `;
                return;
            }
            
            // Sort by date (newest first)
            contacts.sort((a, b) => b.id - a.id);
            
            contacts.forEach(contact => {
                const contactCard = document.createElement('div');
                contactCard.className = 'contact-card';
                contactCard.innerHTML = `
                    <div class="app-header">
                        <span class="app-id">#${contact.id}</span>
                        <span class="app-date">${contact.date}</span>
                    </div>
                    
                    <div class="subject-badge">${contact.subject}</div>
                    
                    <div class="applicant-info">
                        <div class="info-row">
                            <span class="info-icon">👤</span>
                            <strong>${contact.name}</strong>
                        </div>
                        <div class="info-row">
                            <span class="info-icon">📧</span>
                            ${contact.email}
                        </div>
                        ${contact.phone ? `
                        <div class="info-row">
                            <span class="info-icon">📞</span>
                            ${contact.phone}
                        </div>
                        ` : ''}
                    </div>
                    
                    <div class="resume-section">
                        <div class="resume-label">💬 Message</div>
                        <div class="resume-content">${contact.message}</div>
                    </div>
                    
                    <div class="action-buttons">
                        <button class="btn btn-accept" onclick="replyContact(${contact.id}, '${contact.email}')">📧 Reply</button>
                        <button class="btn btn-reject" onclick="deleteContact(${contact.id})">✗ Delete</button>
                    </div>
                `;
                container.appendChild(contactCard);
            });
        }

        function updateStats() {
            const applications = JSON.parse(localStorage.getItem('jobApplications') || '[]');
            const contacts = JSON.parse(localStorage.getItem('contactMessages') || '[]');
            
            document.getElementById('totalApps').textContent = applications.length;
            document.getElementById('totalContacts').textContent = contacts.length;
            document.getElementById('appCount').textContent = applications.length;
            document.getElementById('contactCount').textContent = contacts.length;
        }

        function acceptApplication(appId) {
            alert('✓ Application #' + appId + ' has been accepted!\n\nNext steps:\n- Send acceptance email to candidate\n- Schedule interview\n- Update application status');
        }

        function deleteApplication(appId) {
            if (confirm('Are you sure you want to delete this application?')) {
                let applications = JSON.parse(localStorage.getItem('jobApplications') || '[]');
                applications = applications.filter(app => app.appId !== appId);
                localStorage.setItem('jobApplications', JSON.stringify(applications));
                loadApplications();
                updateStats();
                alert('✓ Application deleted successfully!');
            }
        }

        function replyContact(contactId, email) {
            const subject = 'Re: Your message to JobReady';
            const mailtoLink = 'mailto:' + email + '?subject=' + encodeURIComponent(subject);
            window.location.href = mailtoLink;
        }

        function deleteContact(contactId) {
            if (confirm('Are you sure you want to delete this contact message?')) {
                let contacts = JSON.parse(localStorage.getItem('contactMessages') || '[]');
                contacts = contacts.filter(contact => contact.id !== contactId);
                localStorage.setItem('contactMessages', JSON.stringify(contacts));
                loadContacts();
                updateStats();
                alert('✓ Contact message deleted successfully!');
            }
        }
    </script>
</body>
</html>
