<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Admin Shared User Details</title>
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
.style4 {color: #0000FF}
.style5 {color: #FFFF33}
.style6 {color: #000000; font-weight: bold; }
.style7 {
	color: #FFFF33;
	font-weight: bold;
}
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
        
		 <h2 align="center"><span class="style3">Users Shared Details</span></h2>
		 	<table width="364" border="1" align="center"  cellpadding="0" cellspacing="0" >
			<tr bgcolor="#00FFFF"><td width="98" height="44" valign="middle" bgcolor="#FF0000" style="color: #2c83b0;">
			<div align="left" class="style4" style="	margin-left:20px;"><h3>User Tweet</h3></div></td>
			<td width="130" height="44" valign="middle" bgcolor="#FF0000" style="color: #2c83b0;">
			<div align="left" class="style4" style="margin-left:20px;"><h3>User Name</h3></div></td>
			<td width="128" height="44" valign="middle" bgcolor="#FF0000" style="color: #2c83b0;">
			<div align="left" class="style4" style="margin-left:20px;">
			  <h3>Shared Date</h3>
			</div></td>
			</tr>
			
<%@ include file="connect.jsp" %>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>

					<%
						
						String id=request.getParameter("id");
						String type=request.getParameter("type");
						String name = request.getParameter("name");
						String iid = request.getParameter("iid");
						
						String s1,s2,s3,s4,s5,s6,s7,s8,s9,s10,s11,s12,s13;
						int i=0,count=0,l=0,rank=0;
						try 
						{
							String sql="select * from ishare where iid='"+id+"' ";
							Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(sql);
					   		while ( rs.next() )
					   		{
								l=rs.getInt(2);
								s1=rs.getString(3);
								s2=rs.getString(5);
								
								count++;
								String sql1="select * from user where username='"+s1+"' ";
								Statement st1=connection.createStatement();
						   		ResultSet rs1=st1.executeQuery(sql1);
					   			if ( rs1.next() )
					   			{
									i=rs1.getInt(1);
					%>
			
		<tr>
			<td width="98" bgcolor="#990033">
			<div class="style7" style="margin:10px 13px 10px 13px;" ><a class="#" id="img1" href="#" >
			 <input  name="image" type="image" src="images.jsp?id=<%=i%>&value=<%="user"%>" style="width:50px; height:50px;"  />
		    </a></div>	</td>
			  <td  width="130" height="44" valign="middle" bgcolor="#990033" style="color:#000000;">
		    <div align="center" class="style6 style5" style="margin-left:20px;">
				<a href="A_UserProfile.jsp?uname=<%=s1%>&id=<%=id%>&iid=<%=iid%>&name=<%=name%>&type=<%=type%>"><%=s1%></a>
						</div></td>
			    <td  width="128" height="44" valign="middle" bgcolor="#990033" style="color:#000000;">
			<div align="center" class="style7" style="margin-left:20px;"> <%=s2%> </div></td>
		</tr>
<%					
					}
						}
						if(count==0){out.print("No User Have Shared This Image");}
						
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
		</table>
		
		
		 <h2 align="right">&nbsp;</h2>
			<% 
				
			if(type.equalsIgnoreCase("allimages")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allrecommend")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("recommend")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("similartags")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allshared")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("history")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("tripartite")){%>
            <h3 align="right"><a href="A_ImageDetail.jsp?id=<%=id%>&type=<%=type%>&iid=<%=iid%>&name=<%=name%>" class="style4">Back</a></h3>
			<%}
			
			

			%>
		
		
		
		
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
