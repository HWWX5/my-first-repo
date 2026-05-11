<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>首页</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; margin-top: 100px; }
        h1 { color: #333; }
        a { display: inline-block; margin: 20px; padding: 10px 20px; background: #007bff; color: white; text-decoration: none; border-radius: 5px; }
        a:hover { background: #0056b3; }
    </style>
</head>
<body>
    <h1>欢迎来到用户管理系统</h1>
    <p>请选择操作：</p>
    <a href="${pageContext.request.contextPath}/toRegister">去注册</a>
    <a href="${pageContext.request.contextPath}/toLogin">去登录</a>
</body>
</html>
