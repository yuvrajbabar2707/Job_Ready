<!DOCTYPE html>
<html>
<head>
    <title>Error - JobReady</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 20px;
        }
        
        .error-container {
            text-align: center;
            background: rgba(255, 255, 255, 0.95);
            color: #333;
            border-radius: 25px;
            padding: 60px 50px;
            max-width: 650px;
            width: 100%;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            animation: bounceIn 0.8s ease-out;
        }
        
        .error-icon {
            font-size: 120px;
            margin-bottom: 20px;
            animation: shake 0.5s ease-in-out;
        }
        
        .error-container h1 {
            font-size: 80px;
            margin: 0 0 20px 0;
            background: linear-gradient(135deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            font-weight: 700;
        }
        
        .error-container h2 {
            font-size: 32px;
            margin: 20px 0;
            color: #333;
            font-weight: 700;
        }
        
        .error-container p {
            font-size: 18px;
            margin: 20px 0;
            color: #666;
            line-height: 1.6;
        }
        
        .error-code {
            display: inline-block;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            padding: 10px 25px;
            border-radius: 20px;
            font-weight: 600;
            margin: 20px 0;
        }
        
        .back-link {
            display: inline-block;
            margin-top: 30px;
            padding: 16px 45px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            border-radius: 50px;
            font-weight: 600;
            font-size: 16px;
            transition: all 0.3s;
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
        }
        
        .back-link:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 30px rgba(102, 126, 234, 0.6);
        }

        @keyframes bounceIn {
            0% {
                opacity: 0;
                transform: scale(0.3);
            }
            50% {
                opacity: 1;
                transform: scale(1.05);
            }
            70% {
                transform: scale(0.9);
            }
            100% {
                transform: scale(1);
            }
        }

        @keyframes shake {
            0%, 100% { transform: rotate(0deg); }
            25% { transform: rotate(-10deg); }
            75% { transform: rotate(10deg); }
        }

        @media (max-width: 768px) {
            .error-container {
                padding: 40px 30px;
            }

            .error-icon {
                font-size: 80px;
            }

            .error-container h1 {
                font-size: 60px;
            }

            .error-container h2 {
                font-size: 24px;
            }

            .error-container p {
                font-size: 16px;
            }
        }
    </style>
</head>
<body>
    <div class="error-container">
        <div class="error-icon">!</div>
        <h1>Oops!</h1>
        <h2>Something Went Wrong</h2>
        <p>We're sorry, but the page you're looking for cannot be found or an error occurred while processing your request.</p>
        <div class="error-code">
            Error Code: <%= request.getAttribute("javax.servlet.error.status_code") != null ? request.getAttribute("javax.servlet.error.status_code") : "Unknown" %>
        </div>
        <br>
        <a href="index.jsp" class="back-link">⬅ Back to Home</a>
    </div>
</body>
</html>
