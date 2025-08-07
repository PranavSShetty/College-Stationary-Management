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
  Request Details </p>
<table width="968" border="1" align="center">
  <tr bgcolor="#999999">
    <td width="116"><span class="style4">Item name </span></td>
    <td width="67"><span class="style4">Quantity</span></td>
    <td width="54"><span class="style4">Purpose</span></td>
    <td width="43"><span class="style4">status</span></td>
    <td width="61"><span class="style4">Dept</span></td>
	  <td width="177"><span class="style4">sender</span></td>
	  <td width="163"><span class="style4">Dispatch Status</span> </td>
      <td width="90"><span class="style4">Received Status</span></td>
	 <td width="139">&nbsp;</td>
  </tr>
  
  <% 
  
  rst=stmt.executeQuery("select * from request ");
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
	    <td><p class="style3"><%= rst.getString(8) %></p>
        <p class="style3">
          <select name="dstatus">
            <option>Dispatched</option>
            <option>Arrived</option>
          </select>
          <input type="submit" name="Update" value="Update" />
        </p></td>
       <td><span class="style3"><%= rst.getString(9) %></span></td>
	   <td>
	   <input name="id" type="hidden" value="<%= rst.getString(5) %>" />
      <input type="submit" name="Accept" value="Accept" />
      <input type="submit" name="Reject" value="Reject" /></td>
  </tr>
    </form>
  <% } %>
</table>


<%



if(request.getParameter("Accept")!=null){
try{
int x=stmt.executeUpdate("update request set item_status='Accepted' where id='"+request.getParameter("id")+"' ");
if(x!=0){

%>
<script>
alert("Request Updated Successfully");
window.open("adminviewstatus.jsp","_self");
</script>
<%

}

}catch(Exception e){
out.print("error"+e);
}
}
 %>

<%



if(request.getParameter("Update")!=null){
try{
int x=stmt.executeUpdate("update request set dispatchstatus='"+request.getParameter("dstatus")+"' where id='"+request.getParameter("id")+"' and item_status='Accepted'");
if(x!=0){

%>
<script>
alert("Request Updated Successfully");
window.open("adminviewstatus.jsp","_self");
</script>
<%

}else{

%>
<script>
alert("Item not yet accepted please accept the Item Request");

</script>
<%

}

}catch(Exception e){
out.print("Item not yet accepted please accept the Item Request");

}
}
 %>

<%



if(request.getParameter("Reject")!=null){
try{
int x=stmt.executeUpdate("delete from request where id='"+request.getParameter("id")+"'");
if(x!=0){

%>
<script>
alert("Request Updated Successfully");
window.open("adminviewstatus.jsp","_self");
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
