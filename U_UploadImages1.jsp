<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Upload Images Details</title>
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
.style5 {color: #0000FF}
-->
</style>
</head>

<%@ page language="java" contentType="text/html; charset=utf-8"
    pageEncoding="ISO-8859-1"%>
	  <%@ page import="java.io.*" %>
            <%@ page import="java.util.*" %>
            <%@ page import="com.oreilly.servlet.*" %>
<%@ include file="connect.jsp" %>
    <%@page import ="java.util.*,java.security.Key,java.util.Random,javax.crypto.Cipher,javax.crypto.spec.SecretKeySpec,org.bouncycastle.util.encoders.Base64"%>
    <%@ page import="java.sql.*,java.lang.*,java.util.Random,java.io.PrintStream,java.io.FileOutputStream,java.io.FileInputStream,java.security.DigestInputStream,java.math.BigInteger,java.security.MessageDigest,java.io.BufferedInputStream" %>
<%@ page import ="java.security.Key,java.security.KeyPair,java.security.KeyPairGenerator,javax.crypto.Cipher"%>
 <%@page import ="java.util.*,java.text.SimpleDateFormat,java.util.Date,java.io.FileInputStream,java.io.FileOutputStream,java.io.PrintStream"%>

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
        
		<h2><span class="style5">Tweet Upload Status</span></h2>
		
		<%

		ArrayList list = new ArrayList();
		ServletContext context = getServletContext();

		String dirName =context.getRealPath("Gallery/");
		String paramname=null;
		String file=null;
		String name=null,at1=null,at2=null,at3=null,at4=null,descr=null,image=null,use=null;
		String bin = "";
		FileInputStream fs=null;
 
		File file1 = null;
			
		
		try {
			
			MultipartRequest multi = new MultipartRequest(request, dirName,	10 * 1024 * 1024); // 10MB

			Enumeration params = multi.getParameterNames();
			while (params.hasMoreElements()) 
			{
				paramname = (String) params.nextElement();
				if(paramname.equalsIgnoreCase("name"))
				{
					name=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("at1"))
				{
					at1=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("at2"))
				{
					at2=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("at3"))
				{
					at3=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("at4"))
				{
					at4=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("use"))
				{
					use=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("desc"))
				{
					descr=multi.getParameter(paramname);
				}
				if(paramname.equalsIgnoreCase("userImage"))
				{
					image=multi.getParameter(paramname);
				}
				
			}
			
					
			int f = 0;
	Enumeration files = multi.getFileNames();	
	while (files.hasMoreElements()) 
	{
		paramname = (String) files.nextElement();
		if(paramname.equals("d1"))
		{
			paramname = null;
		}
		
		if(paramname != null)
		{
			f = 1;
			image = multi.getFilesystemName(paramname);
			String fPath = context.getRealPath("Gallery\\"+image);
			file1 = new File(fPath);
			fs = new FileInputStream(file1);
			list.add(fs);
			
			
				
		String ss=fPath;
		FileInputStream fis = new FileInputStream(ss);
		StringBuffer sb1=new StringBuffer();
		 int i = 0;
         while ((i = fis.read()) != -1) {
                 if (i != -1) {
                       //System.out.println(i);
						 String hex = Integer.toHexString(i);
						// session.put("hex",hex);
						 sb1.append(hex);
						// sb1.append(",");
						
    String binFragment = "";
    int iHex;
 

    for(int i1= 0; i1 < hex.length(); i1++){
        iHex = Integer.parseInt(""+hex.charAt(i1),16);
        binFragment = Integer.toBinaryString(iHex);

        while(binFragment.length() < 4){
            binFragment = "0" + binFragment;
        }
        bin += binFragment;
		//System.out.print(bin);
		}
                 }
			
			
    }
			
			
		}		
	}
	
	        FileInputStream fs1 = null;
            //name=dirName+"\\Gallery\\"+image;
			int lyke=0;
			//String as="0";
			
				String query1="select * from tags where tags='"+at1+"' "; 
				Statement st1=connection.createStatement();
				ResultSet rs1=st1.executeQuery(query1);
				 if ( rs1.next() )
					{}else{
				PreparedStatement ps1=connection.prepareStatement("insert into tags(tags) values(?)");
								  ps1.setString(1,at1);
			
			   				 	  ps1.executeUpdate();
					}
					
					
					String query2="select * from tags where tags='"+at2+"' "; 
					Statement st2=connection.createStatement();
					ResultSet rs2=st2.executeQuery(query2);
				 	if ( rs2.next() )
						{}else{
					PreparedStatement ps2=connection.prepareStatement("insert into tags(tags) values(?)");
								  	  ps2.setString(1,at2);
			
			   				 	  	  ps2.executeUpdate();
						}
						
						
					String query3="select * from tags where tags='"+at3+"' "; 
					Statement st3=connection.createStatement();
					ResultSet rs3=st3.executeQuery(query3);
				 	if ( rs3.next() )
						{}else{
					PreparedStatement ps3=connection.prepareStatement("insert into tags(tags) values(?)");
								  	  ps3.setString(1,at3);
			
			   				 	  	  ps3.executeUpdate();
						}
						
						
						
						String query4="select * from tags where tags='"+at4+"' "; 
						Statement st4=connection.createStatement();
						ResultSet rs4=st4.executeQuery(query4);
				 		if ( rs4.next() )
							{}else{
						PreparedStatement ps4=connection.prepareStatement("insert into tags(tags) values(?)");
								  	  	  ps4.setString(1,at4);
			
			   				 	  	   	  ps4.executeUpdate();
							}
						
					
					    String strDate="",strTime="",dt="";
						
						SimpleDateFormat sdfDate = new SimpleDateFormat("dd/MM/yyyy");
						SimpleDateFormat sdfTime = new SimpleDateFormat("HH:mm:ss");

						Date now = new Date();
							
						strDate = sdfDate.format(now);
						strTime = sdfTime.format(now);
						dt = strDate + "   " + strTime;
					
			
			
			
						String keys = "ef50a0ef2c3e3a5f";
						byte[] keyValue = keys.getBytes();
						Key key = new SecretKeySpec(keyValue,"AES");
						Cipher c = Cipher.getInstance("AES");
						c.init(Cipher.ENCRYPT_MODE,key);
						String keyy = String.valueOf(keyValue);
						
						String encrypteddDesc= new String(Base64.encode(descr.getBytes()));
			
			
			
			
			
			
 				int rank=0,rate=0;
				
				String uname=(String)application.getAttribute("uname");

PreparedStatement ps=connection.prepareStatement("insert into images(uname,iname,at1,at2,at3,at4,uses,descr,image,rank,rate) values(?,?,?,?,?,?,?,?,?,?,?)");
				ps.setString(1,uname);
				ps.setString(2,name);
               	ps.setString(3,at1);
				ps.setString(4,at2);	
       			ps.setString(5,at3);
       			ps.setString(6,at4);
				ps.setString(7,use);
			    ps.setString(8,encrypteddDesc);
				
				ps.setBinaryStream(9, (InputStream)fs, (int)(file1.length()));
				
				ps.setInt(10,rank);
				ps.setInt(11,rate);
				
				
       if(f == 0)
			ps.setObject(6,null);
		else if(f ==7)
		{
			fs1 = (FileInputStream)list.get(0);
			ps.setBinaryStream(9,fs1,fs1.available());
		}	
			int x=ps.executeUpdate();
			
					int n=0;
				String query5="select * from images "; 
				Statement st5=connection.createStatement();
				ResultSet rs5=st5.executeQuery(query5);
				 while ( rs5.next() )
					{
					n=rs5.getInt(1);						
						}
			String sql6="insert into transactions(user,iname,dt,iid,type) values('"+uname+"','"+name+"','"+dt+"','"+n+"','upload')";
			Statement st6=connection.createStatement();
			st6.executeUpdate(sql6);
		
			
		%>
			<h3 class="style3"> Tweet Uploaded Successfully...</h3>
			  
<p align="center"><a href="U_UploadImages.jsp" class="style4">Back</a></p>
			  <%
			
				
		} 
		catch (Exception e) 
		{
			out.println(e.getMessage());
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
