<%@ page import="java.sql.*,dao.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>Performance</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<style>

/* BODY */
body{
    margin:0;
    font-family:'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #1d2671, #c33764);
    color:white;
}

/* TITLE */
h2{
    text-align:center;
    margin-top:30px;
    font-weight:bold;
}

/* GLASS CARD */
.card-box{
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(15px);
    padding:20px;
    border-radius:20px;
    margin-bottom:20px;
    transition:0.3s;
}

.card-box:hover{
    transform:scale(1.02);
}

/* PROGRESS */
.progress{
    height:10px;
    border-radius:10px;
}

/* BADGE */
.badge-box{
    padding:10px;
    border-radius:10px;
    display:inline-block;
    margin-top:10px;
    font-weight:bold;
}

.excellent{ background:#28a745; }
.average{ background:#ffc107; color:black; }
.poor{ background:#dc3545; }

/* CHART BOX */
.chart-box{
    background:white;
    padding:20px;
    border-radius:20px;
    margin-top:30px;
}

/* SUMMARY */
.summary{
    background:white;
    color:black;
    padding:20px;
    border-radius:20px;
    margin-top:20px;
}

</style>

</head>

<body>

<div class="container mt-4">

<h2><i class="bi bi-graph-up"></i> Your Performance</h2>

<%
Connection con=DBConnection.getConnection();
PreparedStatement ps=con.prepareStatement("SELECT * FROM results WHERE username=?");

ps.setString(1,(String)session.getAttribute("user"));
ResultSet rs=ps.executeQuery();

String subjects="";
String scores="";

int total=0,count=0;
%>

<% while(rs.next()){ 
int score=rs.getInt("score");
String subject=rs.getString("subject");

subjects += "'" + subject + "',";
scores += score + ",";

total+=score;
count++;
%>

<div class="card-box">

<h4><i class="bi bi-book"></i> <%=subject%></h4>

<p>Score: <b><%=score%>/10</b></p>

<div class="progress">
<div class="progress-bar bg-success" style="width:<%=score*10%>%"></div>
</div>

<%
if(score>=8){ %>
<div class="badge-box excellent">Excellent</div>
<% } else if(score>=5){ %>
<div class="badge-box average">Average</div>
<% } else { %>
<div class="badge-box poor">Needs Improvement</div>
<% } %>

</div>

<% } %>

<%
double avg=(count==0)?0:(total/(double)count);
%>

<!-- SUMMARY -->
<div class="summary">

<h4><i class="bi bi-bar-chart-fill"></i> Overall Analysis</h4>

<p><b>Average Score:</b> <%=avg%></p>

<%
if(avg>=8){ %>
<p class="text-success">Excellent performance - You are doing great</p>
<% } else if(avg>=5){ %>
<p class="text-warning">Good but can improve further</p>
<% } else { %>
<p class="text-danger">Needs improvement - Practice more</p>
<% } %>

</div>

<!-- CHART -->
<div class="chart-box">
<canvas id="chart"></canvas>
</div>

</div>

<script>

new Chart(document.getElementById("chart"),{
type:'line',
data:{
labels:[<%=subjects%>],
datasets:[{
label:'Scores',
data:[<%=scores%>],
fill:true,
tension:0.3
}]
}
});

</script>

</body>
</html>