
<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>
<%@page import="java.util.Random"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
   <head>
      <!-- basic -->
      <meta charset="utf-8">
      <meta http-equiv="X-UA-Compatible" content="IE=edge">
      <!-- mobile metas -->
      <meta name="viewport" content="width=device-width, initial-scale=1">
      <meta name="viewport" content="initial-scale=1, maximum-scale=1">
      <!-- site metas -->
      <title>Employee</title>
      <meta name="keywords" content="">
      <meta name="description" content="">
      <meta name="author" content="">
      <!-- bootstrap css -->
      <link rel="stylesheet" href="css/bootstrap.min.css">
      <!-- style css -->
      <link rel="stylesheet" href="css/style.css">
      <!-- Responsive-->
      <link rel="stylesheet" href="css/responsive.css">
      <!-- fevicon -->
      <link rel="icon" href="images/fevicon.png" type="image/gif" />
      <!-- Scrollbar Custom CSS -->
      <link rel="stylesheet" href="css/jquery.mCustomScrollbar.min.css">
      <!-- Tweaks for older IEs-->
      <link rel="stylesheet" href="https://netdna.bootstrapcdn.com/font-awesome/4.0.3/css/font-awesome.css">
      <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/fancybox/2.1.5/jquery.fancybox.min.css" media="screen">
     
   </head>
   <!-- body -->
   <body class="main-layout">
      <!-- loader  -->
      <div class="loader_bg">
         <div class="loader"><img src="images/loading.gif" alt="#" /></div>
      </div>
      <!-- end loader 
      <div class="wrapper">
       end loader -->
    
      <div id="content">
         <!-- header -->
         <header>
            <!-- header inner -->
            <div class="header">
               <div class="container-fluid">
                  <div class="row">
                     <div class="col-xl-3 col-lg-3 col-md-3 col-sm-3 col logo_section">
                        <div class="full">
                           <div class="center-desk">
                             <div class="logo">
                                  <h1 style="color:white;">MONITORING STAFF PRESENCE THROUGH QRCODE SCANNING</h1>
                              </div>
                           </div>
                        </div>
                     </div>
                     <div class="col-xl-9 col-lg-9 col-md-9 col-sm-9">
                        <ul class="btn">
                           <li><a href="AdminHome.jsp">Home</a></li>
                           <li><a href="AddEmployee.jsp">Add Employee</a></li>
                            <li class="down_btn"><a href="ViewEmployee.jsp">View & generate QR</a></li>
                            <li><a href="ViewRequest.jsp">View Request</a></li>
                             <li><a href="ViewAttendance.jsp">View Attendance</a></li>
                              <li><a href="index.html">Logout</a></li>
                             
                          
                        </ul>
                     </div>
                  </div>
               </div>
            </div>
         </header>
         <!-- end header inner -->
         <!-- end header -->
         <!-- banner -->
         <div id="myCarousel" class="carousel slide banner_main" data-ride="carousel">
            <ol class="carousel-indicators">
               <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
               <li data-target="#myCarousel" data-slide-to="1"></li>
              
            </ol>
            <div class="carousel-inner">
               <div class="carousel-item active">
                  <div class="container-fluid">
                     <div class="carousel-caption">
                        
                            <center>
                                <h1 style="color:white">View All Employees List</h1>
                            <table border="1">
    <tr>
        <th>Emp_id</th>
        <th>Designation</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Email</th>
        <th>Mobile</th>
        <th>Address</th>
        <th>Generate_QR Code</th>
        <th>Actions</th>
    </tr>
                           <%
                           try{
                           
                           ResultSet r=Queries.getExecuteQuery("select * from employee");
                           while(r.next()){
                               String qr_code=r.getString("qrcode");
                               %>
    <tr>
        <td><%=r.getString("empid")%></td>
        <td><%=r.getString("designation")%></td>
        <td><%=r.getString("firstname")%></td>
        <td><%=r.getString("lastname")%></td>
        <td><%=r.getString("email")%></td>
        <td><%=r.getString("mobile")%></td>
        <td><%=r.getString("address")%></td>
        <%if(qr_code.equals("waiting")){%>
        <td><a href="GenerateQR.jsp?id=<%=r.getString("id")%>">Generate</a></td>
        <%}else{
%>
<td><img src="view.jsp?id=<%=r.getString("id")%>" width="100" height="100"></td>
<%
}%>
        <td><a href="Delete.jsp?id=<%=r.getString("id")%>">Delete</a></td>
    
    </tr>
    <%
                           }
                           
                           }catch(Exception e){
                               System.out.println(e);
                           }
                           %>
                            </table>
                            </center>
                        
                     </div>
                  </div>
               </div>
             
            </div>
            
         </div>
         <!-- end banner -->
         <!--
         <div id="about"  class="about">
            <div class="container-fluid">
               <div class="row d_flex">
                  <div class="col-md-5">
                     <div class="about_img">
                        <figure><img src="images/about_img.jpg" alt="#"/></figure>
                     </div>
                  </div>
                  <div class="col-md-7">
                     <div class="titlepage">
                        <h2>Admin <span class="blu">Login</span></h2>
                        <form action="AdminAction.jsp" method="post">
                        <table>
                            <tr><th>UserName: </th><td><input type="text" name="username" required></td></tr>
                            <tr><th>Password: </th><td><input type="password" name="password" required></td></tr>
                            <tr><th> </th><td><input type="submit" value="Login"> <input type="reset" value="Reset"></td></tr>
                        </table>
                        </form>
                        
                        
                     </div>
                  </div>
               </div>
            </div>
         </div>
          -->
        
        
       </div>
      <div class="overlay"></div>
      <!-- Javascript files-->
      <script src="js/jquery.min.js"></script>
      <script src="js/popper.min.js"></script>
      <script src="js/bootstrap.bundle.min.js"></script>
      <script src="js/jquery-3.0.0.min.js"></script>
      <!-- sidebar -->
      <script src="js/jquery.mCustomScrollbar.concat.min.js"></script>
      <script src="js/custom.js"></script>
      <script type="text/javascript">
         $(document).ready(function() {
             $("#sidebar").mCustomScrollbar({
                 theme: "minimal"
             });
         
             $('#dismiss, .overlay').on('click', function() {
                 $('#sidebar').removeClass('active');
                 $('.overlay').removeClass('active');
             });
         
             $('#sidebarCollapse').on('click', function() {
                 $('#sidebar').addClass('active');
                 $('.overlay').addClass('active');
                 $('.collapse.in').toggleClass('in');
                 $('a[aria-expanded=true]').attr('aria-expanded', 'false');
             });
         });
      </script>
      <script>
         $(document).ready(function() {
             $(".fancybox").fancybox({
                 openEffect: "none",
                 closeEffect: "none"
             });
         
             $(".zoom").hover(function() {
         
                 $(this).addClass('transition');
             }, function() {
         
                 $(this).removeClass('transition');
             });
         });
      </script>
      <script>
         // This example adds a marker to indicate the position of Bondi Beach in Sydney,
         // Australia.
         function initMap() {
           var map = new google.maps.Map(document.getElementById('map'), {
             zoom: 11,
             center: {
               lat: 40.645037,
               lng: -73.880224
             },
           });
         
           var image = 'images/maps-and-flags.png';
           var beachMarker = new google.maps.Marker({
             position: {
               lat: 40.645037,
               lng: -73.880224
             },
             map: map,
             icon: image
           });
         }
      </script>
      <!-- google map js -->
      <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyA8eaHt9Dh5H57Zh0xVTqxVdBFCvFMqFjQ&callback=initMap"></script>
      <!-- end google map js -->
   </body>
</html>

