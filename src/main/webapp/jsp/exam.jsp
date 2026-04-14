<%@ page pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Exam</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    margin:0;
    font-family: Arial;
    background: linear-gradient(135deg, #667eea, #764ba2);
    color:white;
}

.top-bar {
    display:flex;
    justify-content:space-between;
    padding:15px 30px;
    font-size:18px;
}

.exam-box {
    width:60%;
    margin:20px auto;
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(12px);
    padding:30px;
    border-radius:15px;
}

.option {
    padding:12px;
    margin:10px 0;
    background:white;
    color:black;
    border-radius:8px;
    cursor:pointer;
}

.option.selected {
    background:#28a745;
    color:white;
}

#video {
    width:180px;
    position:fixed;
    top:10px;
    right:10px;
    border:2px solid white;
    border-radius:10px;
}
</style>
</head>

<body>

<video id="video" autoplay muted></video>

<div class="top-bar">
    <div>Question <span id="qNo">1</span></div>
    <div>Time Left: <span id="timer">60</span></div>
</div>

<div class="exam-box">

<h3 id="q">Loading...</h3>

<div class="option" onclick="selectOption('A', this)">A) <span id="o1"></span></div>
<div class="option" onclick="selectOption('B', this)">B) <span id="o2"></span></div>
<div class="option" onclick="selectOption('C', this)">C) <span id="o3"></span></div>
<div class="option" onclick="selectOption('D', this)">D) <span id="o4"></span></div>

<br>
<button class="btn btn-success" onclick="next()">Next</button>

</div>

<script>

let questions = [];
let index = 0;
let selected = null;
let time = 60;
let timer;
let userAnswers = [];

/* LOAD QUESTIONS */
function loadQuestions(){
fetch("../QuestionServlet?subject=<%=request.getParameter("subject")%>")
.then(res => res.text())
.then(data => {

    // FIX: remove empty question
    questions = data.split(";").filter(q => q.trim() !== "");

    showQuestion();
});
}

/* SHOW QUESTION */
function showQuestion(){

if(!questions[index]) return;

clearInterval(timer);
time = 60;

timer = setInterval(()=>{
    document.getElementById("timer").innerText = time;
    time--;
    if(time < 0) next();
},1000);

let q = questions[index].split("|");

document.getElementById("qNo").innerText = index+1;
document.getElementById("q").innerText = q[0];
document.getElementById("o1").innerText = q[1];
document.getElementById("o2").innerText = q[2];
document.getElementById("o3").innerText = q[3];
document.getElementById("o4").innerText = q[4];

window.correct = q[5];
selected = null;

document.querySelectorAll(".option").forEach(o => o.classList.remove("selected"));
}

/* SELECT */
function selectOption(val, el){
selected = val;
document.querySelectorAll(".option").forEach(o => o.classList.remove("selected"));
el.classList.add("selected");
}

/* NEXT */
function next(){

let q = questions[index].split("|");

userAnswers.push({
    question:q[0],
    o1:q[1],
    o2:q[2],
    o3:q[3],
    o4:q[4],
    correct:q[5],
    selected:selected
});

index++;

if(index < questions.length){
    showQuestion();
}else{
    window.location =
    "review.jsp?subject=<%=request.getParameter("subject")%>&data="
    + encodeURIComponent(JSON.stringify(userAnswers));
}

}

/* CAMERA */
navigator.mediaDevices.getUserMedia({video:true})
.then(stream=>{
    document.getElementById("video").srcObject = stream;
})
.catch(()=>{
    alert("Camera access required");
});

/* START */
window.onload = loadQuestions;

</script>

</body>
</html>