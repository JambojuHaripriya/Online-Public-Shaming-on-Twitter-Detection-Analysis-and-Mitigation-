<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Admin All Recommended Images</title>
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
.style5 {color: #000000}
.style6 {font-weight: bold}
.style7 {color: #000000; font-weight: bold; }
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
        
		 <h2 align="center"> <span class="style3">All Users Recommended Tweet Details...</span></h2>
	  
          <table width="598" border="1" align="center"  cellpadding="0" cellspacing="0"  >
        <tr bgcolor="#99CCCC">
          <td  width="68" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4">SI NO</div></td>
		   <td  width="110" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4"><strong>  Tweet </strong></div></td>
		   <td  width="110" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4"><strong> Tweet Name </strong></div></td>
		  <td  width="110" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4"><strong> Recommend From </strong></div></td>
          <td  width="110" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4"><strong> Recommend To </strong></div></td>
          <td  width="146" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4">Recommended Reason </div></td>
		  <td  width="146" height="34" valign="baseline" style="color: #2c83b0;"><div align="center" class="style4">Recommended Date </div></td>
        </tr>
            <%@ include file="connect.jsp" %>
            <%
					  String s0="",s1="",s2="",s3="",s4="",s5="",s6="",s7="";
					  int i=1,j=0,count=0,k=0;
						String id=request.getParameter("id");
						try 
						{
							
						   	String query="select * from recommendtofriend where iid="+id+" "; 
						   	Statement st=connection.createStatement();
						   	ResultSet rs=st.executeQuery(query);
					   		while ( rs.next() )
					   		{
								j=rs.getInt(5);
								s1=rs.getString(2);
								s2=rs.getString(3);
								s3=rs.getString(4);
								k=rs.getInt(5);
								s5=rs.getString(6);
								s6=rs.getString(7);
								
								count++;
					%>
            <tr>
              <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style23 style2 style5 style6">
                    <div align="center" class="style23">
                    <%out.println(count);%>
                </div>
              </div></td>
			  <td width="100" valign="middle" bgcolor="#FF33CC"><div class="style2" style="margin:10px 13px 10px 13px;" >
                  <input  name="image" type="image" src="images.jsp?value=<%="images"%>&id=<%=j%>" style="width:50px; height:50px;" />
              </div></td>
			  <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style7">
   			  <a href="A_ImageDetail.jsp?id=<%=k%>&type=<%="recommend"%>"><%=s3%></a> </div></td>
			   <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style7">
   			  <a href="A_UserProfile.jsp?uname=<%=s1%>&id=<%=id%>&type=<%="user1"%>"> <%=s1%> </a>              </div></td>
              <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style4">
              <a href="A_UserProfile.jsp?uname=<%=s2%>&id=<%=id%>&type=<%="user1"%>"> <%=s2%> </a>              </div></td>
               <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style7">
              <%=s6%>              </div></td>
			  <td height="0"  valign="middle" bgcolor="#FF33CC">
                  <div align="center" class="style7">
              <%=s5%>              </div></td>
	  </tr>
			  
	    <%
						}
						connection.close();
					}
					catch(Exception e)
					{
						out.println(e.getMessage());
					}
				%></table>
          <%	
					if(count==0){out.print("None Users Have Recommended This Image");}%>
		
		<p align="right"> <a href="A_AllRecomImges.jsp" class="style4">Back</a> </p>
		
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
