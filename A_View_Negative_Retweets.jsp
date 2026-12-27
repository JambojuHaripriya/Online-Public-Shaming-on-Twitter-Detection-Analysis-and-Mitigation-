<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>View_Negative_Retweets</title>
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
.style4 {
	font-size: 14px;
	color: #FF00FF;
	font-weight: bold;
}
.style5 {
	color: #FF00FF;
	font-weight: bold;
	font-style: italic;
}
.style9 {
	color: #FF00FF;
	font-size: 24px;
}
.style11 {font-size: 14px}
.style12 {color: #FF0000}
.style13 {color: #FFFF00}
.style14 {color: #FFFFFF}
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
        
		 <h2><span class="style9"> View All Online Public Shaming By Retweets !!!<br /> 
	      <span class="style11">(<span class="style12">AUTOMATED CLASSIFICATION OF SHAMING TWEETS</span>)</span> </span></h2>
		 <p>&nbsp;</p>
		 <%@ include file="connect.jsp"%>

<%
		   			  
	String s1="",s2="",s3="",s4="",s5="",s6="",s7="", pos="Negative",s22="" ;
	int i=0,poscnt=0,negcnt=0,strcnt=0;
	int count1=0;
	String ftype="Negative";
	
	try
	{
			String sql3="select uname,iname from images";
			Statement st3=connection.createStatement();
			  ResultSet rs3=st3.executeQuery(sql3);
			while ( rs3.next() )
			   {
			   s1=rs3.getString(1);
			   s7=rs3.getString(2);
			   int count=0;
			%>
<style type="text/css">
<!--
.style1 {color: #FFFFFF}
.style2 {
	font-weight: bold;
	color: #FFFFFF;
}
.style4 {font-weight: bold}
.style5 {color: #FF0000}
.style6 {color: #FF0000; font-weight: bold; }
-->
</style>
        <table width="778" border="1">
				  
				  <tr>
				   <td width="94" height="33" bgcolor="#FFFFFF" ><div align="left" class="style4 style5 style35 style2 style11 style12">
						<div align="center"><strong>ID </strong></div>
					</div></td>
				  <td width="94" bgcolor="#FFFFFF" ><div align="left" class="style4 style5 style35 style2 style11 style12">
						<div align="center"><strong>Tweet Name </strong></div>
					</div></td>
					<td width="127" bgcolor="#FFFFFF" ><div align="left" class="style4 style5 style35 style2 style11 style12">
						<div align="center"><strong>Retweet Details</strong></div>
					</div></td>
					<td width="168" bgcolor="#FF0000" ><div align="left" class="style4 style36 style2 style11 style12">
						<div align="center" class="style13">Retweeted User</div>
					</div></td>
					<td width="197" bgcolor="#FFFFFF"><div align="left" class="style37 style4 style12 style11">
						<div align="center">Date and Time</div>
					</div></td>
				  </tr>
				 
				  <%

				  String query="select * from reviews where iname='"+s7+"' "; 
				   Statement st=connection.createStatement();
				   ResultSet rs=st.executeQuery(query);
				while ( rs.next() )
			   {
					i=rs.getInt(1);//id
					s2=rs.getString(2); //iname
					s22=rs.getString(3).toLowerCase(); //retweet
					s3=rs.getString(4); //  Tweeted User 
					s5=rs.getString(5);  // Date
					
					count++;

			   
			       String sql1="select * from filter where tctype='"+pos+"' ";
					Statement st1=connection.createStatement();
			  		ResultSet rs1=st1.executeQuery(sql1);
					while ( rs1.next() )
			   			{
			   			 String	t1=rs1.getString(1);
			             String t2=rs1.getString(2).toLowerCase();
			   			 	
							  if ((s22.contains(t2)))
									{ 
	
			                 count1++;
									 %>
							  <tr>
							  <td width="94" height="44" bgcolor="#FFFF00"  style="color:#000000;"><div align="center" class="style32 style5 style11 style14"><strong><%=i%></strong></div></td>
								<td width="127" height="44" bgcolor="#FF0000"  style="color:#000000;"><div align="center" class="style32 style11 style14"><strong> <%=s2%></a></strong></div></td>
								<td width="127" height="44" bgcolor="#FF0000"  style="color:#000000;"><div align="center" class="style32 style11 style14"><strong> <%=s22%></a></strong></div></td>
								
								<td width="168" height="44" bgcolor="#FFFF00"  style="color:#000000;"><div align="center" class="style32 style5 style11 style14"><strong><%=s3%></strong></div></td>
								<td width="197" height="44" bgcolor="#FFFF00"  style="color:#000000;"><div align="center" class="style32 style5 style11 style14"><strong><%=s5%></strong></div></td>
		  </tr>
							  				
		    <%   					}

					      }
			      }
			        
			
				
				}
				
   			
         connection.close();
		 }
          catch(Exception e)
          {
            out.println(e.getMessage());
          }
	%></table>
		
	<p align="right"><a href="A_Main.jsp">Back</a></p>
		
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
