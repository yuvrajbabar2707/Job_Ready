<!DOCTYPE html>
<html>
<head>
    <title>Post a Job</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;600&display=swap');

        /* Body and background */
        body {
            margin: 0;
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #4b6cb7, #182848, #00c6ff);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            color: #fff;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* Container styling */
        .container {
            background-color: rgba(255, 255, 255, 0.95);
            color: #333;
            border-radius: 12px;
            padding: 40px;
            max-width: 600px;
            width: 90%;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .container:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 35px rgba(0,0,0,0.4);
        }

        h2 {
            text-align: center;
            color: #0073b1;
            margin-bottom: 30px;
            font-size: 32px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Form styles */
        form {
            display: flex;
            flex-direction: column;
        }

        label {
            font-weight: 600;
            margin-bottom: 5px;
        }

        input[type="text"], textarea {
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s ease;
            width: 100%;
        }

        input[type="text"]:focus, textarea:focus {
            border-color: #0073b1;
            box-shadow: 0 0 12px rgba(0,115,177,0.3);
            outline: none;
        }

        textarea {
            resize: vertical;
        }

        /* Gradient Button with hover effect */
        .btn {
            background: linear-gradient(90deg, #646cff, #00c6ff);
            border: none;
            padding: 14px 0;
            font-size: 16px;
            font-weight: 600;
            color: #fff;
            border-radius: 8px;
            cursor: pointer;
            transition: transform 0.2s, box-shadow 0.3s, background 0.3s;
        }

        .btn:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.3);
            background: linear-gradient(90deg, #00c6ff, #646cff);
        }

        /* Back link */
        .back-link {
            display: block;
            text-align: center;
            margin-top: 25px;
            text-decoration: none;
            color: #0073b1;
            font-weight: bold;
            transition: color 0.3s, text-decoration 0.3s;
        }

        .back-link:hover {
            color: #005582;
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .container {
                padding: 25px;
            }
            h2 {
                font-size: 26px;
            }
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Post a Job</h2>
        <form action="AddJobServlet" method="post">
            <label for="title">Job Title:</label>
            <input type="text" id="title" name="title" required>

            <label for="description">Description:</label>
            <textarea id="description" name="description" rows="6" required></textarea>

            <label for="company">Company:</label>
            <input type="text" id="company" name="company">

            <label for="location">Location:</label>
            <input type="text" id="location" name="location">

            <button type="submit" class="btn">Post Job</button>
        </form>
        <a href="index.jsp" class="back-link">Back to Home</a>
    </div>
</body>
</html>
