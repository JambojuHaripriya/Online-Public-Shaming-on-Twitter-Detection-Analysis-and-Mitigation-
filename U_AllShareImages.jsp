<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User All Shared Images Details</title>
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
}
.style5 {color: #0000FF}
-->
</style>
</head>

<%@ include file="connect.jsp" %>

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
        
			<h2> <span class="style3"> All My Friends Shared Tweets Details </span> </h2>
        		<p>&nbsp;</p><table>
		<%
					
					String uname=(String)application.getAttribute("uname");
					int count=0,count1=0;
					
					String query="select * from ishare where username!='"+uname+"' "; 
					Statement st=connection.createStatement();
					ResultSet rs=st.executeQuery(query);
					while ( rs.next() )
					  {
						int j=rs.getInt(2);
						String s3=rs.getString(3);
						String iname=rs.getString(4);
						
						
						String query1="select * from images where id="+j+" and uname!='"+uname+"' "; 
						Statement st1=connection.createStatement();
						ResultSet rs1=st1.executeQuery(query1);
						if ( rs1.next() )
						{
						
						
						
						String str2="select * from req_res where ((requestfrom='"+uname+"'&&requestto='"+s3+"') || (requestfrom='"+s3+"'&&requestto='"+uname+"'))&& status='Accepted'"; 
						Statement st2=connection.createStatement();
						ResultSet rs2=st2.executeQuery(str2);
						if ( rs2.next() )
	   					{
						
						count++;
			
			if(count1==0){
			count1=1;
           %>
       <tr><td height="186">
	   <p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user3"%>" class="style4" > <%=s3%> </a> </p>
	    <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>">
			 <input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100" title="<%=iname%>"  />
	    </a>
			
			   <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>" class="style4" >Details</a>
			  <blink>      </blink>
             
			 	</td>
				
			<%}else if(count1==1){ count1=2; %>	
				
		<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user3"%>" class="style4" > <%=s3%> </a></p>
	   <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>">
			 <input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100" title="<%=iname%>"  />
	    </a>
			
			   <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>" class="style4" >Details</a>
			  <blink>      </blink>
             
		 	</td>
				
			<%}else if(count1==2){ count1=3; %>
			
			<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user3"%>" class="style4" > <%=s3%> </a></p>
	    <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>">
			 <input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100" title="<%=iname%>"  />
	    </a>
			
			   <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>" class="style4" >Details</a>
			  <blink>      </blink>
             
		 	</td>
				
			<%}else if(count1==3){ count1=0; %>
			
			<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user3"%>" class="style4" > <%=s3%> </a></p>
	    <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>">
			 <input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100" title="<%=iname%>"  />
	    </a>
			
			   <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="allshared"%>" class="style4" >Details</a>
			  <blink>      </blink>
             
		 	</td>
				</tr> 
					<%
					}
			
						}
					}
				}		
		
		if(count==0){out.print("You Have Not Shared Any Image Details");}
		%>
		            </span></table>
			    
			   <p align="right"><a href="U_Main.jsp">Back</a></p>
		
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
