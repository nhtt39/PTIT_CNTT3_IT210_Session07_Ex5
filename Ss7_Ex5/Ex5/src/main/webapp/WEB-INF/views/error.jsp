<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Lao System</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .error-container { background-color: #ffebee; border: 1px solid #f44336; padding: 20px; border-radius: 5px; }
        .error-title { color: #d32f2f; font-size: 24px; font-weight: bold; margin-bottom: 10px; }
        .error-message { color: #d32f2f; margin-bottom: 20px; }
        .error-type { background-color: #ffcdd2; padding: 5px 10px; border-radius: 3px; font-size: 12px; }
        .btn { background-color: #4CAF50; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; }
        .btn:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <div class="error-container">
            <div class="error-title">Lao System!</div>
            
            <c:if test="${not empty errorMessage}">
                <div class="error-message">${errorMessage}</div>
            </c:if>
            
            <c:if test="${not empty errorType}">
                <div class="error-type">Error Type: ${errorType}</div>
            </c:if>
        </div>
        
        <br>
        <a href="${pageContext.request.contextPath}/combo" class="btn">Quay lai Form Combo</a>
    </div>
</body>
</html>
