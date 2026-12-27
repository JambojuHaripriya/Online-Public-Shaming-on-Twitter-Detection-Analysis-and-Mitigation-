<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Search Friends</title>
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
        
		 <h2><span class="style3">Search Results:</span></h2>
            
          <table width="500" border="1.5" align="center"  cellpadding="0" cellspacing="0"  >
        <%@ include file="connect.jsp" %>
		<%@ page import="java.util.Date,java.lang.*" %>
		<%@ page import="java.text.SimpleDateFormat, java.util.Date"%>
		<%
    
						String s1,s2,s3,s4;
						int i=0,count=0,k=0;
						String keyword=request.getParameter("keyword");
						String user=(String)application.getAttribute("uname");
       
						try 
						{
							String status1=null;
						   	String status=null;
						   	String query="select * from user where username LIKE '%"+keyword+"%'"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while(rs.next()==true)
					   		{
								i=rs.getInt(1);
								s1=rs.getString(2);
								s2=rs.getString(4);
								s3=rs.getString(5);
								
								status ="request";
								if(s1.equalsIgnoreCase(user)){}
								else
								{
									count++;
									
									String query7="select * from req_res where (requestfrom='"+s1+"' &&requestto='"+user+"') ||(requestfrom='"+user+"' &&requestto='"+s1+"') "; 
									Statement st7=connection.createStatement();
									ResultSet rs7=st7.executeQuery(query7);
									while(rs7.next())
									{
										k=rs7.getInt(1);
										String rfrom =rs7.getString(2);
										String rto =rs7.getString(3);
										status1 = rs7.getString(4);
										
										if((status1.equalsIgnoreCase("waiting"))&&(rfrom.equalsIgnoreCase(user)||(rto.equalsIgnoreCase(user))))
										{
											if(rto.equalsIgnoreCase(user)){
											status="Accept";}
											else if(rfrom.equalsIgnoreCase(user)) {
											status="sent";}
											else{
											status="request";}
										}
										else if((status1.equalsIgnoreCase("Accepted"))&&(rfrom.equalsIgnoreCase(user)||(rto.equalsIgnoreCase(user))))
										{
											status="Already Friend";
										}
										
									}	
						
					%>
          
			<tr>
					<td width="129" rowspan="3" valign="middle" bgcolor="#FFFF00" >
						<div class="style7" style="margin:10px 13px 10px 13px;" ><a class="#" id="img1" href="#" >
						 <input  name="image" type="image" src="images.jsp?id=<%=i%>&value=<%="user"%>" style="width:100px; height:100px;"  />
			  </a></div>					</td>
		  </tr>
             
             <tr> <td width="105" height="80" valign="middle" bgcolor="#FFFF00" style="color:#000000;"><div align="center"><strong>Name</strong></div></td>
			 <td width="90" height="80" valign="middle" bgcolor="#99FF66" style="color:#000000;"><div align="center"><strong>&nbsp;&nbsp;
              <%out.println(s1);%>
			 </strong></div></td>
             </tr>
				   <tr>
				    <td width="105" height="26" valign="middle" bgcolor="#FFFF00" style="color:#000000;"><div align="center"><strong>Status</strong></div></td>
              <%
						if(status.equals("Already Friend")){
						%>
              <td  width="90" height="26"align="center" valign="middle" bgcolor="#99FF66" style="color:#000000;"><strong><%=status %>&nbsp;</strong></td>
              <%
						}else if(status.equals("sent")){
						%>
              <td  width="57" height="26"align="center" valign="middle" bgcolor="#99FF66" style="color:#000000;"><strong><%=status %>&nbsp;</strong></td>
              <%
						}else if(status.equals("Accept")){
						
						%>
              <td  width="107" height="26"align="center" valign="middle" bgcolor="#99FF66" style="color:#000000;"><a href="U_UpdateReq2.jsp?id=<%=k%>" class="style4"><%=status %>&nbsp;</a></td>
              <%}
			  else if(status.equals("request")){
						
						%>
              <td  width="107" height="26"align="center" valign="middle" bgcolor="#99FF66" style="color:#000000;"><a href="U_UpdateStatus.jsp?username=<%=s1%>&id=<%=i%>" class="style4"><%=status %>&nbsp;</a></td>
              <%}
						%>
            </tr>
            <%
					
						}
					
					}
					
					connection.close();
					//out.print("There is no Friends with " +keyword);
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
				
				if(count==0)
				{out.print("There Is No Other User With Keyword "+keyword);}
					
					
					
					%>
      </table>
	  <p align="right"><a href="U_SearchFrd.jsp">Back</a></p>
		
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
