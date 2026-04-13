<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Siêu Combo Form</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; }
        .container { max-width: 800px; margin: 0 auto; }
        .form-group { margin: 15px 0; }
        .checkbox-group { display: grid; grid-template-columns: repeat(2, 1fr); gap: 10px; }
        .checkbox-item { padding: 5px; }
        .error { color: red; font-weight: bold; }
        .success { color: green; font-weight: bold; }
        .submit-btn { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
        .submit-btn:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Tao Siêu Combo</h1>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>
        
        <c:if test="${not empty success}">
            <div class="success">${success}</div>
        </c:if>

        <form action="${pageContext.request.contextPath}/combo/create" method="post" enctype="multipart/form-data">
            <div class="form-group">
                <label for="comboName">Tên Combo:</label>
                <input type="text" id="comboName" name="comboName" required>
            </div>

            <div class="form-group">
                <label>Chon món (ít nhât 2 món):</label>
                <div class="checkbox-group">
                    <c:forEach var="item" items="${menuItems}">
                        <div class="checkbox-item">
                            <input type="checkbox" id="item_${item}" name="items" value="${item}">
                            <label for="item_${item}">${item}</label>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <div class="form-group">
                <label for="banner">Banner (tôi da 10MB):</label>
                <input type="file" id="banner" name="banner" accept="image/*">
            </div>

            <button type="submit" class="submit-btn">Tao Combo</button>
        </form>
    </div>
</body>
</html>
