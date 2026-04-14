<%@ page contentType="text/html; charset=ISO-8859-1" %>

<!DOCTYPE html>
<html>
<head>
<title>Result</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    margin:0;
    font-family: Arial;
    background: linear-gradient(135deg, #ff9a9e, #a18cd1);
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* MAIN RESULT CARD */
.result-card{
    width:450px;
    padding:30px;
    border-radius:20px;
    text-align:center;
    background: rgba(255,255,255,0.15);
    backdrop-filter: blur(10px);
    color:white;
    box-shadow:0 0 20px rgba(0,0,0,0.3);
}

/* PROGRESS BAR */
.progress{
    height:20px;
    border-radius:10px;
}

/* COURSE CARDS */
.course-card{
    background:white;
    color:black;
    border-radius:12px;
    padding:15px;
    margin:10px 0;
    text-align:left;
    transition:0.3s;
    box-shadow:0 4px 10px rgba(0,0,0,0.1);
}

.course-card:hover{
    transform:scale(1.03);
    box-shadow:0 6px 15px rgba(0,0,0,0.2);
}

.course-title{
    font-weight:bold;
    margin-bottom:5px;
}

.course-link{
    text-decoration:none;
    color:#0d6efd;
    font-size:14px;
}

.course-link:hover{
    text-decoration:underline;
}

</style>

</head>

<body>

<%
int score = Integer.parseInt(request.getParameter("score"));
int percent = score * 10;

String grade = "C";
if(score >= 8){
    grade = "A";
}else if(score >= 5){
    grade = "B";
}
%>

<div class="result-card">

<h2>Exam Completed</h2>

<h3>Score: <%=score%>/10</h3>

<h4>Grade: <%=grade%></h4>

<br>

<div class="progress">
    <div class="progress-bar bg-success" style="width:<%=percent%>%">
        <%=percent%>%
    </div>
</div>

<hr>

<h4>Recommended Courses</h4>

<!-- COURSE CARDS -->

<div class="course-card">
    <div class="course-title">Java Programming Fundamentals</div>
    <div>Learn core Java concepts, OOP, and problem solving.</div>
    <a class="course-link" href="https://nptel.ac.in/courses/106105191" target="_blank">
        View Course
    </a>
</div>

<div class="course-card">
    <div class="course-title">Database Management Systems</div>
    <div>Learn SQL, normalization, transactions, and DB design.</div>
    <a class="course-link" href="https://nptel.ac.in/courses/106106093" target="_blank">
        View Course
    </a>
</div>

<div class="course-card">
    <div class="course-title">Full Stack Development</div>
    <div>Frontend + Backend development concepts and projects.</div>
    <a class="course-link" href="https://nptel.ac.in/courses/106105084" target="_blank">
        View Course
    </a>
</div>

<br>

<a href="dashboard.jsp" class="btn btn-light mt-3">
Back to Dashboard
</a>

</div>

</body>
</html>