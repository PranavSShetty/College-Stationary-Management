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
<%@ include file="facultytab.html" %>
<p align="center">&nbsp;</p>
<p align="center">&nbsp;</p>

<p align="center">
  <%@ include file="db.jsp" %> 
  Request Details </p>
<table width="868" border="1" align="center">
  <tr bgcolor="#999999">
    <td width="86"><span class="style4">Item name </span></td>
    <td width="96"><span class="style4">Quantity</span></td>
    <td width="78"><span class="style4">Purpose</span></td>
    <td width="69"><span class="style4">status</span></td>
    <td width="65"><span class="style4">Dept</span></td>
	  <td width="73"><span class="style4">sender</span></td>
      <td width="122"><span class="style4">Dispatch Status</span> </td>
      <td width="133"><span class="style4">Received Status</span></td>
      <td width="88">&nbsp;</td>
  </tr>
  
  <% 
  String sender=(String)session.getAttribute("email");
  rst=stmt.executeQuery("select * from request where sender='"+sender+"'");
  while(rst.next()){
  
   %>
    <form action="" method="post">
  
  <tr bgcolor="#003399">
  <td><span class="style3"><%= rst.getString(1) %></span></td>
    <td><span class="style3"><%= rst.getString(2) %></span></td>
    <td><span class="style3"><%= rst.getString(3) %></span></td>
    <td><span class="style3"><%= rst.getString(4) %></span></td>
	  <td><span class="style3"><%= rst.getString(6) %></span></td>
	   <td><span class="style3"><%= rst.getString(7) %></span></td>
       <td><span class="style3"><%= rst.getString(8) %></span></td>
       <td><p class="style3"><%= rst.getString(9) %></p>
       <p class="style3">
         <select name="rstatus">
           <option>Received</option>
           <option>Not yet Received</option>
         </select>
       </p></td>
	   
       <td>
	   <input name="id" type="hidden" value="<%= rst.getString(5) %>" />
	   <input type="submit" name="Submit" value="Submit" /></td>
  </tr>
    </form>
  <% } %>
</table>


<%



if(request.getParameter("Submit")!=null){
try{
String r1=request.getParameter("rstatus");
int x=stmt.executeUpdate("update request set receivedstatus='"+r1+"' where id='"+request.getParameter("id")+"' and dispatchstatus='Dispatched'");
if(x!=0){

%>
<script>
alert("Request Updated Successfully");
window.open("viewstatus.jsp","_self");
</script>
<%

}else{

%>
<script>
alert("Item not yet dispatched please wait for dispatch");

</script>
<%

}

}catch(Exception e){
out.print("error"+e);

}
}
 %>



<%



if(request.getParameter("Reject")!=null){
try{
int x=stmt.executeUpdate("update request set item_status='Rejected' where id='"+request.getParameter("id")+"'");
if(x!=0){

%>
<script>
alert("Request Updated Successfully");
window.open("viewstatus.jsp","_self");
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
