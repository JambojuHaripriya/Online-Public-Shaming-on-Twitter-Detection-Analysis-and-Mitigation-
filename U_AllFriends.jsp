<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User All My Friends</title>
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
.style3 {color: #0000FF}
.style4 {
	color: #00FFFF;
	font-weight: bold;
}
.style5 {
	color: #000000;
	font-weight: bold;
}
.style6 {color: #FF00FF}
-->
</style>
</head>
<body>
<div class="main">
  <div class="header">
    <div class="header_resize">
      <div class="menu_nav">
        <ul>
          <li><a href="index.html"><span>Home Page</span></a></li>
          <li><a href="A_Login.jsp"><span>admin</span></a></li>
          <li class="active"><a href="U_Login.jsp"><span>user</span></a></li>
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
        
		 <h2 align="center"><span class="style6">All My Friends List</span></h2>
	      
		  
	     <table width="600" border="3"  cellpadding="0" cellspacing="0" bgcolor="#FFFF00"  style="border-collapse: collapse; margin:10px 10px 10px 10px; font-family:Verdana, Arial, Helvetica, sans-serif; font-size:14px;">
					<tr bgcolor="#993366">
					  <td  width="120" height="31" align="center" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4">User Tweet</div></td>
					  <td  width="120" height="31" align="center" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4">Username</div></td>
  					 <td  width="120" height="31" align="center" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4"> Details </div></td>	
					</tr>
								
<%@ include file="connect.jsp" %>
					<%String user=(String )application.getAttribute("uname");
						String s1="",s2="",s3="";
						int i=0,count=0,j=0;
						try 
						{
				String sql1="select * from req_res where (requestfrom='"+user+"'||requestto='"+user+"')&& status='Accepted' ";
								Statement st2=connection.createStatement();
								ResultSet rs2=st2.executeQuery(sql1);
					   			while( rs2.next() )
								{
								i=rs2.getInt(1);
								String rf=rs2.getString(2);
								String rt=rs2.getString(3);
								
								count++;
								
								if(rf.equalsIgnoreCase(user))
								{
								
							String query1="select * from user where username='"+rt+"'"; 
						   	Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		if ( rs1.next() )
					   		{
								j=rs1.getInt(1);
								
					%>
					<tr bgcolor="#CCFF33">
					<td  width="100" height="40"align="center" valign="middle" style="color:#000000;">
							<input  name="image" type="image" src="images.jsp?value=<%="user"%>&id=<%=j%>" style="width:50px; height:50px;" /> </td>
					<td  width="120" height="40" align="center" valign="middle" style="color:#000000;"><span class="style5"> 
				    <%out.println(rt);%> 
				    </span> </td>
					<td  width="120" height="40" align="center" valign="middle" style="color:#000000;"><a href="U_UserProfile.jsp?uname=<%=rt%>&type=<%="user1"%>" class="style3"><strong> More Info.. </strong> </a></td>
						<%
						}//application.setAttribute("name",rt);
						}
						else 
						{
						
							String query1="select * from user where username='"+rf+"'"; 
						   	Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		if ( rs1.next() )
					   		{
								j=rs1.getInt(1);
						
						%>	
						<td  width="100" height="40"align="center" valign="middle" style="color:#000000;">
							<input  name="image" type="image" src="images.jsp?value=<%="user"%>&id=<%=j%>" style="width:50px; height:50px;" /> </td>
						<td  width="100" height="40" align="center" valign="middle"><span class="style5"> 
					    <%out.println(rf);%> 
					    </span> </td>
						<td  width="100" height="40" align="center" valign="middle"><a href="U_UserProfile.jsp?uname=<%=rf%>&type=<%="user1"%>" class="style9 style3"><strong> More Info.. </strong> </a> </td>
						<%
						}//application.setAttribute("name",rf);
						}
						
						%>
		  </tr>
					<%
						}
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					
					if(count==0){out.print("User You Have No Friends");}
					
					%>
		</table>
	  <h2>&nbsp;</h2>
			<p align="right"><a href="U_Main.jsp" class="style2">Back</a></p>
		
      </div>
      <div class="sidebar">
        <div class="gadget">
          <h2 class="star"><span>Sidebar</span> Menu</h2>
          <div class="clr"></div>
          <ul class="sb_menu style2">
            <li><a href="U_Main.jsp">User Home</a></li>
            <li><a href="U_Login.jsp">Logout</a></li>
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
