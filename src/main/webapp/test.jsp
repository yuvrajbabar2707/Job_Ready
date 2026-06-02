<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>JSP Test Page</title>
</head>
<body>
    <h1>JSP Test Page</h1>
    <p>Current Time: <%= new java.util.Date() %></p>
    <p>Java Version: <%= System.getProperty("java.version") %></p>
    <p>Server Info: <%= application.getServerInfo() %></p>
</body>
</html>
