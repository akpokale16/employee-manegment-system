<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Record Attendance</title>
<style>
    body {
        font-family: 'Arial', sans-serif;
        background-color: #f4f4f9;
        color: #333;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        margin: 0;
    }
    .container {
        background: #fff;
        padding: 2rem;
        border-radius: 10px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        max-width: 400px;
        width: 100%;
    }
    h2 {
        color: #4CAF50;
        margin-bottom: 1.5rem;
        text-align: center;
    }
    label {
        display: block;
        margin: 0.5rem 0 0.2rem;
    }
    input[type="text"],
    input[type="date"],
    input[type="time"],
    input[type="submit"] {
        width: calc(100% - 1rem);
        padding: 0.5rem;
        margin-bottom: 1rem;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
    }
    input[type="submit"] {
        background-color: #4CAF50;
        color: white;
        border: none;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }
    input[type="submit"]:hover {
        background-color: #45a049;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>Record Attendance</h2>
        <form method="post" action="recordAttendance">
            <label for="did"> ID:</label>
            <input type="text" id="id" name="did" required><br>
            <label for="date">Date:</label>
            <input type="date" id="date" name="date" required><br>
            <label for="inTime">In Time:(HH:MM:SS)</label>
            <input type="text" id="inTime" name="inTime" pattern="([01]?[0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]" required><br>
            <label for="outTime">Out Time:</label>
            <input type="text" id="outTime" name="outTime" pattern="([01]?[0-9]|2[0-3]):[0-5][0-9]:[0-5][0-9]" required><br>
            <label for="status">Status:</label>
            <input type="text" id="status" name="status" required><br>
            <input type="submit" value="attendanceSuccess.jsp">
        </form>
    </div>
</body>
</html>
