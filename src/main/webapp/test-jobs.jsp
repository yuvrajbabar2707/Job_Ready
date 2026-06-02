<!DOCTYPE html>
<html>
<head>
    <title>Test Jobs Display</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }
        .job-card {
            background: white;
            padding: 20px;
            margin: 20px auto;
            max-width: 600px;
            border-radius: 15px;
        }
        .job-info-box {
            background: linear-gradient(135deg, #667eea, #764ba2);
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            color: white;
        }
        .apply-btn {
            width: 100%;
            padding: 15px;
            background: #27ae60;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <h1 style="color: white; text-align: center;">Test - Job Cards with Info Box</h1>
    
    <div class="job-card">
        <h3>Software Engineer</h3>
        <p>Develop and maintain web applications using Java and Spring Boot.</p>
        
        <div class="job-info-box">
            <h4 style="margin: 0 0 8px 0; font-size: 18px;">Applying for:</h4>
            <div style="font-size: 16px; margin-bottom: 5px;"><strong>Software Engineer</strong></div>
            <div style="font-size: 14px; opacity: 0.9;">Tech Corp | Bangalore</div>
        </div>
        
        <button class="apply-btn">Apply Now</button>
    </div>
    
    <div class="job-card">
        <h3>Data Analyst</h3>
        <p>Analyze business data and create insightful reports.</p>
        
        <div class="job-info-box">
            <h4 style="margin: 0 0 8px 0; font-size: 18px;">Applying for:</h4>
            <div style="font-size: 16px; margin-bottom: 5px;"><strong>Data Analyst</strong></div>
            <div style="font-size: 14px; opacity: 0.9;">Data Solutions Inc | Mumbai</div>
        </div>
        
        <button class="apply-btn">Apply Now</button>
    </div>
    
    <p style="color: white; text-align: center; margin-top: 40px;">
        <strong>If you can see the purple boxes above with job names, the CSS is working!</strong><br>
        <a href="jobs.jsp" style="color: yellow;">Go to Jobs Page</a>
    </p>
</body>
</html>
