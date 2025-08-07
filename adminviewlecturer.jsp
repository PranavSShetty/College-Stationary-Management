<%@ page contentType="text/html; charset=iso-8859-1" language="java" import="java.sql.*" errorPage="" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1" />
<title>Untitled Document</title>
<style type="text/css">
<!--
.style3 {color: #FFFF00; font-weight: bold; }
.style4 {
	color: #FFFFFF;
	font-weight: bold;
}
-->
</style>
</head>

<body>
<%@ include file="admintabs.jsp" %>
<p align="center">&nbsp;</p>
<p align="center">&nbsp;</p>

<p align="center">
  <%@ include file="db.jsp" %> 
  Faculty Details </p>
<table width="669" border="1" align="center">
  <tr bgcolor="#999999">
    <td width="128"><span class="style4">Lecturer name </span></td>
    <td width="125"><span class="style4">Dept</span></td>
    <td width="94"><span class="style4">Email</span></td>
    <td width="94"><span class="style4">Password</span></td>
    <td width="94"><span class="style4">Phone</span></td>
	  <td width="94"><span class="style4">ID</span></td>
	 <td width="148">&nbsp;</td>
  </tr>
  
  <% 
  
  rst=stmt.executeQuery("select * from faculty");
  while(rst.next()){
  
   %>
    <form action="" method="post">
  
  <tr bgcolor="#003399">
  <td><span class="style3"><%= rst.getString(1) %></span></td>
    <td><span class="style3"><%= rst.getString(2) %></span></td>
    <td><span class="style3"><%= rst.getString(3) %></span></td>
    <td><span class="style3"><%= rst.getString(4) %></span></td>
	  <td><span class="style3"><%= rst.getString(5) %></span></td>
	   <td><span class="style3"><%= rst.getString(6) %></span></td>
	   <td>
	   <input name="id" type="hidden" value="<%= rst.getString(6) %>" />
      <input type="submit" name="delete" value="Delete" /></td>
  </tr>
    </form>
  <% } %>
</table>


<%



if(request.getParameter("delete")!=null){
try{
int x=stmt.executeUpdate("delete from faculty where id='"+request.getParameter("id")+"'");
if(x!=0){

%>
<script>
alert("lecturer added Successfully");
window.open("adminviewlecturer.jsp","_self");
</script>
<%

}

}catch(Exception e){
out.print("error"+e);
}
}
 %>

</body>
</html>
