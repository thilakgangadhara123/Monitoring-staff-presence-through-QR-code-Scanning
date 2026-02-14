

<%@page import="com.dbcon.Queries"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
String empid=request.getParameter("empid");
String designation=request.getParameter("designation");
String fname=request.getParameter("fname");
String lname=request.getParameter("lname");
String email=request.getParameter("email");
String mobile=request.getParameter("mobile");
String address=request.getParameter("address");
try{
    ResultSet r=Queries.getExecuteQuery("select count(*) from employee where mobile='"+mobile+"'");
    int c=0;
    while(r.next()){
        c=r.getInt(1);
        }
if(c==0){
  int i=Queries.getExecuteUpdate("insert into employee values(null,'"+empid+"','"+designation+"','"+fname+"','"+lname+"','"+email+"','"+mobile+"','"+address+"','waiting')");
  if(i>0){
      %>
    <script type="text/javascript">
        window.alert("Data Submitted Successful..!!");
        window.location="AddEmployee.jsp";
    </script>
    
    <%
  }else{
 %>
    <script type="text/javascript">
        window.alert("Data Submission Failed..!!");
        window.location="AddEmployee.jsp";
    </script>
    
    <%
}  
}else{
%>
    <script type="text/javascript">
        window.alert("Mobile Number Already Exist Try With Other..!!");
        window.location="AddEmployee.jsp";
    </script>
    
    <%
}
}catch(Exception e){
   out.println(e); 

}

%>