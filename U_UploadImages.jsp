<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>User Upload Image Details</title>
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
.style5 {font-size: 36px; color: #000000; }
.style6 {color: #000000}
-->
</style>


<script language="javascript" type="text/javascript">

function valid()
{

var na1=document.s.name.value;
if(na1=="")

{
alert("Please Enter Image Name");
document.s.name.focus();
return false;
}

var na4=document.s.at1.value;
if(na4=="")

{
alert("Please Enter First Image tag");
document.s.at1.focus();
return false;
}

var na5=document.s.at2.value;
if(na5=="")

{
alert("Please Enter Second Image tag");
document.s.at2.focus();
return false;
}

var na7=document.s.at3.value;
if(na7=="")

{
alert("Please Enter Third Image tag");
document.s.at3.focus();
return false;
}

var na8=document.s.at4.value;
if(na8=="")

{
alert("Please Enter Fourth Image tag");
document.s.at4.focus();
return false;
}

var na3=document.s.use.value;
if(na3=="")

{
alert("Please Enter Image Usage");
document.s.use.focus();
return false;
}

var na2=document.s.desc.value;
if(na2=="")

{
alert("Please Enter Image Description");
document.s.desc.focus();
return false;
}

var na6=document.s.image.value;
if(na6=="")

{
alert("please choose image");
document.s.image.focus();
return false;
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
        
		<h2><span class="style3">User Upload Tweet Details</span></h2>
		
		
 <form name="s" method="post" enctype="multipart/form-data" action="U_UploadImages1.jsp" onSubmit="return valid()">
	
	<table height="351" align="center">
	
	<tr>
	<td height="39" bgcolor="#99FF99">
	  <span class="style5"><font size="+1">Tweet Name:* </font> </span></td>
	<td bgcolor="#99FF99"><input name="name" type="text" id="name" style="width:100%"></td>
	</tr>
	
	<tr>
	  <td height="47" bgcolor="#99FF99"><span class="style6"><font size="+1">Tag Name1:*</font></span></td>
	  <td bgcolor="#99FF99"><input name="at1" type="text"  style="width:100%" /></td>
	  </tr>
	<tr>
	  <td height="39" bgcolor="#99FF99"><span class="style6"><font size="+1">Tag Name2:*</font></span></td>
	  <td bgcolor="#99FF99"><input name="at2" type="text" style="width:100%" /></td>
	  </tr>
	
	<tr>
	  <td height="46" bgcolor="#99FF99"><span class="style6"><font size="+1">Tag Name3:*</font></span></td>
	  <td bgcolor="#99FF99"><input name="at3" type="text" style="width:100%" /></td>
	  </tr>
	  
	<tr>
	  <td height="42" bgcolor="#99FF99"><span class="style6"><font size="+1">Tag Name4:*</font></span></td>
	  <td bgcolor="#99FF99"><input name="at4" type="text" style="width:100%" /></td>
	  </tr>
	  
	<tr>
	<td bgcolor="#99FF99">
	  <span class="style5"><font size="+1">Tweet Uses:*</font> </span></td>
	<td bgcolor="#99FF99"><span class="style6">
	  <label>
	   <textarea name="use" cols="30" rows="5" id="use" style="width:100%" type="text"></textarea>
	  </label>
	</span></td>
	</tr>
	 
	<tr>
	<td bgcolor="#99FF99">
	  <span class="style5"><font size="+1">Tweet Description :*</font> </span></td>
	<td bgcolor="#99FF99"><span class="style6">
	  <label>
	  <textarea name="desc" cols="30" rows="5"  id="desc" style="width:100%"></textarea>
	  </label>
	</span></td>
	</tr>
	
	  
	<tr>
	<td bgcolor="#99FF99">
	  <span class="style5"><font size="+1">Choose File:*</font> </span></td>
	<td bgcolor="#99FF99">
	  <span class="style6">
	<input type="file" id="userImage" name="image" style="width:100%" onChange="readURL(this);" >
	<br />
	<img src="images/imgicon.png" width="61" height="34" /></span></td>
	</tr>
	
	<tr>
	<td height="60" bgcolor="#99FF99"><span class="style6"></span></td>
	<td bgcolor="#99FF99"><span class="style6">
	  <input type="submit" value="Encrypt And Upload" id="button1">
	  <input type="reset" value="clear">
	</span></td>
			</tr>
	</table>	
	</td>
	</tr>
	</table>
	
	</form>
  
          <div class="clr"></div>
          <p align="right"><a href="U_Main.jsp">Back</a></p>
		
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
