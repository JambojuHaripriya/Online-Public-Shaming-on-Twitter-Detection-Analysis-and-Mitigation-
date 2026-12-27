<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Recommend Image</title>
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
.style4 {color: #0000FF}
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
        
		<h2><span class="style3">User Recommend Tweet  Status</span></h2>
		 <%@ include file="connect.jsp" %>
 <%@page import="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%> 


		<%
try {
            
            SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
			SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");

			Date now = new Date();
			String strDate = sdfDate.format(now);
			String strTime = sdfTime.format(now);
			String dt = strDate + "   " + strTime;
			
String user=(String)application.getAttribute("uname");
String iname=request.getParameter("title");
String descr=request.getParameter("descr");
String type=request.getParameter("type");
int id=Integer.parseInt(request.getParameter("id")); 
String name=request.getParameter("recommendto");

String name1=request.getParameter("name");	
String iid=request.getParameter("iid");	


            Statement stmt1=connection.createStatement();
			String strQuery1 = "select * from recommendtofriend where recommendfrom ='"+user+"' && recommendto ='"+name+"' && iid='"+id+"' ";
			ResultSet rs1 = stmt1.executeQuery(strQuery1);
			 if(rs1.next())
				{
						
						%><h3 class="style3">Already Recommended this Tweet<br/><br/></h3>
						<p align="right"><a href="U_Recommend.jsp?id=<%=id%>&type=<%=type%>&name=<%=name1%>&iid=<%=iid%>" class="style47">Back</a></p><%
		
				}
				else
				{

PreparedStatement pst=connection.prepareStatement("insert into recommendtofriend(recommendfrom,recommendto,iname,iid,date,reason) values(?,?,?,?,?,?)");
            
			pst.setString(1,user);
            pst.setString(2,name);
            pst.setString(3,iname);
			pst.setInt(4,id);
            pst.setString(5,dt);
			pst.setString(6,descr);

			 int x=pst.executeUpdate();
			
		
					if(x>0)
			{
				
                          %><h3 class="style4">Tweet Recommended Successfully.</h3>
		                        <p align="right"><a href="U_Recommend.jsp?id=<%=id%>&type=<%=type%>&name=<%=name1%>&iid=<%=iid%>" class="style47">Back</a></p>
                          <%
								
			}
			else
			{
						%> 
  </h2>
  <div align="center"><br />
	  <h3>  <span class="style4 style2">Recommend Not Successfull, Please try agian!!! </span> </h3> 
  </div>
      </div>
						  <p align="right"><a href="U_Recommend.jsp?id=<%=id%>" class="style47">Back</a></p>
						<div align="center">
						  <%
			}
			
		} }
		catch (Exception e) {
		e.printStackTrace();
		}	
			
			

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
