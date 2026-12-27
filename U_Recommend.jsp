<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Recommend Images</title>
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
.style4 {
	font-weight: bold;
	color: #0000FF;
}
.style6 {color: #0000FF}
-->
</style>

<script language="javascript" type="text/javascript">      <!--Start Reg Validation Jai Siddalinga-->
function valid()
{
var na3=document.s.title.value;
if(na3=="")

{
alert("Please Enter Image Name");
document.s.title.focus();
return false;
}
else
{

}
var na4=document.s.recommendto.value;
if(na4=="--select--")

{
alert("Please Choose Your Friends");
document.s.recommendto.focus();
return false;
}

var na3=document.s.descr.value;
if(na3=="")

{
alert("Please Enter Recommend Reason");
document.s.descr.focus();
return false;
}
else
{

}

}
</script>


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
        
			 <h2><span class="style6">User Recommend Tweet</span></h2>
			 <p>
			
<%@ include file="connect.jsp" %>
<%@ page import="org.bouncycastle.util.encoders.Base64"%>

					<%
				String type=request.getParameter("type");
				int i1=Integer.parseInt(request.getParameter("id")); 
				String name=request.getParameter("name");	
			    String iid=request.getParameter("iid");	
				
				
						String s1="",s2="",s3="",s4="",s5="",s6="";
						int i=0;
					try 
						{	
						   	String query="select * from images where id='"+i1+"' ";
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		if ( rs.next())
					   		{
								i=rs.getInt(1);
								s1=rs.getString(2);
								s2=rs.getString(3);
								s3=rs.getString(4);
								s4=rs.getString(5);
							
					%>
					
   <form name="s" action="U_Recommend1.jsp?id=<%=i%>&type=<%=type%>&name=<%=name%>&iid=<%=iid%>" method="post"  onSubmit="return valid()"  ons target="_top">
    
	<table width="402" border="0" align="center"  cellpadding="0" cellspacing="0" bgcolor="#FFFFFF"  style="border-collapse: collapse; display:inline; margin:10px 10px 10px 10px; font-family:Verdana, Arial, Helvetica, sans-serif; font-size:14px;">
 		<tr><td   width="181" height="45" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left" class="style4" style="margin-left:20px;">Tweet : </div></td> 
 		<td bgcolor="#993333" align="center"><input  name="image" type="image" style="width:100px; height:100px;" src="images.jsp?value=<%="images"%>&id=<%=i%>" /></td>
 		</tr>
					<tr>	<td   width="181" height="54" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left" class="style4" style="margin-left:20px;">Tweet Name: </div></td>

						<td  width="221" height="54" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left">
						  <div align="left" class="style4" style="margin-left:20px;">
					        <input type="text" name="title" value="<%=s2%>" readonly="readonly" />
					  </div></td>
					</tr>
					
					<tr>	<td   width="181" height="45" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left" class="style4" style="margin-left:20px;">Write Reason: </div></td>

						<td  width="221" height="45" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left">
						  <div align="left" class="style4" style="margin-left:20px;">
					        <textarea name="descr" cols="25" rows="3" ></textarea>
						  </div></td>
					</tr>
					
					<tr>
                <td   width="181" height="45" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left" class="style4" style="margin-left:20px;">Recommend To : </div></td>
                <td  width="221" height="45" align="left" valign="middle" bgcolor="#993333" style="color: #2c83b0;"><div align="left"><div align="left" style="margin-left:20px;">
                  <span class="style4">
                  <select name="recommendto" style="width:175px;" >
                    <option>--select--</option>
                    
                    <%


	int uid=0;
	String uuu=null;
	String uname1 = (String)application.getAttribute("uname");
	Statement stmt1=connection.createStatement();
	String strQuery1 = "select username from user where username!='"+uname1+"' and username!='"+s1+"' ";
	ResultSet rs1 = stmt1.executeQuery(strQuery1);
	while(rs1.next())
	{
		String username = rs1.getString(1);
		
		
		Statement stmt2=connection.createStatement();
		String strQuery2 = "select requestfrom,requestto from req_res where ((requestfrom ='"+uname1+"' && requestto='"+username+"') ||(requestfrom ='"+username+"' && requestto='"+uname1+"'))and status ='Accepted' ";
		ResultSet rs2 = stmt2.executeQuery(strQuery2);
		while(rs2.next())
		{
		
			if(rs2.getString(1).equalsIgnoreCase(uname1))
			{
				uuu = rs2.getString(2);
			}
			else
			{
				uuu = rs2.getString(1);
			}
%>
                    <option> <%=uuu%></option>
                    <%
		}
	}
%>
                  </select>
                  </span></td>
              </tr>
					
					<div > <tr><td height="45" colspan="2" align="center" bgcolor="#993333" id="learn_more"  style="color:#003399;"><input type="submit" style="width:100px; height:35px; background-color:#999999;" value="Recommend"/></td>
					</tr></div>
          </table>


	 </form>
		  
		  
		  <%
  	}
	
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					%>
		
				
				<h2 align="right">&nbsp;</h2>
			<% 
				
			if(type.equalsIgnoreCase("allfrdimages")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=i1%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("frdrecommend")){%>
            <h3 align="right"><a href="U_AllRecommended.jsp" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("recommended")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=i1%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allmyimages")){%>
            <h3 align="right"><a href="U_MyImageDetail.jsp?id=<%=i1%>&type=<%=type%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("similarimages")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=i1%>&type=<%=type%>&name=<%=name%>&iid=<%=iid%>" class="style4">Back</a></h3>
			<%}
			else if(type.equalsIgnoreCase("allshared")){%>
            <h3 align="right"><a href="U_ImageDetail.jsp?id=<%=i1%>&type=<%=type%>" class="style4">Back</a></h3>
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
