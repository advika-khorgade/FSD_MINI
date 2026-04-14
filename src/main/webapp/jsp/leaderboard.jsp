<%@ page import="java.sql.*,dao.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>Leaderboard</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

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
    margin-top:30px;
    text-align:center;
    font-weight:bold;
}

/* PODIUM */
.podium{
    display:flex;
    justify-content:center;
    align-items:flex-end;
    gap:25px;
    margin-top:60px;
}

/* CARD BASE */
.podium-card{
    width:200px;
    border-radius:20px;
    text-align:center;
    padding:25px;
    color:black;
    box-shadow:0 15px 30px rgba(0,0,0,0.4);
    transition:0.3s;
    position:relative;
}

.podium-card:hover{
    transform:translateY(-12px) scale(1.05);
}

/* ICON */
.rank-icon{
    font-size:40px;
    margin-bottom:10px;
}

/* RANK COLORS */
.first{
    background:linear-gradient(135deg,#ffd700,#ffb700);
    height:270px;
}

.second{
    background:linear-gradient(135deg,#c0c0c0,#a8a8a8);
    height:230px;
}

.third{
    background:linear-gradient(135deg,#cd7f32,#b06a2c);
    height:210px;
}

/* GLOW EFFECT */
.first::after{
    content:"";
    position:absolute;
    width:100%;
    height:100%;
    border-radius:20px;
    top:0;
    left:0;
    box-shadow:0 0 25px rgba(255,215,0,0.6);
    z-index:-1;
}

/* TABLE BOX */
.table-box{
    width:85%;
    margin:60px auto;
    background: rgba(255,255,255,0.12);
    backdrop-filter: blur(15px);
    padding:25px;
    border-radius:20px;
}

/* TABLE */
table{
    background:white;
    color:black;
    border-radius:10px;
    overflow:hidden;
}

table th{
    background:#222;
    color:white;
}

/* ROW HOVER */
table tr:hover{
    background:#f5f5f5;
}

</style>

</head>

<body>

<h2><i class="bi bi-trophy-fill"></i> Leaderboard</h2>

<%
Connection con = DBConnection.getConnection();
Statement st = con.createStatement();

ResultSet rsTop = st.executeQuery(
"SELECT username, MAX(score) as score FROM results GROUP BY username ORDER BY score DESC LIMIT 3"
);

String firstUser="--", secondUser="--", thirdUser="--";
int firstScore=0, secondScore=0, thirdScore=0;

int pos=1;

while(rsTop.next()){
    if(pos==1){
        firstUser = rsTop.getString("username");
        firstScore = rsTop.getInt("score");
    }
    else if(pos==2){
        secondUser = rsTop.getString("username");
        secondScore = rsTop.getInt("score");
    }
    else if(pos==3){
        thirdUser = rsTop.getString("username");
        thirdScore = rsTop.getInt("score");
    }
    pos++;
}
%>

<!-- PODIUM -->
<div class="podium">

    <!-- 2nd -->
    <div class="podium-card second">
        <div class="rank-icon"><i class="bi bi-award-fill"></i></div>
        <h4>2nd</h4>
        <p><%=secondUser%></p>
        <h5><%=secondScore%></h5>
    </div>

    <!-- 1st -->
    <div class="podium-card first">
        <div class="rank-icon"><i class="bi bi-trophy-fill"></i></div>
        <h3>1st</h3>
        <p><%=firstUser%></p>
        <h4><%=firstScore%></h4>
    </div>

    <!-- 3rd -->
    <div class="podium-card third">
        <div class="rank-icon"><i class="bi bi-award"></i></div>
        <h4>3rd</h4>
        <p><%=thirdUser%></p>
        <h5><%=thirdScore%></h5>
    </div>

</div>

<!-- FULL TABLE -->
<div class="table-box">

<table class="table table-bordered text-center">

<tr>
<th>Rank</th>
<th>User</th>
<th>Score</th>
</tr>

<%
ResultSet rs = st.executeQuery(
"SELECT username, MAX(score) as score FROM results GROUP BY username ORDER BY score DESC"
);

int rank=1;

while(rs.next()){
%>

<tr>
<td><%=rank++%></td>
<td><%=rs.getString("username")%></td>
<td><%=rs.getInt("score")%></td>
</tr>

<% } %>

</table>

</div>

</body>
</html>