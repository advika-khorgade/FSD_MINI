<!DOCTYPE html>
<html>
<head>
<title>Register</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

/* Animated education background */
body {
    margin:0;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    font-family: Arial;
    overflow:hidden;

    background: url("https://images.unsplash.com/photo-1523240795612-9a054b0db644");
    background-size:cover;
    background-position:center;
    animation: zoom 20s infinite alternate;
}

/* zoom animation */
@keyframes zoom {
    from {transform: scale(1);}
    to {transform: scale(1.1);}
}

/* dark overlay */
body::before {
    content:"";
    position:absolute;
    top:0; left:0;
    width:100%;
    height:100%;
    background: rgba(0,0,0,0.55);
}

/* card */
.card-box {
    position:relative;
    width:350px;
    padding:30px;
    border-radius:15px;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    box-shadow:0 0 20px rgba(0,0,0,0.3);
    text-align:center;
    color:white;
    z-index:1;
}

/* inputs */
.form-control {
    margin-bottom:15px;
}

/* button */
.btn-custom {
    background:#28a745;
    color:white;
    width:100%;
}

.btn-custom:hover {
    background:#218838;
}

a {
    color:white;
}

</style>
</head>

<body>

<div class="card-box">

    <h3>Register</h3>

    <form action="../RegisterServlet" method="post">

        <input class="form-control" name="username" placeholder="Username" required>

        <input class="form-control" type="password" name="password" placeholder="Password" required>

        <button class="btn btn-custom">Register</button>

    </form>

    <br>

    <a href="../index.jsp">Back to Login</a>

</div>

</body>
</html>