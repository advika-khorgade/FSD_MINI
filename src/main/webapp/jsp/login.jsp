<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* FULL BACKGROUND IMAGE */
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial;

    background: 
        linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
        url('https://images.unsplash.com/photo-1524995997946-a1c2e315a42f');

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
}

/* GLASS LOGIN CARD */
.login-box {
    width:350px;
    padding:30px;

    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(15px);

    border-radius:15px;
    box-shadow:0 10px 30px rgba(0,0,0,0.5);

    color:white;
    text-align:center;
}

/* INPUTS */
.form-control {
    background: rgba(255,255,255,0.9);
    border:none;
}

/* BUTTON */
.btn-primary {
    background:#ff7a18;
    border:none;
}

.btn-primary:hover {
    background:#ff5500;
}

/* TITLE */
h3 {
    margin-bottom:20px;
}

/* LINK */
a {
    color:#ffd369;
    text-decoration:none;
}

a:hover {
    text-decoration:underline;
}

</style>

</head>

<body>

<div class="login-box">

<h3>Login</h3>

<form action="LoginServlet" method="post">

<input type="text" name="username" class="form-control mb-3" placeholder="Enter Username" required>

<input type="password" name="password" class="form-control mb-3" placeholder="Enter Password" required>

<button class="btn btn-primary w-100">Login</button>

</form>

<br>

<p>Don't have an account? <a href="register.jsp">Register</a></p>

</div>

</body>
</html>