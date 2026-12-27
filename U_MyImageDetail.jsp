<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User My Image Details</title>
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
.style4 {font-weight: bold}
.style6 {font-weight: bold}
.style7 {font-weight: bold}
.style8 {font-weight: bold; color: #000000; }
.style9 {color: #000000}
.style11 {
	color: #0000FF;
	font-weight: bold;
}
.style12 {color: #990033}
.style13 {color: #FF00FF}
.style14 {color: #0000FF}
.style15 {color: #FF00FF; font-weight: bold; }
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
        
		
		<h2><span class="style12">Tweet Details...</span></h2>
		
		<table width="620" border="1.5"  cellpadding="0" cellspacing="0" >
                        
               <%
						
						String id = request.getParameter("id");
						String type = request.getParameter("type");
						
						String user=null,iname=null,at1=null,at2=null,at3=null,at4=null,uses=null,descr=null;
						int i=0,rank=0,vote=0,share=0;
						try 
						{
						   	String query="select * from images where id='"+id+"'"; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next() )
					   		{
								i=rs.getInt(1);
								user=rs.getString(2);
								iname=rs.getString(3);
	
								at1=rs.getString(4);
								at2=rs.getString(5);
								at3=rs.getString(6);
								at4=rs.getString(7);
	
								uses=rs.getString(8);
								descr=rs.getString(9);							    
								rank=rs.getInt(11);
								int k=rs.getInt(12);
								
								String keys = "ef50a0ef2c3e3a5f";
								byte[] keyValue1 = keys.getBytes();
								Key key1 = new SecretKeySpec(keyValue1, "AES");
								Cipher c1 = Cipher.getInstance("AES");
								c1.init(Cipher.DECRYPT_MODE, key1);
								
								String ds4 = new String(Base64.decode(descr.getBytes())); 
							
					%>
                        <tr>
                        <td width="238" rowspan="10" bgcolor="#FFFF00"><div class="style7" style="margin:10px 13px 10px 13px;" >
                    <input  name="image" type="image" src="images.jsp?id=<%=i%>&value=<%="images"%>" style="width:200px; height:200px;"/></div></td>
					    </tr>
                        
                        
						<tr>
					      <td  width="157" height="32" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><div class="style11">Tweet Name</div></td>
					      <td  width="217" height="32" align="center" valign="middle" bgcolor="#99FF66" ><div class="style8">
				          <%out.println(iname);%>
					      </div></td>
					    </tr>
                        
						<tr>
						  <td  width="157" height="31" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Tag1</span></td>
						  <td  width="217" height="31" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8"><strong>
					        <%out.println(at1);%>
					        </strong></span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="35" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Tag2</span></td>
						  <td  width="217" height="35" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8">
					        <%out.println(at2);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="28" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Tag3</span></td>
						  <td  width="217" height="28" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8">
					        <%out.println(at3);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="26" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Tag4</span></td>
						  <td  width="217" height="26" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8">
					        <%out.println(at4);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="38" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Uses</span></td>
						  <td  width="217" height="38" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8">
					        <%out.println(uses);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="46" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Description</span></td>
						  <td  width="217" height="46" align="center" valign="middle" bgcolor="#99FF66" >
					        <span class="style8">
					        <%out.println(ds4);%>
				          </span></td>
					    </tr>
                        
						 <tr>
						  <td  width="157" height="34" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Rank</span></td>
						  <td  width="217" height="34" align="center" valign="middle" bgcolor="#99FF66">
					        <span class="style8">
					        <%out.println(rank);%>
				           </span></td>
					    </tr>
						
						 <tr>
			<td  width="157" height="51" align="center" valign="middle" bgcolor="#99FF66" style="color: #00CC99;"><span class="style11">Tweet Rate </span></td>
						   <td height="0"  valign="middle" bgcolor="#99FF66">
                  <div align="center" class="style23 style9"><strong>
               <% 
		  
	    if(k==3)
	    {
	    	%>
	    	   <input required name="image" type="image" src="Gallery/1.png" width="30" height="30" >
	    	   <%
	    }
	    if(k>3 && k<=6)
	    {
	    	%>
	    	   <input required  name="image" type="image" src="Gallery/2.png" width="80" height="30" >
	    	   <%
	    }
	    if(k>6 && k<=9)
	    {
	    	%>
	    	   <input required name="image" type="image" src="Gallery/3.png" width="100" height="30" >
	    	   <%
	    }
	    if(k>9 && k<=12)
	    {
	    	%>
	    	   <input required name="image" type="image" src="Gallery/4.png" width="120" height="30" >
	    	   <%
	    }
	    if(k>12 && k<=15)
	    {
	    	%>
	    	   <input required name="image" type="image" src="Gallery/5.png" width="140" height="30" >
	    	   <%
	    }
	    if(k>15 && k<=30)
	    {
	    	%>
	    	   <input required  name="image" type="image" src="Gallery/6.png" width="170" height="30" >
	    	   <%
	    }
	    %>
                  </strong></div></td>
					    </tr>
						
						
						<%
							String query1="select * from votes where iid='"+id+"' "; 
						   	Statement st1=connection.createStatement();
						   	ResultSet rs1=st1.executeQuery(query1);
					   		while ( rs1.next() )
					   		{
							  vote++;	
								}
								
							String query2="select * from ishare where iid='"+id+"' "; 
						   	Statement st2=connection.createStatement();
						   	ResultSet rs2=st2.executeQuery(query2);
					   		while ( rs2.next() )
					   		{
							  share++;	
								}
								
				%>	
						
						
						
			
		 <tr><td bgcolor="#CC3399"></td>
			<td  width="157" height="34" align="center" valign="middle" bgcolor="#CC3399" style="color: #00CC99;"><span class="style11">Tweet Votes</span></td>
					<td  width="217" height="34" align="center" valign="middle" bgcolor="#CC3399">
					        <span class="style6">
				           <a href="U_Voted.jsp?id=<%=id%>&type=<%=type%>"> <%=vote%> <span class="style14">(View Details)</span></a>					       </span></td>
	      </tr>
				
			<tr><td bgcolor="#CC3399"></td>
			<td  width="157" height="34" align="center" valign="middle" bgcolor="#CC3399" style="color: #00CC99;"><span class="style11">Shared Details</span></td>
					<td  width="217" height="34" align="center" valign="middle" bgcolor="#CC3399">
					        <span class="style6">
				           <a href="U_Shared.jsp?id=<%=id%>&type=<%=type%>"> <%=share%><span class="style14"> (View Details) </span></a>					       </span></td>
	      </tr>
				
				<tr><td bgcolor="#CC3399"></td>
			<td  width="157" height="34" align="center" valign="middle" bgcolor="#CC3399" style="color: #00CC99;"><span class="style11">Recommended Details</span></td>
					<td  width="217" height="34" align="center" valign="middle" bgcolor="#CC3399">
					        
				           <a href="U_Recommendes.jsp?id=<%=id%>&type=<%=type%>" class="style11">View Details</a>			</td>
			    </tr>
			
					
                        <%
					
						}
						
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
        </table>
		
		  
		    <h3><table width="275" border="0" align="center">
		  <tr>            
			<td width="111">
                <div align="center">
	<a href="U_Share.jsp?id=<%=i%>&type=<%=type%>" class="style11">Share With Friends</a> </div></td>
	<td width="154">
                <div align="center">
	<a href="U_Recommend.jsp?id=<%=i%>&type=<%=type%>" class="style11">Recommend To Friend</a> </div></td>
          </tr>
	  </table></h3>
	  
	  
	  
	  <% String msg=String.valueOf(application.getAttribute("msg"));
				if(msg.equalsIgnoreCase("null")){}else{ %><h3 class="style15"><%=msg%></h3>
		<% }
			
			application.removeAttribute("msg");	
		 %>
		  
		 
		  <h2 align="right">&nbsp;</h2>
			<% 
				
			if(type.equalsIgnoreCase("allmyimages")){%>
            <h3 align="right"><a href="U_AllMyImages.jsp" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("search")){%>
            <h3 align="right"><a href="" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allfrdrv")){%>
            <h3 align="right"><a href="U_AllFrdReviews.jsp" class="style4">Back</a></h3>
			<%}
			
			

			%>
		
		
			<p>&nbsp;</p>
		<p>&nbsp;</p>
		
				 <h2 align="center"><span class="style13">Retweets On Tweet</span></h2>
	
		<table width="547" border="1.5" align="center"  cellpadding="0" cellspacing="0" >
			<tr bgcolor="#00FF99"><td width="127" height="44" valign="middle" style="color: #2c83b0;">
			<div align="left" class="style11" style="	margin-left:20px;"><strong>Tweet</strong></div></td>
			<td width="80" height="44" valign="middle" style="color: #2c83b0;">
			<div align="left" class="style11" style="margin-left:20px;"> Retweet User</div></td>
			<td width="80" height="44" valign="middle" style="color: #2c83b0;">
			<div align="left" class="style11" style="margin-left:20px;"> Retweet</div></td>
			<td width="80" height="44" valign="middle" style="color: #2c83b0;">
			<div align="left" class="style11" style="margin-left:20px;"> Retweet Date </div></td>
			</tr>
			

					<%
						
						
						int count5=0;
						try 
						{   
							   
						   	String query4="select * from reviews where iid='"+id+"' "; 
						   	Statement st4=connection.createStatement();
						   	ResultSet rs4=st4.executeQuery(query4);
					   		while ( rs4.next() )
					   		{
								
								
								String c_user=rs4.getString(4);
								String dt1=rs4.getString(5);
							    String review=rs4.getString("review");
								
								count5++;
						
					%>
		<tr>
			<td width="50" bgcolor="#CCFF00">
			<div class="style8 style2 style9" style="margin:10px 13px 10px 13px;" ><a class="#" id="img1" href="#" >
			 <input  name="image" type="image" src="images.jsp?value=<%="images"%>&id=<%=id%>" style="width:50px; height:50px;"  />
		    </a></div>	</td>
			
			
			   <td  width="182" height="44" valign="middle" bgcolor="#CCFF00" style="color:#000000;">
			   <div align="left" class="style9" style="margin-left:20px;"><strong><em> 
			   	<a href="U_UserProfile.jsp?uname=<%=c_user%>&id=<%=id%>&type=<%=type%>" class="style9"> <%out.println(c_user);%> </a>
 		    </em></strong></div></td>
			
			
			    <td  width="182" height="44" valign="middle" bgcolor="#CCFF00" style="color:#000000;">
				<div align="left" class="style9" style="margin-left:20px;"><strong><em>
		        <%out.println(review);%>
			</em></strong></div></td>
			
			
				 <td  width="182" height="44" valign="middle" bgcolor="#CCFF00" style="color:#000000;">
				<div align="left" class="style9" style="margin-left:20px;"><strong><em>
		        <%out.println(dt1);%>
			</em></strong></div></td>
</tr>
<%					
					}
					
						if(count5==0){
										out.print("No one User Have Reviewed On This Image");
								}
						
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
		</table>
		
		
		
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
