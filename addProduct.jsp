<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
<style type="text/css">
<!--
body {
	background-color: #CCCCCC;
}
body,td,th {
	color: #000033;
}
.style1 {
	font-size: 24px;
	font-weight: bold;
	font-family: "Times New Roman", Times, serif;
}
.style3 {color: #FFFF00; font-weight: bold; }
.style4 {	color: #FFFFFF;
	font-weight: bold;
}
-->
</style>
<script type="text/javascript">
function validate()
{
 var a= document.forms["form1"]["s1"].value;
 var b= document.forms["form1"]["s2"].value;
 var c= document.forms["form1"]["s3"].value;
 var d= document.forms["form1"]["s4"].value;


if(a=="")
 {
 alert("college name must be filled out");
 return false;
 }
 else if(b=="")
 {
 alert(" Address must be filled out");
 return false;
 } 
 else if(c=="")
 {
 alert(" email must be filled out");
 return false;
 } 
 else if(d=="")
 {
 alert(" phone number must be filled out");
 return false;
 } 

 else{
 return true;
 }
 
 }</script>
</head>

<body>
<%@ include file="admintabs.jsp" %>
<%@ include file="db.jsp" %>
<div align="center" class="style1">
  <p>&nbsp;</p>

  <p>Add new Product </p>
</div>
<form id="form1" name="form1" method="post" action="">
  <table width="584" border="1" align="center">
  
    <tr>
      <td><div align="right">Product name </div></td>
      <td><input name="s1" type="text" id="s2" value="" required/></td>
    </tr>
    
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="Add Product"  required/></td>
    </tr>
  </table>
</form>
<p>&nbsp;</p>
<table width="138" border="1" align="center">
  <tr bgcolor="#999999">
    <td width="128"><span class="style4">Product List </span></td>
  </tr>
  <% 
  
  rst=stmt.executeQuery("select * from product");
  while(rst.next()){
  
   %>
  <form action="" method="post">
    <tr bgcolor="#003399">
      <td><span class="style3"><%= rst.getString(1) %></span></td>
    </tr>
  </form>
  <% } %>
</table>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){


String s1=request.getParameter("s1");


try{
int x=stmt.executeUpdate("insert into product (pname) values('"+s1+"')");
if(x!=0){
%>
<script>
alert("Product added Successfully");
window.open("addProduct.jsp","_self");
</script>
<%
}

}catch(Exception e){
out.print(e);

}
}
 %>

</body>
</html>
