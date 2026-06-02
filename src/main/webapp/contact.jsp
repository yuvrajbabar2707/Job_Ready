<!DOCTYPE html>
<html>
<head>
    <title>Contact Us - JobReady</title>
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
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
        }

        /* Contact Info Section */
        .contact-info {
            animation: fadeInLeft 0.8s ease-out;
        }

        .info-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 40px;
            margin-bottom: 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            transition: all 0.3s;
        }

        .info-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.25);
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 25px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 15px;
            transition: all 0.3s;
        }

        .info-item:last-child {
            margin-bottom: 0;
        }

        .info-item:hover {
            background: #e9ecef;
            transform: translateX(10px);
        }

        .info-icon {
            font-size: 40px;
            min-width: 60px;
            text-align: center;
        }

        .info-content h3 {
            font-size: 18px;
            color: #333;
            margin-bottom: 5px;
            font-weight: 700;
        }

        .info-content p {
            color: #666;
            font-size: 15px;
        }

        .info-content a {
            color: #667eea;
            text-decoration: none;
            font-weight: 600;
        }

        .info-content a:hover {
            text-decoration: underline;
        }

        /* Social Links */
        .social-links {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }

        .social-btn {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: #fff;
            text-decoration: none;
            transition: all 0.3s;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .social-btn:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.5);
        }

        /* Contact Form */
        .contact-form-container {
            background: #fff;
            border-radius: 25px;
            padding: 45px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.2);
            animation: fadeInRight 0.8s ease-out;
        }

        .contact-form-container h2 {
            font-size: 32px;
            color: #333;
            margin-bottom: 30px;
            font-weight: 700;
            text-align: center;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 10px;
            font-size: 15px;
        }

        .form-group input,
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 16px 20px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 16px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        .submit-btn {
            width: 100%;
            padding: 18px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            font-size: 18px;
            cursor: pointer;
            transition: all 0.3s;
            font-family: 'Poppins', sans-serif;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }

        /* Map Section */
        .map-section {
            grid-column: 1 / -1;
            background: #fff;
            border-radius: 25px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            margin-top: 40px;
            animation: fadeInUp 0.8s ease-out 0.4s both;
        }

        .map-section h2 {
            font-size: 32px;
            color: #333;
            margin-bottom: 25px;
            font-weight: 700;
            text-align: center;
        }

        .map-placeholder {
            width: 100%;
            height: 400px;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            border-radius: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            color: #666;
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

            .hero h1 {
                font-size: 36px;
            }

            .contact-form-container {
                padding: 30px;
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
        <h1>Get In Touch</h1>
        <p>We'd love to hear from you! Reach out with any questions or feedback.</p>
    </div>

    <!-- Main Container -->
    <div class="main-container">
        <!-- Contact Info -->
        <div class="contact-info">
            <div class="info-card">
                <div class="info-item">
                    <div class="info-icon">📍</div>
                    <div class="info-content">
                        <h3>Visit Us</h3>
                        <p>123 Tech Park, Bangalore<br>Karnataka, India - 560001</p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">📞</div>
                    <div class="info-content">
                        <h3>Call Us</h3>
                        <p><a href="tel:+911234567890">+91 123 456 7890</a><br>Mon-Fri, 9AM-6PM IST</p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">📧</div>
                    <div class="info-content">
                        <h3>Email Us</h3>
                        <p><a href="mailto:support@jobready.com">support@jobready.com</a><br><a href="mailto:careers@jobready.com">careers@jobready.com</a></p>
                    </div>
                </div>
                <div class="info-item">
                    <div class="info-icon">💬</div>
                    <div class="info-content">
                        <h3>Live Chat</h3>
                        <p>Available 24/7 for instant support</p>
                    </div>
                </div>
            </div>

            <div class="info-card">
                <h3 style="margin-bottom: 20px; color: #333;">Follow Us</h3>
                <div class="social-links">
                    <a href="#" class="social-btn" title="Facebook">📘</a>
                    <a href="#" class="social-btn" title="Twitter">🐦</a>
                    <a href="#" class="social-btn" title="LinkedIn">💼</a>
                    <a href="#" class="social-btn" title="Instagram">📷</a>
                    <a href="#" class="social-btn" title="YouTube">📺</a>
                </div>
            </div>
        </div>

        <!-- Contact Form -->
        <div class="contact-form-container">
            <h2>Send Us a Message</h2>
            <form id="contactForm" onsubmit="submitContactForm(event)">
                <div class="form-group">
                    <label for="name">Full Name *</label>
                    <input type="text" id="name" name="name" placeholder="Enter your name" required>
                </div>

                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <input type="email" id="email" name="email" placeholder="your.email@example.com" required>
                </div>

                <div class="form-group">
                    <label for="phone">Phone Number</label>
                    <input type="tel" id="phone" name="phone" placeholder="+91 1234567890">
                </div>

                <div class="form-group">
                    <label for="subject">Subject *</label>
                    <select id="subject" name="subject" required>
                        <option value="">Select a subject</option>
                        <option value="General Inquiry">General Inquiry</option>
                        <option value="Technical Support">Technical Support</option>
                        <option value="Job Posting Help">Job Posting Help</option>
                        <option value="Account Issues">Account Issues</option>
                        <option value="Feedback">Feedback</option>
                        <option value="Other">Other</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="message">Message *</label>
                    <textarea id="message" name="message" placeholder="Tell us how we can help you..." required></textarea>
                </div>

                <button type="submit" class="submit-btn">📤 Send Message</button>
            </form>
        </div>

        <!-- Map Section -->
        <div class="map-section">
            <h2>📍 Find Us Here</h2>
            <div class="map-placeholder">
                🗺️ Interactive Map - Bangalore Tech Park
            </div>
        </div>
    </div>

    <script>
        function submitContactForm(event) {
            event.preventDefault();
            
            // Get form values
            const name = document.getElementById('name').value;
            const email = document.getElementById('email').value;
            const phone = document.getElementById('phone').value;
            const subject = document.getElementById('subject').value;
            const message = document.getElementById('message').value;
            
            // Get existing contact messages from localStorage
            let contacts = JSON.parse(localStorage.getItem('contactMessages') || '[]');
            
            // Generate unique ID
            const contactId = contacts.length > 0 ? Math.max(...contacts.map(c => c.id)) + 1 : 1;
            
            // Create contact object
            const contactData = {
                id: contactId,
                name: name,
                email: email,
                phone: phone,
                subject: subject,
                message: message,
                date: new Date().toLocaleDateString('en-US', { 
                    year: 'numeric', 
                    month: 'short', 
                    day: 'numeric',
                    hour: '2-digit',
                    minute: '2-digit'
                })
            };
            
            // Add to contacts array
            contacts.push(contactData);
            
            // Save to localStorage
            localStorage.setItem('contactMessages', JSON.stringify(contacts));
            
            // Show success message
            alert('✓ Message Sent Successfully!\n\nThank you for contacting us, ' + name + '!\n\nWe have received your message and will get back to you soon.\n\nYou can view all messages in the Admin Dashboard.');
            
            // Reset form
            document.getElementById('contactForm').reset();
            
            // Optional: Redirect to admin dashboard
            // window.location.href = 'admin.jsp';
        }
    </script>
</body>
</html>
