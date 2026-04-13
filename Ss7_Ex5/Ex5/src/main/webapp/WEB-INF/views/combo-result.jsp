<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Combo Result</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .success { color: green; font-weight: bold; margin-bottom: 20px; }
        .combo-info { background-color: #f9f9f9; padding: 15px; border-radius: 5px; margin: 10px 0; }
        .combo-name { font-size: 18px; font-weight: bold; color: #333; }
        .combo-items { margin: 10px 0; }
        .combo-banner { margin: 10px 0; }
        .btn { background-color: #4CAF50; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; }
        .btn:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Combo Tao Thành Công!</h1>
        
        <c:if test="${not empty success}">
            <div class="success">${success}</div>
        </c:if>

        <c:if test="${not empty combo}">
            <div class="combo-info">
                <div class="combo-name">Tên Combo: ${combo.name}</div>
                <div class="combo-items">
                    <strong>Các món:</strong>
                    <c:forEach var="item" items="${combo.itemList}" varStatus="status">
                        ${item}<c:if test="${not status.last}">, </c:if>
                    </c:forEach>
                </div>
                <c:if test="${not empty combo.bannerPath}">
                    <div class="combo-banner">
                        <strong>Banner:</strong> ${combo.bannerPath}
                    </div>
                </c:if>
            </div>
        </c:if>

        <br>
        <a href="${pageContext.request.contextPath}/combo" class="btn">Tao Combo Khác</a>
    </div>
</body>
</html>
