<!DOCTYPE html>
<html>
<head>
    <title>Post a Job - JobReady</title>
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
            padding: 20px;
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
            border-radius: 20px;
            margin-bottom: 40px;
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
            max-width: 900px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            align-items: start;
        }

        /* Info Section */
        .info-section {
            color: #fff;
            animation: slideInLeft 0.8s ease-out;
        }

        .info-section h1 {
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 20px;
            text-shadow: 2px 2px 8px rgba(0,0,0,0.3);
        }

        .info-section h1 span {
            color: #ffd700;
        }

        .info-section p {
            font-size: 18px;
            line-height: 1.6;
            margin-bottom: 30px;
            opacity: 0.95;
        }

        .benefits {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .benefit-item {
            display: flex;
            align-items: center;
            gap: 15px;
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
            border-radius: 15px;
            backdrop-filter: blur(10px);
            transition: all 0.3s;
        }

        .benefit-item:hover {
            background: rgba(255, 255, 255, 0.2);
            transform: translateX(10px);
        }

        .benefit-icon {
            font-size: 32px;
        }

        .benefit-text h3 {
            font-size: 18px;
            margin-bottom: 5px;
        }

        .benefit-text p {
            font-size: 14px;
            opacity: 0.9;
            margin: 0;
        }

        /* Form Container */
        .form-container {
            background: #fff;
            border-radius: 25px;
            padding: 45px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            animation: slideInRight 0.8s ease-out;
        }

        .form-container h2 {
            text-align: center;
            color: #333;
            font-size: 32px;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .form-subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 35px;
            font-size: 15px;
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

        .form-group label span {
            color: #e74c3c;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 20px;
            color: #999;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 16px 20px 16px 50px;
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            font-size: 16px;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s;
        }

        .form-group textarea {
            padding: 16px 20px;
            resize: vertical;
            min-height: 120px;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .char-count {
            text-align: right;
            font-size: 12px;
            color: #999;
            margin-top: 5px;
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
            margin-top: 10px;
        }

        .submit-btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
        }

        .submit-btn:active {
            transform: translateY(-1px);
        }

        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            text-decoration: none;
            color: #667eea;
            font-weight: 600;
            transition: all 0.3s;
        }

        .back-link:hover {
            color: #764ba2;
        }

        /* Animations */
        @keyframes slideInLeft {
            from {
                opacity: 0;
                transform: translateX(-50px);
            }
            to {
                opacity: 1;
                transform: translateX(0);
            }
        }

        @keyframes slideInRight {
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

            .info-section {
                text-align: center;
            }

            .info-section h1 {
                font-size: 36px;
            }

            .benefit-item {
                justify-content: center;
            }

            .navbar {
                padding: 15px 20px;
            }

            .nav-menu {
                gap: 15px;
            }

            .form-container {
                padding: 30px;
            }
        }
    </style>
    <script>
        function updateCharCount(textarea, countId, maxLength) {
            const count = textarea.value.length;
            document.getElementById(countId).textContent = count + '/' + maxLength + ' characters';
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

    <div class="main-container">
        <!-- Info Section -->
        <div class="info-section">
            <h1>Post Your <span>Dream Job</span></h1>
            <p>Reach thousands of qualified candidates actively seeking their next opportunity. Make your job posting stand out!</p>
            
            <div class="benefits">
                <div class="benefit-item">
                    <div class="benefit-icon"></div>
                    <div class="benefit-text">
                        <h3>Targeted Reach</h3>
                        <p>Connect with skilled professionals</p>
                    </div>
                </div>
                <div class="benefit-item">
                    <div class="benefit-icon"></div>
                    <div class="benefit-text">
                        <h3>Quick & Easy</h3>
                        <p>Post jobs in under 2 minutes</p>
                    </div>
                </div>
                <div class="benefit-item">
                    <div class="benefit-icon"></div>
                    <div class="benefit-text">
                        <h3>Track Applications</h3>
                        <p>Monitor all applications in one place</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Form Section -->
        <div class="form-container">
            <h2>Create Job Posting</h2>
            <p class="form-subtitle">Fill in the details below to post your job</p>
            <form action="AddJobServlet" method="post">
                <div class="form-group">
                    <label for="title">Job Title <span>*</span></label>
                    <div class="input-wrapper">
                        <span class="input-icon">💼</span>
                        <input type="text" id="title" name="title" placeholder="e.g. Senior Software Engineer" required>
                    </div>
                </div>

                <div class="form-group">
                    <div class="input-wrapper">
                        <span class="input-icon"></span>
                        <input type="text" id="company" name="company" placeholder="e.g. Tech Corp Inc." required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="location">Location <span>*</span></label>
                    <div class="input-wrapper">
                        <span class="input-icon"></span>
                        <input type="text" id="location" name="location" placeholder="e.g. Bangalore, India" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="description">Job Description <span>*</span></label>
                    <textarea id="description" name="description" placeholder="Describe the role, responsibilities, requirements, and benefits..." required maxlength="1000" onkeyup="updateCharCount(this, 'charCount', 1000)"></textarea>
                    <div class="char-count" id="charCount">0/1000 characters</div>
                </div>

                <button type="submit" class="submit-btn">Publish Job</button>
            </form>
            
            <a href="index.jsp" class="back-link">Back to Home</a>
        </div>
    </div>
</body>
</html>
