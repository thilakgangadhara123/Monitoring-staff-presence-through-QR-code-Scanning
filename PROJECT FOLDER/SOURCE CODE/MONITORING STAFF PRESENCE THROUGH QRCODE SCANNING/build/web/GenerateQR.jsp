<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.dbcon.DBCon"%>
<%@page import="java.io.InputStream"%>
<%@page import="java.io.ByteArrayInputStream"%>
<%@page import="javax.imageio.ImageIO"%>
<%@page import="java.io.ByteArrayOutputStream"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="com.dbcon.Queries"%>
<%@page import="java.awt.image.BufferedImage"%>
<%@page import="java.io.File"%>
<%@page import="com.google.zxing.BarcodeFormat"%>
<%@page import="com.google.zxing.client.j2se.MatrixToImageWriter"%>
<%@page import="com.google.zxing.MultiFormatWriter"%>
<%@page import="com.google.zxing.common.BitMatrix"%>
<%@page import="java.util.HashMap"%>
<%@page import="com.google.zxing.qrcode.decoder.ErrorCorrectionLevel"%>
<%@page import="com.google.zxing.EncodeHintType"%>
<%@page import="java.util.Map"%>
<%
String id=request.getParameter("id");


try{
    ResultSet r=Queries.getExecuteQuery("select * from employee where id='"+id+"'");
    if(r.next()){
        String empid=r.getString("empid");
        String designation=r.getString("designation");
        String fname=r.getString("firstname");
        String lname=r.getString("lastname");
        String email=r.getString("email");
        String address=r.getString("address");
        String mobile=r.getString("mobile");
        
                
       String qrCodeData=empid;
       //String filepath="C:\\Users\\KishanVenky\\Documents\\NetBeansProjects\\Employee_Attendance_Using_QRScan\\web\\QR_images\\"+empid+".png";
       String CharSet="UTF-8";
       Map<EncodeHintType,ErrorCorrectionLevel> hintMap=new  HashMap<EncodeHintType,ErrorCorrectionLevel>();

       hintMap.put(EncodeHintType.ERROR_CORRECTION,ErrorCorrectionLevel.L);
       BitMatrix matrix;
            matrix = new MultiFormatWriter().encode(
                    new String(qrCodeData.getBytes(CharSet),CharSet),
                    BarcodeFormat.QR_CODE,200,200,hintMap);
       //MatrixToImageWriter.writeToFile(matrix,filepath.substring(filepath.lastIndexOf(".")+1),new File(filepath));
       BufferedImage bm=MatrixToImageWriter.toBufferedImage(matrix);
       
       ByteArrayOutputStream baos = new ByteArrayOutputStream();
ImageIO.write(bm, "png", baos);
InputStream is=new ByteArrayInputStream(baos.toByteArray());

Connection c=DBCon.getCon();
//PreparedStatement pst=c.prepareStatement("insert into qrimage values(null,'"+empid+"',?)");
PreparedStatement pst=c.prepareStatement("update employee set qrcode=? where id='"+id+"'");
pst.setBlob(1, is);
int i=pst.executeUpdate();
if(i>0){
   %>
    <script type="text/javascript">
        window.alert("QR code Generated..!!");
        window.location="ViewEmployee.jsp";
    </script>
    
    <%
}else{
%>
    <script type="text/javascript">
        window.alert("Generate QRcode Failed..!!");
        window.location="ViewEmployee.jsp";
    </script>
    
    <%
}
    }
    
        }catch(Exception e){
            System.out.println(e);
        }

%>