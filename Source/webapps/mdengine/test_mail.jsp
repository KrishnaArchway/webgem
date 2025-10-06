<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.html.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
wds_stream    l_out = new wds_jspstream (out);
    
try
{
    out.println( "<h1>Test Mail Script</h1>");

        
    wds_properties_interface l_properties = wds_properties.GetProperties();
    
    Vector l_attachments = new Vector ();
    wds_mail            l_wds_mail   = new wds_mail ();

    l_attachments.add( l_properties.upload_dir() + File.separator + "x.txt");
    l_attachments.add( l_properties.upload_dir() + File.separator + "help.gif");
    l_attachments.add( l_properties.upload_dir() + File.separator + "red_dot.gif");
    
    l_wds_mail.sendAttachements
    ( l_properties.smtp_host()
    , l_properties.smtp_port()
    , "denglish@comspec-intnl.com"
    , "David English"
    , "denglish@comspec-intnl.com"
    , "An email with attachments"
    , "This is the body of the email"
    , l_attachments);
}
catch( Exception e)
{
    l_out.println( "<h2>Exception</h2>");
    l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
    l_out.println( "<pre>");
    l_out.dumpStackTrace( e);
    l_out.println( "</pre>");
}
%>
