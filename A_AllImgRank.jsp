<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Admin All Image Ranks</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" />
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/cufon-chunkfive.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<style type="text/css">
<!--
.style1 {font-size: 36px}
.style2 {
	color: #000000;
	font-weight: bold;
	font-size: 14px;
}
.style3 {color: #FF0000}
.style7 {font-weight: bold; color: #FF00FF; font-size: 14px; }
-->
</style>
</head>

<%@ include file="connect.jsp" %>
  <%@ page import="org.bouncycastle.util.encoders.Base64"%>
  <%@ page	import="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page
	import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page	import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>


<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="menu_nav">
        <ul>
          <li><a href="index.html"><span>Home Page</span></a></li>
          <li class="active"><a href="A_Login.jsp"><span>admin</span></a></li>
          <li><a href="U_Login.jsp"><span>user</span></a></li>
        </ul>
      </div>
      <div class="clr"></div>
      <div class="logo">
        <h1><a href="index.html" class="style1">Online Public Shaming on Twitter: Detection, Analysis and Mitigation</a></h1>
      </div>
      <div class="searchform"></div>
      <div class="clr"></div>
      <div class="slider">
        <div id="coin-slider"> <a href="#"><img src="images/slide1.jpg" width="960" height="360" alt="" /><span><big>Online Public Shaming on Twitter: Detection, Analysis and Mitigation</big></span></a> <a href="#"><img src="images/slide2.jpg" width="960" height="360" alt="" /><span><big>Online Public Shaming on Twitter: Detection, Analysis and Mitigation</big></span></a> <a href="#"><img src="images/slide3.jpg" width="960" height="360" alt="" /><span><big>Online Public Shaming on Twitter: Detection, Analysis and Mitigation</big></span></a> </div>
        <div class="clr"></div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="content">
    <div class="content_resize">
      <div class="mainbar">
        
		 <h2> <span class="style3"> All Tweets Ranks </span> </h2>
		  
		   <table width="400" border="1">
				  <tr bgcolor="#00FFFF">
					<td width="174" ><div align="left" class="style7">
						<div align="center">SL. No. </div>
					</div></td>
					<td width="146" ><div align="left" class="style7">
						<div align="center">Tweet Name</div>
					</div></td>
					<td width="128"><div align="left" class="style7">
						<div align="center">Tweets Ranks Chart</div>
					</div></td>
				  </tr>
			<%
			int count=0;
			String s11="",s21="",s31="",s41="";
				String query2="select distinct iname from images order by iname"; 
				Statement st2=connection.createStatement();
				ResultSet rs2=st2.executeQuery(query2);
				while ( rs2.next() )
				  {
					s11=rs2.getString(1);
						count++;
						%>
						<tr>
						  <td width="174" height="0" bgcolor="#99FF99"  style="color:#000000;"><div align="center" class="style2"> <%=count%></div></td>
						  <td width="146" height="0" bgcolor="#99FF99"  style="color:#000000;"><div align="center" class="style2"><%=s11%></div></td>
						  <td width="128" height="0" bgcolor="#99FF99"  style="color:#000000;"><div align="center" class="style2"> <a href="A_AllImgRank1.jsp?iname=<%=s11%> ">Scores In Chart</a> </div></td>
			  </tr>
							
		<%
					 }
			       %></table> 
				  
			        <%if(count==0){out.print("No User Have Uploaded Any Image Details ");}%>
        </span>
					<p align="right"><a href="A_Main.jsp">Back</a></p>
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Sidebar</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu style2">
            <li><a href="A_Main.jsp">Admin Home</a></li>
            <li><a href="A_Login.jsp">Logout</a></li>
          </ul>
        </div>
      </div>
      <div class="clr"></div>
    </div>
  </div>
  <div class="fbg"></div>
  <div class="footer">
    <div class="footer_resize">
      <div style="clear:both;"></div>
    </div>
  </div>
</div>
<div align=center></div>
</body>
</html>
