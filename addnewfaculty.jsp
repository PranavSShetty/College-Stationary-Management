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
<%@ include file="admintabs.jsp" %>
<%@ include file="db.jsp" %>
<div align="center" class="style1">
  <p>&nbsp;</p>

  <p>Add new Lecturer </p>
</div>
<form id="form1" name="form1" method="post" action="">
  <table width="584" border="1" align="center">
  
    <tr>
      <td><div align="right">Lecturer name </div></td>
      <td><input name="s1" type="text" id="s2" value="" required/></td>
    </tr>
   
    <tr>
      <td><div align="right">Department</div></td>
      <td><select name="s2">
        <option>CSE</option>
        <option>ISE</option>
        <option>ECE</option>
      </select>
      </td>
    </tr>
    <tr>
      <td><div align="right">email</div></td>
      <td><input type="email" name="s3" required/></td>
    </tr>
    <tr>
      <td><div align="right">password</div></td>
      <td><input type="password" name="s4" required/></td>
    </tr>
	 <tr>
      <td><div align="right">phone</div></td>
      <td><input type="text" name="s5"  pattern="[0-9]{10}" title="10 digit phone number"  required/></td>
    </tr>
    
    <tr>
      <td>&nbsp;</td>
      <td><input type="submit" name="Submit" value="Add Lecturer"  required/></td>
    </tr>
  </table>
</form>
<p>&nbsp;</p>

<% 
if(request.getParameter("Submit")!=null){


String s1=request.getParameter("s1");
String s2=request.getParameter("s2");
String s3=request.getParameter("s3");
String s4=request.getParameter("s4");
String s5=request.getParameter("s5");

try{
int x=stmt.executeUpdate("insert into faculty (name,dept,email,password,phone) values('"+s1+"','"+s2+"','"+s3+"','"+s4+"','"+s5+"')");
if(x!=0){
%>
<script>
alert("lecturer added Successfully");
</script>
<%
}

}catch(Exception e){
out.print("this lecturer is already exist");

}
}
 %>

</body>
</html>
