<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Calendar"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Información del Estudiante</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 40px;
                background-color: #f5f5f5;
            }
            .container {
                max-width: 600px;
                margin: 0 auto;
                background-color: white;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
            }
            h1 {
                color: #333;
                text-align: center;
                border-bottom: 2px solid #4CAF50;
                padding-bottom: 10px;
            }
            .info-card {
                background-color: #f9f9f9;
                padding: 20px;
                border-radius: 8px;
                margin-top: 20px;
            }
            .info-item {
                margin: 15px 0;
                padding: 10px;
                background-color: white;
                border-radius: 5px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            }
            .label {
                font-weight: bold;
                color: #4CAF50;
                display: inline-block;
                width: 150px;
            }
            .value {
                color: #333;
            }
            .greeting {
                font-size: 24px;
                color: #4CAF50;
                text-align: center;
                margin: 20px 0;
                padding: 15px;
                background-color: #e8f5e9;
                border-radius: 8px;
            }
            .back-button {
                display: block;
                text-align: center;
                margin-top: 30px;
            }
            .back-button a {
                background-color: #4CAF50;
                color: white;
                padding: 10px 20px;
                text-decoration: none;
                border-radius: 4px;
                transition: background-color 0.3s;
            }
            .back-button a:hover {
                background-color: #45a049;
            }
        </style>
    </head>
    <body>
        <jsp:useBean id="student" class="com.studentapp.beans.StudentBean" scope="session" />
        <jsp:setProperty name="student" property="name" param="name" />
        <jsp:setProperty name="student" property="birthDate" param="birthDate" />
        
        <jsp:useBean id="clock" class="java.util.Date" scope="page" />
        
        <div class="container">
            <h1>Información del Estudiante</h1>
            
            <div class="greeting">
                <c:set var="currentHour">
                    <%= Calendar.getInstance().get(Calendar.HOUR_OF_DAY) %>
                </c:set>
                
                <c:choose>
                    <c:when test="${currentHour >= 6 && currentHour < 12}">
                        🌅 Buenos días
                    </c:when>
                    <c:when test="${currentHour >= 12 && currentHour < 19}">
                        ☀️ Buenas tardes
                    </c:when>
                    <c:otherwise>
                        🌙 Buenas noches
                    </c:otherwise>
                </c:choose>
                , <jsp:getProperty name="student" property="name" />!
            </div>
            
            <div class="info-card">
                <div class="info-item">
                    <span class="label">Nombre:</span>
                    <span class="value"><jsp:getProperty name="student" property="name" /></span>
                </div>
                
                <div class="info-item">
                    <span class="label">Fecha de Nacimiento:</span>
                    <span class="value"><jsp:getProperty name="student" property="birthDate" /></span>
                </div>
                
                <div class="info-item">
                    <span class="label">Edad:</span>
                    <span class="value"><%= student.calculateAge() %> años</span>
                </div>
                
                <div class="info-item">
                    <span class="label">Hora del sistema:</span>
                    <span class="value"><%= new java.text.SimpleDateFormat("HH:mm:ss").format(clock) %></span>
                </div>
            </div>
            
            <div class="back-button">
                <a href="index.jsp">← Volver al registro</a>
            </div>
        </div>
    </body>
</html>