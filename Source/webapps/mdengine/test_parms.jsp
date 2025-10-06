<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
wds_stream    l_out = new wds_jspstream (out);
wds_oracle_sp l_sp1 = null;
wds_oracle_sp l_sp  = null;
    
try
{
    out.println( "<h1>Application Parameters</h1>");
    out.println( "<h4>Application Release Timestamp: 2014-05-30T20:33:22 B</h1>");
    
    //l_out.println( "<table cellpadding=\"0\" style=\"border 1px solid black;\">");
    //Enumeration params = getServletConfig().getInitParameterNames();
    //while (params.hasMoreElements()) 
    //{
    //    String param = (String) params.nextElement();
    //    String value = getServletConfig().getInitParameter(param);
    //    l_out.println( "<tr><th>" + param + "</th><td>" + value + "</td></tr>");
    //}
    //l_out.println( "</table>");

    wds_xml_properties.initialize( getServletConfig());
    wds_properties.GetProperties().dump( l_out);
    
    wds_stream l_mail = new wds_sstream ();
    l_mail.println( "This is a body of a test email");
    wds_xml_properties l_prop = (wds_xml_properties)wds_properties.GetProperties();
    Exception l_excp = (Exception)new wds_properties_exception ("Test Exception");
    if( l_prop.send_exception_email())
    {
        l_mail.dumpStackTrace( l_excp);
        l_out.println( "<h3>Sending Test Exception Email</h3>");
        l_prop.process_exception_email( l_mail, l_excp);
    }
    else
        l_out.println( "<h3>Not Testing Email: send_exception_email is false</h3>");
        
    //=========================================================================
    // Set the context to get the menu
    //=========================================================================
    l_sp1 = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
    l_sp1.setString( "AOL_ADM");
    l_sp1.dump( l_out);
    l_sp1.execute();
    
    //=========================================================================
    // Now get the menu
    //=========================================================================
    l_sp = new wds_oracle_sp (l_sp1, "wg_api_pkg.get_wg_menu", 1);
    l_sp.setOutCursor();
    l_sp.dump( l_out);
    l_sp.execute();

    wds_query l_menu = l_sp.getQuery();
    l_out.println( "<h1>Got Menu!</h1>");
    l_out.println( "<style type=\"text/css\">");
    l_out.println( ".table-dump td");
    l_out.println( ", .table-dump th");
    l_out.println( "{");
    l_out.println( "    font-size: 7pt;");
    l_out.println( "    font-family: Arial;");
    l_out.println( "    border: 1px solid black;");
    l_out.println( "    padding: 3px;");
    l_out.println( "}");
    l_out.println( "</style>");
    l_menu.dump( l_out);
    
    //=========================================================================
    // Encrypt the presentation_id
    //=========================================================================
    for( int i = 0; i < l_menu.num_rows(); ++i)
    {
        wds_col l_col = l_menu.col( i, 8);
        if( !l_col.getString().equals( "0"))
            l_col.changeValue( wds_utils.encrypt( "WG_PRESENTATION_ID=" + l_col.getString()));
    }
    
    //=========================================================================
    // Create an HTML document
    //=========================================================================
    wds_xml_query l_xml_menu = new wds_xml_query (l_menu);
    l_xml_menu.htmlXmlOut( l_out);
}
catch( Exception e)
{
    l_out.println( "<h2>Exception</h2>");
    l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
    l_out.println( "<pre>");
    l_out.dumpStackTrace( e);
    l_out.println( "</pre>");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_sp1 != null)
        l_sp1.closeConnection();
}    
%>
