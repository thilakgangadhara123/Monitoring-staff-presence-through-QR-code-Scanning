
<%@page import="com.dbcon.Queries"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
String u=request.getParameter("username");
String p=request.getParameter("password");

try
{
 
  ResultSet r=Queries.getExecuteQuery("select * from admin where username='"+u+"'and password='"+p+"'");
if(r.next()){
    %>
    <script type="text/javascript">
        window.alert("Login Successful..!!");
        window.location="AdminHome.jsp";
    </script>
    
    <%
}else{
 %>
    <script type="text/javascript">
        window.alert("Login Failed..!!");
        window.location="index.html";
    </script>
    
    <%
}

}catch(Exception e){
    out.println(e);
}
%>