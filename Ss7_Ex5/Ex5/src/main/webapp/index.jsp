<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Siêu Combo Restaurant</title>
    <meta charset="UTF-8">
    <style>
        body { font-family: Arial, sans-serif; margin: 20px; text-align: center; }
        .container { max-width: 600px; margin: 0 auto; }
        .title { color: #333; margin-bottom: 30px; }
        .btn { background-color: #4CAF50; color: white; padding: 15px 30px; text-decoration: none; border-radius: 4px; font-size: 18px; }
        .btn:hover { background-color: #45a049; }
    </style>
</head>
<body>
    <div class="container">
        <h1 class="title">Restaurant Siêu Combo System</h1>
        <a href="${pageContext.request.contextPath}/combo" class="btn">Tao Siêu Combo</a>
    </div>
</body>
</html>