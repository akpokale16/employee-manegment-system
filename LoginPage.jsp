<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Employee Salary Management System</title>
    <style>
        body{
            background-image: url("https://image-service.usw2.wp-prod-us.cultureamp-cdn.com/_gvXZZBDj5rCeO9CAaGBHnW85EA=/1440x0/cultureampcom/production/f97/2ce/191/f972ce19100ad1e301d32f09/blog-types-of-employee-surveys.png");
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
        }
        .heading{
            text-align: left;
            margin-top: 50px;
            margin-bottom: 50px;
            color: #514132;
        }
        .heading h1, .heading h2{
            font-style: italic;
            margin: 5px 0;
        }
        .admin, .employee{
            text-align: left;
            margin-bottom: 50px;
        }
        .admin img, .employee img{
            max-width: 150px;
            height: auto;
            border-radius: 50%;
            margin-bottom: 20px;
            box-shadow: 0px 0px 20px rgba(255, 255, 255, 0.4);
        }
        .admin a, .employee a{
            background-color: #eacfb6;
            color: black;
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            font-size: 20px;
            font-weight: bold;
            cursor: pointer;
            box-shadow: 0px 0px 20px rgba(255, 255, 255, 0.4);
            text-decoration: none;
        }
        .admin a:hover, .employee a:hover{
            background-color: #d9c19c;
        }
    </style>
</head>
<body>
    <div class="heading">
        <h1>WELCOME</h1>
        <h2>TO</h2>
        <h1>Employee Salary Management System</h1>
    </div>
    <div class="admin">
        <img src="https://myiacs.com/images/admin.jpg" alt="">
        <br>
        <a href="AdminLoginPage.jsp">Admin Login</a>
    </div>
    <div class="employee">
        <img src="https://play-lh.googleusercontent.com/RvwSTOID8HN12_1nRCT5JlvHrcxXJGkep3CBWgjvY1A1ZaRQpe7FNNrs_LHIHRslPg" alt="">
        <br>
        <a href="EmployeeLogin.jsp">Employee Login</a>
    </div>
</body>
</html>
