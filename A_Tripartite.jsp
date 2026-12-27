<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Admin Images In Tripartite Form</title>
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
.style3 {color: #FF00FF}
.style4 {
	color: #0000FF;
	font-weight: bold;
	font-size: 14px;
}
.style5 {color: #CC0000}
.style9 {font-weight: bold}
-->
</style>
</head>

<%@ include file="connect.jsp" %>
<%@ page import="java.util.*,
java.security.Key,
java.util.Random,
javax.crypto.Cipher,
javax.crypto.spec.SecretKeySpec,
org.bouncycastle.util.encoders.Base64"%>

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
        
			 <h2> <span class="style3"> All Tweets Details In Tripartite (User-Tweet-Tags) Form  </span> </h2>
		    <table><tr><td width="233"> <h3 class="style5">User Names</h3> </td> <td width="204"> <h3 class="style5">Tweet Names</h3> </td> <td width="109"> <h3 class="style5">Tages</h3> </td> </tr></table>
			
			 <table border="1">
		  <%
		  			String s0,s1="",s2="",s3="",s4="",s5="",s6="";
					int j=0,k=0,count1=0,count=0,vote=0;
				
					
					%>
		  
		  <%
					String sql="select distinct uname from images ";
					Statement st=connection.createStatement();
					ResultSet rs=st.executeQuery(sql);
					while(rs.next())
						{
						String user=rs.getString(1);
				
							%>
					<tr> <td width="221" height="218" bgcolor="#99FF99">
							<p> <a href="A_UserProfile.jsp?uname=<%=user%>&type=<%="user3"%>" class="style4"> <%=user%> </a> </p>
					
				</td>
				
	<td width="203" bgcolor="#99FF99">
		
		<%	
				
					String sql8="select * from images where uname='"+user+"' ";
					Statement st8=connection.createStatement();
					ResultSet rs8=st8.executeQuery(sql8);
					while(rs8.next())
						{
							j=rs8.getInt(1);
							s0=rs8.getString(3);
							
									
							count++;
			
	
		%>
		
		
			<p>&nbsp;</p>
		<span class="style4"> <a href="A_SimilarImages.jsp?id=<%=j%>&name=<%=s0%>" class="style4" > <%=s0%> </a> </span>
			<p>&nbsp;</p>
		
	
	
	<%}%>
	</td>
	
	<td bgcolor="#99FF99">
		
			<%
				
				String sql1="select * from images where uname='"+user+"' ";
				Statement st1=connection.createStatement();
				ResultSet rs1=st1.executeQuery(sql1);
				while(rs1.next())
					{	
						k=rs1.getInt(1);
						s5=rs1.getString(3);
						s1=rs1.getString(4);
						s2=rs1.getString(5);
						s3=rs1.getString(6);
						s4=rs1.getString(7);
						
						%>
		<p>
			 <a href="A_SimilarImages.jsp?id=<%=k%>&name=<%=s5%>" class="style4" > <%=s1%> </a> </br>
		
			 <a href="A_SimilarImages.jsp?id=<%=k%>&name=<%=s5%>" class="style4" > <%=s2%> </a> </br>
	
			 <a href="A_SimilarImages.jsp?id=<%=k%>&name=<%=s5%>" class="style4" > <%=s3%> </a> </br>
	
			 <a href="A_SimilarImages.jsp?id=<%=k%>&name=<%=s5%>" class="style4" > <%=s4%> </a> </br>
		
			</p>
			
			
			
			
			<%
		
		}%>
			</span>	</td>
	<%}%>
		
	</tr>
	
	
				<span class="style9">
		     
        <%if(count==0){out.print("No User Have Uploaded Any Image Details ");}%>
        </span>
		</table>
		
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
