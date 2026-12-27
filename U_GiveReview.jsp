<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Give Review</title>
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
.style4 {font-weight: bold}
.style5 {font-weight: bold}
.style7 {font-weight: bold; }
.style8 {
	font-weight: bold;
	color: #FFFFFF;
}
.style9 {color: #FFFFFF}
-->
</style>

<script language="javascript" type="text/javascript">      
function valid()
{
var na3=document.s.com.value;
if(na3=="")

{
alert("Please Write Review");
document.s.com.focus();
return false;
}
else
{

}
}
</script>

</head>

	<%@ include file="connect.jsp" %>
            <%@ page import="java.util.*"%>
            <%@ page import="java.text.*"%>
            <%@ page import="java.util.Date"%>
            <%@ page import="java.sql.*"%>
            <%@ page import="com.oreilly.servlet.*,java.lang.*,java.text.SimpleDateFormat,java.io.*,javax.servlet.*, javax.servlet.http.*" %>
            <%@ page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec"%>
            <%@ page import="org.bouncycastle.util.encoders.Base64"%>
            <%@ page import="java.util.Random,java.io.PrintStream, java.io.FileOutputStream, java.io.FileInputStream, java.security.DigestInputStream, java.math.BigInteger, java.security.MessageDigest, java.io.BufferedInputStream" %>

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
        
		<h2><span class="style3">Tweet Details...</span></h2>
		
		<table width="620" border="1.5"  cellpadding="0" cellspacing="0" >
                        
               <%
						
						String id = request.getParameter("id");
						String type = request.getParameter("type");
						String name=request.getParameter("name");	
         			    String iid=request.getParameter("iid");	
						
						
						String user=null,iname=null,at1=null,at2=null,at3=null,at4=null,uses=null,descr=null;
						int i=0,rank=0;
						try 
						{
						   	String query="select * from images where id='"+id+"' "; 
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
                        <td width="238" rowspan="11" bgcolor="#FFFF00"><div class="style7" style="margin:10px 13px 10px 13px;" >
                    <input  name="image" type="image" src="images.jsp?id=<%=i%>&value=<%="images"%>" style="width:200px; height:200px;"/></div></td>
					    </tr>
                        
						<tr>
					      <td  width="157" height="32" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><div class="style5"><strong>Uploader Name</strong></div></td>
					      <td  width="217" height="32" align="center" valign="middle" bgcolor="#990033" ><div class="style8">
				          <%out.println(user);%>
					      </div></td>
					    </tr>
                        
						<tr>
					      <td  width="157" height="32" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><div class="style5"><strong>Tweet Name</strong></div></td>
					      <td  width="217" height="32" align="center" valign="middle" bgcolor="#990033" ><div class="style8">
				          <%out.println(iname);%>
					      </div></td>
					    </tr>
                        
						<tr>
						  <td  width="157" height="31" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Tag1</strong></td>
						  <td  width="217" height="31" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(at1);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="35" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Tag2</strong></td>
						  <td  width="217" height="35" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(at2);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="28" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Tag3</strong></td>
						  <td  width="217" height="28" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(at3);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="26" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Tag4</strong></td>
						  <td  width="217" height="26" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(at4);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="38" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Uses</strong></td>
						  <td  width="217" height="38" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(uses);%>
				          </span></td>
					    </tr>
						
						<tr>
						  <td  width="157" height="46" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Description</strong></td>
						  <td  width="217" height="46" align="center" valign="middle" bgcolor="#990033" >
					        <span class="style8">
					        <%out.println(ds4);%>
				          </span></td>
					    </tr>
                        
						 <tr>
						  <td  width="157" height="34" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Rank</strong></td>
						  <td  width="217" height="34" align="center" valign="middle" bgcolor="#990033">
					        <span class="style8">
					        <%out.println(rank);%>
				           </span></td>
					    </tr>
						
						 <tr>
			<td  width="157" height="51" align="center" valign="middle" bgcolor="#990033" style="color: #00CC99;"><strong>Tweet Rate </strong></td>
						   <td height="0"  valign="middle" bgcolor="#990033">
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
					
						}
						
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
        </table>
		  
		  
		  <p>&nbsp;</p>
		<form name="s" action="U_ReviewIns.jsp?iname=<%=iname%>&id=<%=id%>&type=<%=type%>&name=<%=name%>&iid=<%=iid%>" method="post"  onSubmit="return valid()"  ons target="_top">
    
	<table width="447" border="0" align="center"  cellpadding="0" cellspacing="0"  style="border-collapse: collapse; display:inline; margin:10px 10px 10px 10px; font-family:Verdana, Arial, Helvetica, sans-serif; font-size:14px;">
					<tr><td width="11"></td>
					<td width="11"></td>
 						<td   width="150" align="left" valign="middle" height="45" style="color: #2c83b0;"><div align="right" class="style3"  style="margin-left:20px;">Write Retweet</div></td>

						<td  width="175" align="left" valign="middle" height="45" style="color: #2c83b0;"><div align="left">
					  <div align="left" style="margin-left:20px;"><textarea name="com" rows="3" cols="23"></textarea></div></td>
					
					  <td width="100" height="45" colspan="2" align="center" id="learn_more"  style="color:#003399;"><span style="font-size: 18px">
				      <input type="submit" value="Add Review" style="width:100px; height:35px; background-color:#999999; color:#003399;"/>
				      </span></td>
					</tr>
          </table>


	 </form>

		  
		  
			
		  <h2 align="right">&nbsp;</h2>
			<% 
				
			if(type.equalsIgnoreCase("allfrdimages")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("recommended")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("similarimages")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=id%>&type=<%=type%>&name=<%=name%>&iid=<%=iid%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allshared")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=id%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			
			

			%>
		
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
