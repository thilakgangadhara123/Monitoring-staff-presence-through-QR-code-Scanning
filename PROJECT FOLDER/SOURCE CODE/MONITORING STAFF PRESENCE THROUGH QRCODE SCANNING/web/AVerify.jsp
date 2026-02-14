

<%@page import="com.dbcon.Queries"%>
<%@page import="java.sql.*"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%
String mobile=request.getParameter("mobile");
String rid=request.getParameter("rid");
try{
    ResultSet r=Queries.getExecuteQuery("select * from employee where mobile='"+mobile+"'");
    if(r.next()){
  String empid=r.getString("empid");
  int i=Queries.getExecuteUpdate("update request set empid='"+empid+"',status='Verified' where id='"+rid+"'");
  if(i>0){
      %>
    <script type="text/javascript">
        window.alert("Verified Successful..!!");
        window.location="ViewRequest.jsp";
    </script>
    
    <%
  }else{
 %>
    <script type="text/javascript">
        window.alert("Data Updating Failed..!!");
        window.location="ViewRequest.jsp";
    </script>
    
    <%
}  
}else{
Queries.getExecuteUpdate("update request set empid='NotExist',status='Failed' where id='"+rid+"'");
 %>
    <script type="text/javascript">
        window.alert("Mobile Number Not Exist\n Status Verification Failed..!!");
        window.location="ViewRequest.jsp";
    </script>
    
    <%
}
}catch(Exception e){
   out.println(e); 

}

%>