<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User All Recommended Images</title>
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
.style3 {
	color: #0000FF;
	font-weight: bold;
}
.style4 {color: #FF00FF}
-->
</style>
</head>

<%@ page	import="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
<%@ page
	import="java.sql.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream"%>
<%@ page import="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
<%@page	import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>
                        <%@ include file="connect.jsp" %>
                        <%@ page import="org.bouncycastle.util.encoders.Base64"%>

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
        
		 <h2 align="center" ><span class="style4">Recommended Tweet Details</span></h2>
	  			
				<table>
           
            <%
					  String uname=(String)application.getAttribute("uname");
					  String s0="",s1="",s2="",s3="",s4="",s5="",s6="";
					  int i=1,j=0,i1=0,j1=0,count=0,rank=0,rank1=0,k=0,count1=0;
					
						try 
						{
						
							
					String query1="select * from recommendtofriend where recommendto='"+uname+"' "; 
					Statement st1=connection.createStatement();
					ResultSet rs1=st1.executeQuery(query1);
					  while ( rs1.next() )
					   	 {
							i1=rs1.getInt(5);
							s3=rs1.getString(2);
						
						   	String query="select * from images where id='"+i1+"' "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() )
					   		{
								j=rs.getInt(1);
								s0=rs.getString(2);
								s1=rs.getString(4);
								s2=rs.getString(9);
								rank=rs.getInt(11);
								k=rs.getInt(12);
								
								
								String keys = "ef50a0ef2c3e3a5f";
								byte[] keyValue1 = keys.getBytes();
								Key key1 = new SecretKeySpec(keyValue1, "AES");
								Cipher c1 = Cipher.getInstance("AES");
								c1.init(Cipher.DECRYPT_MODE, key1);
								
								String ds4 = new String(Base64.decode(s2.getBytes())); 
								
								
								count++;
								
			if(count1==0){
			count1=1;
           %>
       <tr><td height="186">
	   <p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user2"%>"> <%=s3%> </a> </p>
        <span title="<%=ds4%>">	
	    <a href="U_Recommend.jsp?id=<%=j%>&type=<%="frdrecommend"%>">
<input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100"  />
			 </a>
			 </span>
			 <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="recommended"%>" class="style3">Details</a>
			  <blink>      </blink>
             
			 	</td>
				
			<%}else if(count1==1){ count1=2; %>	
				
		<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user2"%>"> <%=s3%> </a></p>
        <span title="<%=ds4%>">	
	    <a href="U_Recommend.jsp?id=<%=j%>&type=<%="frdrecommend"%>">
<input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100"  />
			 </a>
			 </span>
			 <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="recommended"%>" class="style3">Details</a>
			  <blink>      </blink>
             
		 	</td>
				
			<%}else if(count1==2){ count1=3; %>
			
			<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user2"%>"> <%=s3%> </a></p>
        <span title="<%=ds4%>">	
	    <a href="U_Recommend.jsp?id=<%=j%>&type=<%="frdrecommend"%>">
<input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100"  />
			 </a>
			 </span>
			 <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="recommended"%>" class="style3">Details</a>
			  <blink>      </blink>
             
		 	</td>
				
			<%}else if(count1==3){ count1=0; %>
			
			<td>
		<p class="style3">By: <a href="U_UserProfile.jsp?uname=<%=s3%>&type=<%="user2"%>"> <%=s3%> </a></p>
        <span title="<%=ds4%>">	
	    <a href="U_Recommend.jsp?id=<%=j%>&type=<%="frdrecommend"%>">
<input  name="image" type="image" src="images.jsp?id=<%=j%>&value=<%="images"%>" width="100" height="100"  />
			 </a>
			 </span>
			 <a href="U_ImageDetail.jsp?id=<%=j%>&type=<%="recommended"%>" class="style3">Details</a>
			  <blink>      </blink>
             
		 	</td>
				</tr> 
					<%
					}
					
						
						}
						
					}
					
				connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					
					if(count==0){out.print("No User Have Recommended Any Images Details To You");}
					
					%>
        </table>
		  
		   <p>&nbsp;</p>
                  <div align="right"><a href="U_Main.jsp">Back</a></div>
		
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
