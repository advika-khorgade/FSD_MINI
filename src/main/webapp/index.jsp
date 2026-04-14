<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Login | Smart Exam Portal</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">

<style>

/* FULL BACKGROUND WITH IMAGE + ANIMATION */
body {
    margin:0;
    height:100vh;
    overflow:hidden;
    font-family: 'Segoe UI', sans-serif;
    display:flex;
    justify-content:center;
    align-items:center;

    background:
        linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.7)),
        url('https://images.unsplash.com/photo-1523240795612-9a054b0db644');

    background-size: cover;
    background-position: center;
}

/* ANIMATED COLOR OVERLAY */
body::after {
    content:"";
    position:absolute;
    width:100%;
    height:100%;
    background: linear-gradient(-45deg, #4facfe, #00f2fe, #a18cd1, #fbc2eb);
    background-size:400% 400%;
    animation: gradientBG 10s ease infinite;
    opacity:0.3;
    z-index:-1;
}

@keyframes gradientBG {
    0% {background-position:0% 50%;}
    50% {background-position:100% 50%;}
    100% {background-position:0% 50%;}
}

/* FLOATING EDUCATION ICONS */
.icon {
    position:absolute;
    font-size:40px;
    opacity:0.15;
    animation: float 6s infinite ease-in-out;
}

@keyframes float {
    0% {transform:translateY(0px);}
    50% {transform:translateY(-30px);}
    100% {transform:translateY(0px);}
}

/* LOGIN CARD */
.login-card {
    width:380px;
    padding:35px;
    border-radius:20px;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(15px);
    box-shadow: 0 8px 32px rgba(0,0,0,0.3);
    text-align:center;
    color:white;
    animation: fadeIn 1s ease;
}

@keyframes fadeIn {
    from {opacity:0; transform:translateY(-20px);}
    to {opacity:1;}
}

.login-card h2 {
    margin-bottom:20px;
    font-weight:bold;
}

/* INPUT STYLE */
.form-control {
    background: rgba(255,255,255,0.2);
    border:none;
    color:white;
}

.form-control::placeholder {
    color:#eee;
}

/* BUTTON */
.btn-login {
    background:#fff;
    color:#333;
    font-weight:bold;
    transition:0.3s;
}

.btn-login:hover {
    transform:scale(1.05);
    background:#f1f1f1;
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

<!-- FLOATING ICONS -->
<i class="bi bi-book icon" style="top:10%; left:15%;"></i>
<i class="bi bi-mortarboard icon" style="top:20%; right:10%;"></i>
<i class="bi bi-pencil-square icon" style="bottom:15%; left:10%;"></i>
<i class="bi bi-lightbulb icon" style="bottom:20%; right:15%;"></i>

<div class="login-card">

    <h2>Smart Exam Portal</h2>
    <p>Login to continue</p>

    <form action="LoginServlet" method="post">

        <input class="form-control mb-3" name="username" placeholder="Username" required>

        <input class="form-control mb-3" type="password" name="password" placeholder="Password" required>

        <button class="btn btn-login w-100 mb-2">Login</button>

    </form>

    <p>
        New user? <a href="jsp/register.jsp">Create account</a>
    </p>

</div>

</body>
</html>