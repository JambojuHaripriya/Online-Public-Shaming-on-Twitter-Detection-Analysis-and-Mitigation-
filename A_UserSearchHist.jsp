<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Admin All User Search History</title>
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
.style4 {color: #0000FF; font-weight: bold; }
.style5 {color: #000000}
.style6 {color: #000000; font-weight: bold; }
.style7 {color: #FF00FF}
.style8 {color: #FF0000}
.style9 {color: #0000FF}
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
        
		 <h2 align="center"> <span class="style8">All Users Transaction History...</span></h2>
	  
		
		
		<h3 align="center" class="style7"> Upload Transaction... </h3>
        <table width="400" border="1" align="center"  cellpadding="0" cellspacing="0"  >
        <tr bgcolor="#99CCCC">
          <td  width="68" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >SI NO</div></td>
		   <td  width="110" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >User Name </div></td>
		   <td  width="103" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Tweet</div></td>
          <td  width="99" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Tweet Name </div></td>
          <td  width="98" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Date</div></td>
	      </tr>
      		<%@ include file="connect.jsp" %>
            <%
					   String uname=(String)application.getAttribute("uname");
					   String str1="upload";
						int count1=0;
						try 
						{
							String s0="",s1="",s2="",s3="",s4="",s5="",s6="";
							int i=1;
						    
						   	String query="select * from transactions where type='"+str1+"' order by user "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								s0=rs.getString(2);
								s1=rs.getString(3);
								s2=rs.getString(4);
							 int id=rs.getInt(5);
					
					
							count1++;
					%>
            <tr>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                  <div align="center" class="style6">
                    <div align="center" class="style23">
                    <%out.println(i);%>
                </div>
              </div></td>
			   <td height="0"  valign="middle" bgcolor="#FFFF00">
                  <div align="center">
              <a href="A_UserProfile.jsp?uname=<%=s0%>&type=<%="shistory"%>" class="style4"> <%out.println(s0);%> </a> </div></td>
				  <td width="103" valign="middle" bgcolor="#FFFF00"><div class="style5 style9" style="margin:10px 13px 10px 13px;" ><strong>
                  <input  name="image" type="image" src="images.jsp?value=<%="images"%>&id=<%=id%>" style="width:50px; height:50px;" />
                  </strong></div></td>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                <div align="center" class="style9">
              <a href="A_ImageDetail.jsp?id=<%=id%>&type=<%="history"%>" class="style4"> <%out.println(s1);%> </a>   </div></td>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                <div align="center" class="style6">
                  <%out.println(s2);%>
                </div></td>
		    </tr>
            <%
					i=i+1;	
						
						}
						
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					
					if(count1==0){out.print("There Is No Upload History Found");}
					
					%>
        </table>
		
		
			
		
		<p>&nbsp;</p>
		<p>&nbsp;</p>
		
		
		<h3 align="center" class="style7"> Search Transaction... </h3>
        <table width="400" border="1" align="center"  cellpadding="0" cellspacing="0"  >
        <tr bgcolor="#99CCCC">
          <td  width="68" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >SI NO</div></td>
		   <td  width="110" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >User Name </div></td>
		   <td  width="103" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Tweet</div></td>
          <td  width="99" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Tweet Name </div></td>
          <td  width="98" height="34" valign="baseline" bgcolor="#99FF00" style="color: #2c83b0;"><div align="center" class="style4" >Date</div></td>
	      </tr>
           
            <%
					
					   String str="search";
						int count=0;
						try 
						{
							String s0="",s1="",s2="",s3="",s4="",s5="",s6="";
							int i=1;
						    
						   	String query="select * from transactions where type='"+str+"' "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								s0=rs.getString(2);
								s1=rs.getString(3);
								s2=rs.getString(4);
							 int iid=rs.getInt(5);
					
					
							count++;
					%>
            <tr>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                  <div align="center" class="style6">
                    <div align="center" class="style23">
                    <%out.println(i);%>
                </div>
              </div></td>
			   <td height="0"  valign="middle" bgcolor="#FFFF00">
                  <div align="center">
                      <a href="A_UserProfile.jsp?uname=<%=s0%>&type=<%="shistory"%>" class="style4"> <%out.println(s0);%> </a>					</div></td>
				  <td width="103" valign="middle" bgcolor="#FFFF00"><div class="style5 style9" style="margin:10px 13px 10px 13px;" ><strong>
                  <input  name="image" type="image" src="images.jsp?value=<%="images"%>&id=<%=iid%>" style="width:50px; height:50px;" />
                  </strong></div></td>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                <div align="center" class="style6">
                  <a href="A_ImageDetail.jsp?id=<%=iid%>&type=<%="history"%>" class="style9"> <%out.println(s1);%> </a>                </div></td>
              <td height="0"  valign="middle" bgcolor="#FFFF00">
                <div align="center" class="style6">
                  <%out.println(s2);%>
                </div></td>
		    </tr>
            <%
					i=i+1;	
						
						}
						
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
					
					if(count==0){out.print("There Is No Search History Found");}
					
					%>
        </table>
	
		
		<p align="right"><a href="A_Main.jsp">Back</a></p>
		
		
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
