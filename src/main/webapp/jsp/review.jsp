<!DOCTYPE html>
<html>
<head>
<title>Exam Review</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body{
    background: linear-gradient(135deg, #667eea, #764ba2);
    color:white;
}

.container-box{
    width:70%;
    margin:30px auto;
}

.card{
    background:white;
    color:black;
    padding:15px;
    margin-bottom:15px;
    border-radius:10px;
}

.correct{
    background:#28a745;
    color:white;
}
</style>

</head>

<body>

<div class="container-box">
<h2 class="text-center">Exam Review</h2>
<div id="review"></div>
</div>

<script>

let params = new URLSearchParams(window.location.search);
let raw = params.get("data");
let subject = params.get("subject") || "general";

if(!raw){
    document.getElementById("review").innerHTML = "<h3>No data received</h3>";
}else{

let data = JSON.parse(decodeURIComponent(raw));
let html = "";
let score = 0;

data.forEach(function(q, i){

if(q.selected === q.correct) score++;

function cls(opt){
    return q.correct === opt ? "correct" : "";
}

html += 
"<div class='card'>" +
"<h5>Q" + (i+1) + ". " + q.question + "</h5>" +

"<p class='"+cls('A')+"'>A) "+q.o1+"</p>" +
"<p class='"+cls('B')+"'>B) "+q.o2+"</p>" +
"<p class='"+cls('C')+"'>C) "+q.o3+"</p>" +
"<p class='"+cls('D')+"'>D) "+q.o4+"</p>" +

"<hr>" +
"<p><b>Your Answer:</b> " + (q.selected || "Not Attempted") + "</p>" +
"<p><b>Correct Answer:</b> " + q.correct + "</p>" +

"</div>";

});

/* SHOW RESULT */
document.getElementById("review").innerHTML =
"<h3>Score: " + score + "/" + data.length + "</h3><br>" + html;

/* SAVE TO DB */
fetch("../SaveResultServlet", {
    method:"POST",
    headers:{
        "Content-Type":"application/x-www-form-urlencoded"
    },
    body:"score="+score+"&subject="+subject
});

}

</script>

</body>
</html>