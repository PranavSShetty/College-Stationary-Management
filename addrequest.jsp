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
<%@ include file="facultytab.html" %>
<%@ include file="db.jsp" %>
<div align="center" class="style1">
  <p>&nbsp;</p>

  <p>Add new Request </p>
</div>
<form id="form1" name="form1" method="post" action="">
  <table width="584" border="1" align="center">
  
    <tr>
      <td><div align="right">Item  name </div></td>
      <td><select name="s1">
	  <% rst=stmt.executeQuery("select * from product");
	  while(rst.next()){
	   %>
        <option><%= rst.getString(1) %></option>
		
		<% } %>
      </select></td>
    </tr>
    <tr>
      <td><div align="right">Quantity</div></td>
      <td><input name="s2" type="text" id="s3" required/></td>
    </tr>
    <tr>
      <td><div align="right">Purpose</div></td>
      <td><textarea name="s3" required></textarea></td>
    </tr>
    
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="Send Item Request"  required/></td>
    </tr>
  </table>
  
</form>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){


String s1=request.getParameter("s1");
String s2=request.getParameter("s2");
String s3=request.getParameter("s3");
String email=(String)session.getAttribute("email");
String dept=(String)session.getAttribute("dept");
try{
int x=stmt.executeUpdate("insert into request(itemname,quantity,purpose,dept,sender)  values('"+s1+"','"+s2+"','"+s3+"','"+dept+"','"+email+"')");
if(x!=0){

out.print("request sent  Successfully");
}

}catch(Exception e){
out.print(e);

}
}
 %>

</body>
</html>
