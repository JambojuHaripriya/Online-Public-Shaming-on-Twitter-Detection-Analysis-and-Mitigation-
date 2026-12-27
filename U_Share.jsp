<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Share Image</title>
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
-->
</style>
</head>

<%@ include file="connect.jsp" %>
<%@ page import="java.util.Date,java.lang.*" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date"%>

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
        
			<%
			String user=(String)application.getAttribute("uname");
			String id=request.getParameter("id");
			String type=request.getParameter("type");
			String iname=request.getParameter("iname");
			String name=request.getParameter("name");	
			String iid=request.getParameter("iid");	
			
			
			SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
			SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");
			Date now = new Date();
			String strDate = sdfDate.format(now);
			String strTime = sdfTime.format(now);
			String dt=strDate+" "+strTime;
				
				
				String query="select * from ishare where username='"+user+"' and iid='"+id+"' "; 
				Statement st=connection.createStatement();
				ResultSet rs=st.executeQuery(query);
				 if ( rs.next() )
					  {
						if(type.equalsIgnoreCase("allfrdimages")){
				application.setAttribute("msg","You Have Already Shared Image with Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				
				if(type.equalsIgnoreCase("recommended")){
				application.setAttribute("msg","You Have Already Shared Image with Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				
				if(type.equalsIgnoreCase("similarimages")){
				application.setAttribute("msg","You Have Already Shared Image with Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+"&name="+name+"&iid="+iid+" ");  
				}
				
				if(type.equalsIgnoreCase("allshared")){
				application.setAttribute("msg","You Have Already Shared Image with Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+"&name="+name+"&iid="+iid+" ");  
				}
				
				if(type.equalsIgnoreCase("allmyimages")){
				application.setAttribute("msg","You Have Already Shared Image with Your Friends");
				response.sendRedirect("U_MyImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				
				
							}else{					
				
				String sql1="insert into ishare(iid,username,iname,dt)values('"+id+"','"+user+"','"+iname+"','"+dt+"')"; 
				Statement st1=connection.createStatement();
				st1.executeUpdate(sql1); 
				
					if(type.equalsIgnoreCase("allfrdimages")){
				application.setAttribute("msg","Thanks For Sharing Image With Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				
					if(type.equalsIgnoreCase("recommended")){
				application.setAttribute("msg","Thanks For Sharing Image With Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				
				if(type.equalsIgnoreCase("similarimages")){
				application.setAttribute("msg","Thanks For Sharing Image With Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+"&name="+name+"&iid="+iid+" ");  
				}
				
				if(type.equalsIgnoreCase("allshared")){
				application.setAttribute("msg","Thanks For Sharing Image With Your Friends");
				response.sendRedirect("U_ImageDetail.jsp?type="+type+"&id="+id+"&name="+name+"&iid="+iid+" ");  
				}
				
				if(type.equalsIgnoreCase("allmyimages")){
				application.setAttribute("msg","Thanks For Sharing Image With Your Friends");
				response.sendRedirect("U_MyImageDetail.jsp?type="+type+"&id="+id+" ");  
				}
				

			}
			%>
		
		<p align="right"><a href="U_ImageDetail.jsp?id=<%=id%>&type=<%=type%>">Back</a></p>
		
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
