
<%@page import="com.dbcon.Queries"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String u=request.getParameter("mobile");

try
{
ResultSet r=Queries.getExecuteQuery("select count(*) from request where mobile='"+u+"'");
int c=0;
while(r.next()){
    c=r.getInt(1);
} 
if(c==0){
int i=Queries.getExecuteUpdate("insert into request values(null,'"+u+"','waiting','waiting')");

if(i>0){
    %>
    <script type="text/javascript">
        window.alert("Your request sent to admin\n wait for mobile number verification..!!");
        window.location="EmpLogin.jsp";
    </script>
    
    <%
}else{
 %>
    <script type="text/javascript">
        window.alert("Request Sent Failed..!!");
        window.location="EmpLogin.html";
    </script>
    
    <%
}
}else{

ResultSet rq=Queries.getExecuteQuery("select * from request where mobile='"+u+"'");
if(rq.next()){

String status=rq.getString("status");
String empid=rq.getString("empid");

if(status.equals("Verified")){
session.setAttribute("empid",empid);
response.sendRedirect("EmpHome.jsp");
    
}else if(status.equals("Failed")){
%>
    <script type="text/javascript">
        window.alert("Your Mobile Number Verification Failed\nStatus: Not Exist ..!!");
        window.location="EmpLogin.jsp";
    </script>
    
    <%
}else{
%>
    <script type="text/javascript">
        window.alert("Your Verification is waiting at Admin \n Please wait..!!");
        window.location="EmpLogin.jsp";
    </script>
    
    <%
}
}
}
}catch(Exception e){
    out.println(e);
}
%>