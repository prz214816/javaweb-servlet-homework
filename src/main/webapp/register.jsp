<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>New User Registration!</title>
    <!-- 引入 JQuery CDN，不用本地下载 -->
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <style>
        .container {width: 400px; margin: 50px auto;}
        .item {margin: 10px 0;}
        .error {color: red; font-size: 12px;}
        input {width: 300px; height: 30px;}
    </style>
</head>
<body>
<div class="container">
    <h2>New User Registration!</h2>
    <form id="registerForm" method="post" action="">
        <div class="item">
            用户名：<input type="text" name="username" id="username"><br>
            <span class="error" id="userError"></span>
        </div>
        <div class="item">
            密码：<input type="password" name="password" id="password"><br>
            <span class="error" id="pwdError"></span>
        </div>
        <div class="item">
            邮箱：<input type="text" name="email" id="email"><br>
            <span class="error" id="emailError"></span>
        </div>
        <div class="item">
            性别：<input type="radio" name="gender" value="male" checked>Male
            <input type="radio" name="gender" value="female">Female
        </div>
        <div class="item">
            出生日期(yyyy-mm-dd)：<input type="text" name="birthdate" id="birthdate"><br>
            <span class="error" id="birthError"></span>
        </div>
        <div class="item">
            <input type="submit" value="Register" style="width: 100px;">
        </div>
    </form>
</div>

<!-- JS 验证逻辑 -->
<script>
    $(function() {
        $("#registerForm").submit(function(e) {
            let flag = true;
            $(".error").text("");

            let username = $("#username").val().trim();
            if (username === "") {
                $("#userError").text("用户名不能为空！");
                flag = false;
            }

            let password = $("#password").val().trim();
            if (password === "") {
                $("#pwdError").text("密码不能为空！");
                flag = false;
            } else if (password.length < 8) {
                $("#pwdError").text("密码至少8位！");
                flag = false;
            }

            let email = $("#email").val().trim();
            let emailReg = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (email === "") {
                $("#emailError").text("邮箱不能为空！");
                flag = false;
            } else if (!emailReg.test(email)) {
                $("#emailError").text("邮箱格式错误！");
                flag = false;
            }

            let birthdate = $("#birthdate").val().trim();
            let birthReg = /^\d{4}-\d{2}-\d{2}$/;
            if (birthdate === "") {
                $("#birthError").text("出生日期不能为空！");
                flag = false;
            } else if (!birthReg.test(birthdate)) {
                $("#birthError").text("格式应为yyyy-mm-dd！");
                flag = false;
            }

            if (!flag) e.preventDefault();
        });
    });
</script>
</body>
</html>