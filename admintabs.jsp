


<!DOCTYPE html>
<html>
<head>
<style>
html{
height:100%;
}
#grad1 {
  height: 800px;
  background-color: red; /* For browsers that do not support gradients */
  background-image: linear-gradient(white, black); /* Standard syntax (must be last) */
}
ul {
  list-style-type: none;
  margin: 0;
  padding: 0;
  overflow: hidden;
  background-color: #333;
}

li {
  float: left;
  border-right:1px solid #bbb;
}

li:last-child {
  border-right: none;
}

li a {
  display: block;
  color: white;
  text-align: center;
  padding: 14px 16px;
  text-decoration: none;
}

li a:hover:not(.active) {
  background-color: #111;
}

.active {
  background-color: #4CAF50;
}
body {
	
  background-color: white; /* For browsers that do not support gradients */
  background-image: linear-gradient(white, black); /* Standard syntax (must be last) */
}
.style1 {
	font-size: 24px;
	font-weight: bold;
}

#customers {
  font-family: "Trebuchet MS", Arial, Helvetica, sans-serif;
  border-collapse: collapse;
  width: 100%;
   table-layout: fixed;
  width: 100%;
}

#customers td, #customers th {
  border: 1px solid #ddd;
  padding: 8px;
  
}

#customers tr:nth-child(even){background-color: #f2f2f2;}

#customers tr:hover {background-color: #ddd;}

#customers th {
  padding-top: 12px;
  padding-bottom: 12px;
  text-align: left;
  background-color: #4CAF50;
  color: white;
}


* {box-sizing: border-box;}
body {font-family: Verdana, sans-serif;}
.mySlides {display: none;}
img {vertical-align: middle;}

/* Slideshow container */
.slideshow-container {
  max-width: 1000px;
  position: relative;
  margin: auto;
}

/* Caption text */
.text {
  color: #f2f2f2;
  font-size: 15px;
  padding: 8px 12px;
  position: absolute;
  bottom: 8px;
  width: 100%;
  text-align: center;
}

/* Number text (1/3 etc) */
.numbertext {
  color: #f2f2f2;
  font-size: 12px;
  padding: 8px 12px;
  position: absolute;
  top: 0;
}

/* The dots/bullets/indicators */
.dot {
  height: 15px;
  width: 15px;
  margin: 0 2px;
  background-color: #bbb;
  border-radius: 50%;
  display: inline-block;
  transition: background-color 0.6s ease;
}

.active {
  background-color: #717171;
}

/* Fading animation */
.fade {
  -webkit-animation-name: fade;
  -webkit-animation-duration: 1.5s;
  animation-name: fade;
  animation-duration: 1.5s;
}

@-webkit-keyframes fade {
  from {opacity: .4} 
  to {opacity: 1}
}

@keyframes fade {
  from {opacity: .4} 
  to {opacity: 1}
}

/* On smaller screens, decrease text size */
@media only screen and (max-width: 300px) {
  .text {font-size: 11px}
}

</style>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1"></head>
<body>
<p class="style1">&nbsp;</p>
<p class="style1"> College Stationery Management
</p>
<ul>
  <li><a class="active" href="admintabs.jsp">Home</a></li>
  

                             <li><a href="addProduct.jsp">Add Product</a></li>
                            <li><a href="addnewfaculty.jsp">Add Lecture</a></li>
                            <li><a href="adminviewlecturer.jsp">View Lectures </a></li>
                             
							<li><a href="adminviewstatus.jsp">View Requests</a></li>
							<li><a href="viewfeedback.jsp">Feedbacks</a></li>
							 
                            
  <li style="float:right"><a href="index.html">Logout</a></li>
</ul>


</body>
</html>
