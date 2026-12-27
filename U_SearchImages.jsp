<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Search Images</title>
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
	color: #FF0000;
	font-weight: bold;
}
.style5 {color: #FF0000}
.style6 {
	color: #0000FF;
	font-weight: bold;
}
-->
</style>

<script language="javascript" type="text/javascript">      
function valid()
{
var na3=document.s.keyword.value;
if(na3=="")

{
alert("Please Enter keyword");
document.s.keyword.focus();
return false;
}
else
{

}
}
</script>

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
        		
				<h2><span class="style3">User Search Tweets</span></h2>
				
			  <form name="s" action="U_SearchImages.jsp" method="post" onSubmit="return valid()"  ons target="_top">   
                <DIV STYLE="width:600px;">
                  <TABLE ALIGN="center" bgcolor="#00FFFF" STYLE="margin:0 0 0 30px;">
					<TR>
                      <TD width="174"><div align="center" class="header">
                        <div align="right">
                          <div align="center" class="style4">Enter Fuzzy Keyword</div>
                        </div>
                      </div></TD>
                      <TD width="152">
                      <div align="left"><INPUT TYPE="text" name="keyword" /></div></TD>
					  <TD width="155"><INPUT name="submit" TYPE="submit" STYLE="width:50px; height:25px;" VALUE="GO"/></TD>
                    </TR>
                    <TR>
                      <TD COLSPAN="3"><div class="style2">
                        <div align="center" class="style13 style3">(Searching content Based on Tweet Tags and Description)</div>
                      </div></TD>
                    </TR>
                  </TABLE>
               </DIV>
                <P>&nbsp; </P>
        </FORM>
		
		
		  <%
	  
	 			
								String uname=(String)application.getAttribute("uname");
								String s10="",keyword="",s20="",s30="",s50="",s60="";
								String user=null,iname=null,at1=null,at2=null,at3=null,at4=null,uses=null,descr=null;
								String strDate="",strTime="",dt="";
								int rank=0,i=0,j=0,k=0,prank=0,nrank=0,rate=0;
								int found=0,count=0;
						 try
							{		
							    String	input= request.getParameter("keyword");	
								keyword = input.toLowerCase();
								
								SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
								SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");

								Date now = new Date();
						
								strDate = sdfDate.format(now);
								strTime = sdfTime.format(now);
								dt = strDate + "   " + strTime;
								
				%><h2><span class="style5">Searched Results</span></h2>
				 <table><tr><td>

		   <%
				String sql="select * from images ";
				Statement st=connection.createStatement();
				ResultSet rs=st.executeQuery(sql);
				  while(rs.next())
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
								k=rs.getInt(12);
								
								prank=rank+1;
								
																						
								String keys = "ef50a0ef2c3e3a5f";
								byte[] keyValue1 = keys.getBytes();
								Key key1 = new SecretKeySpec(keyValue1, "AES");
								Cipher c1 = Cipher.getInstance("AES");
								c1.init(Cipher.DECRYPT_MODE, key1);
								
								String ds4 = new String(Base64.decode(descr.getBytes())); 															
				
		String str1="select * from req_res where ((requestfrom='"+uname+"'&&requestto='"+user+"') || (requestfrom='"+user+"'&&requestto='"+uname+"'))&& status='Accepted'"; 
						Statement st1=connection.createStatement();
						ResultSet rs1=st1.executeQuery(str1);
						if ( rs1.next() )
	   					{
								count++;
				
							   String nam=iname.toLowerCase();
							   String at11=at1.toLowerCase();
							   String at22=at2.toLowerCase();
							   String at33=at3.toLowerCase();
							   String at44=at4.toLowerCase();
							   String des=ds4.toLowerCase();
								
	  if ( (nam.contains(keyword)) || (des.contains(keyword)) || (at11.contains(keyword)) || (at22.contains(keyword)) || (at33.contains(keyword)) || (at44.contains(keyword)) )
									{
										 found++ ;
							
						String sql3="update images set rank='"+prank+"' where id='"+i+"' ";
						Statement stmt3 = connection.createStatement();
						stmt3.executeUpdate(sql3);			
						
						
						
					if(prank==3){rate=1;}
			        if(prank>3 && prank<=6){rate=2;}
	    		    if(prank>6 && prank<=9){rate=3;}
	    			if(prank>9 && prank<=12){rate=4;}
	    			if(prank>12 && prank<=15){rate=5;}
	    			if(prank>15 && prank<=18){rate=6;}
					if(prank>18 && prank<=21){rate=7;}
					if(prank>21 && prank<=24){rate=8;}
					if(prank>24 && prank<=27){rate=9;}
					if(prank>27 && prank<=30){rate=10;}
					if(prank>30 && prank<=33){rate=11;}
					if(prank>36 && prank<=39){rate=12;}
					if(prank>39 && prank<=42){rate=13;}
					if(prank>42 && prank<=45){rate=14;}
					if(prank>45 && prank<=48){rate=15;}
					if(prank>48 && prank<=51){rate=16;}
					if(prank>51 && prank<=54){rate=17;}
					if(prank>54){rate=18;}
					
				
						String sql4="update images set rate='"+rate+"' where id='"+i+"' ";
						Statement stmt4 = connection.createStatement();
						stmt4.executeUpdate(sql4);
				
							
					%>
    
           
			<a href="U_SimilarImages.jsp?name=<%=iname%>&id=<%=i%>">
			 <input  name="image" type="image" src="images.jsp?id=<%=i%>&value=<%="images"%>" width="100" height="100"  />
	    </a>
			 	
			  <blink>      </blink>
           
					<%
						  	 }
						   }
						 }
						%></td></tr></table><%
					if(found==0){
					if(found==0&&count==0){out.print("You Have No friends Firest Make a Friend And Search For Images");}
						else{out.print("No Image Found");}
								}
					
					
					
				}
					
					catch(Exception e)
					{						  
						e.printStackTrace();
					}
		
		%>
		
		<p align="right"><a href="U_Main.jsp" class="style6">Back</a></p>
		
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
