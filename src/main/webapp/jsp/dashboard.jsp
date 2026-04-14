<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<%
if(session.getAttribute("user")==null){
    response.sendRedirect("../index.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Dashboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>

/* BODY */
body {
    margin:0;
    font-family: 'Segoe UI', sans-serif;
    color:white;
    background: linear-gradient(135deg, #1d2671, #c33764);
    min-height:100vh;
    overflow-x:hidden;
}

/* FLOATING ICON BACKGROUND */
body::before {
    content:"";
    position:fixed;
    width:200%;
    height:200%;
    background:
        url('https://img.icons8.com/ios-filled/50/ffffff/book.png'),
        url('https://img.icons8.com/ios-filled/50/ffffff/laptop.png'),
        url('https://img.icons8.com/ios-filled/50/ffffff/graduation-cap.png'),
        url('https://img.icons8.com/ios-filled/50/ffffff/brain.png');
    background-repeat:repeat;
    opacity:0.05;
    animation: floatBg 50s linear infinite;
    z-index:-1;
}

@keyframes floatBg {
    0% { transform: translateY(0); }
    100% { transform: translateY(-600px); }
}

/* NAVBAR */
.navbar {
    background: rgba(0,0,0,0.8);
}

/* GLASS */
.glass {
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(15px);
    border-radius:15px;
    padding:25px;
}

/* NAV PILLS */
.nav-pills .nav-link {
    color:white;
    border-radius:20px;
    margin:5px;
    padding:10px 20px;
    transition:0.3s;
}

.nav-pills .nav-link.active {
    background:white;
    color:black;
    font-weight:bold;
}

/* EXAM CARDS */
.exam-card {
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    border-radius:20px;
    padding:30px;
    text-align:center;
    cursor:pointer;
    transition:0.3s;
    height:100%;
}

.exam-card:hover {
    transform: translateY(-10px) scale(1.05);
    box-shadow:0 15px 30px rgba(0,0,0,0.4);
}

.exam-icon {
    font-size:45px;
    margin-bottom:10px;
}

/* COURSE CARDS */
.course-card {
    background:white;
    color:black;
    border-radius:15px;
    padding:20px;
    transition:0.3s;
    cursor:pointer;
    height:100%;
}

.course-card:hover {
    transform:scale(1.07);
    box-shadow:0 10px 25px rgba(0,0,0,0.3);
}

/* CHART BOX */
.chart-box {
    background:white;
    padding:20px;
    border-radius:15px;
}

/* POPUP */
.popup {
    display:none;
    position:fixed;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.8);
    top:0;
    left:0;
    justify-content:center;
    align-items:center;
}

.popup-box {
    background:white;
    color:black;
    padding:30px;
    border-radius:20px;
    width:350px;
    text-align:center;
}

</style>

</head>

<body>

<!-- NAVBAR -->
<nav class="navbar navbar-dark px-3">
    <span class="navbar-brand fw-bold">Online Exam Portal</span>
    <a href="../LogoutServlet" class="btn btn-danger btn-sm">Logout</a>
</nav>

<div class="container mt-4">

<h2 class="text-center fw-bold">
Welcome, <%=session.getAttribute("user")%>
</h2>

<!-- NAV -->
<ul class="nav nav-pills justify-content-center mt-4">

<li class="nav-item">
<button class="nav-link active" data-bs-toggle="pill" data-bs-target="#exam">Exams</button>
</li>

<li class="nav-item">
<button class="nav-link" data-bs-toggle="pill" data-bs-target="#profile">Profile</button>
</li>

<li class="nav-item">
<button class="nav-link" data-bs-toggle="pill" data-bs-target="#courses">Courses</button>
</li>

</ul>

<!-- CONTENT -->
<div class="tab-content mt-4">

<!-- EXAMS -->
<div class="tab-pane fade show active" id="exam">

<div class="row g-4">

<div class="col-md-4">
<div class="exam-card" onclick="openPopup('Java','Core Java and OOP','exam.jsp?subject=java')">
<div class="exam-icon"><i class="bi bi-cup-hot-fill"></i></div>
<h4>Java</h4>
<p>Object oriented programming and collections</p>
</div>
</div>

<div class="col-md-4">
<div class="exam-card" onclick="openPopup('DBMS','SQL and normalization','exam.jsp?subject=dbms')">
<div class="exam-icon"><i class="bi bi-database-fill"></i></div>
<h4>DBMS</h4>
<p>Database queries and transactions</p>
</div>
</div>

<div class="col-md-4">
<div class="exam-card" onclick="openPopup('Full Stack','Frontend and backend','exam.jsp?subject=fsd')">
<div class="exam-icon"><i class="bi bi-globe"></i></div>
<h4>Full Stack</h4>
<p>Web development basics</p>
</div>
</div>

</div>

</div>

<!-- PROFILE -->
<div class="tab-pane fade" id="profile">

<div class="glass text-center">

<h3><%=session.getAttribute("user")%></h3>

<br>

<a href="history.jsp" class="btn btn-info">History</a>
<a href="leaderboard.jsp" class="btn btn-warning">Leaderboard</a>

</div>

</div>

<!-- COURSES -->
<div class="tab-pane fade" id="courses">

<div class="row g-4">

<div class="col-md-4">
<a href="https://nptel.ac.in/courses/106105191" target="_blank">
<div class="course-card">
<h5>Java Programming</h5>
<p>Learn core Java and OOP concepts</p>
</div>
</a>
</div>

<div class="col-md-4">
<a href="https://nptel.ac.in/courses/106106093" target="_blank">
<div class="course-card">
<h5>Database Management</h5>
<p>Master SQL and DBMS concepts</p>
</div>
</a>
</div>

<div class="col-md-4">
<a href="https://nptel.ac.in/courses/106105084" target="_blank">
<div class="course-card">
<h5>Full Stack Development</h5>
<p>Frontend and backend development</p>
</div>
</a>
</div>

</div>

<br>

<div class="chart-box mt-4">
<canvas id="chart"></canvas>
</div>

</div>

</div>

</div>

<!-- POPUP -->
<div class="popup" id="popup">
<div class="popup-box">
<h3 id="title"></h3>
<p id="desc"></p>

<ul style="text-align:left">
<li>1 minute per question</li>
<li>No tab switching</li>
<li>Auto submit</li>
</ul>

<button class="btn btn-success" id="startBtn">Start</button>
<button class="btn btn-danger" onclick="closePopup()">Cancel</button>
</div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<script>

/* POPUP */
let link="";
function openPopup(t,d,l){
document.getElementById("title").innerText=t;
document.getElementById("desc").innerText=d;
link=l;
document.getElementById("popup").style.display="flex";
}

function closePopup(){
document.getElementById("popup").style.display="none";
}

document.getElementById("startBtn").onclick=function(){
window.location=link;
};

/* CHART */
new Chart(document.getElementById("chart"),{
type:'bar',
data:{
labels:['Java','DBMS','Full Stack'],
datasets:[{
label:'Attempts',
data:[5,7,3]
}]
}
});

</script>

</body>
</html>