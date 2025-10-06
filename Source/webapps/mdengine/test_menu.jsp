<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>

<script  src="csjs/client.js"><b></b></script>
<script  src="csjs/wds_dhtml.js"><b></b></script>
<style type="text/css">
.table-dump td
, .table-dump th
{
    font-size: 7pt;
    font-family: Arial;
    border: 1px solid black;
    padding: 3px;
}
</style>

<%
wds_xml_properties.initialize( getServletConfig());
wds_stream    l_out = new wds_jspstream (out);
wds_oracle_sp l_sp1 = null;
wds_oracle_sp l_sp  = null;
    
try
{
    //=========================================================================
    // Default or get the logon name
    //=========================================================================
    String l_logon_name = "AOL_ADM";
    if( request.getParameter( "LOGON_NAME") != null)
        l_logon_name = request.getParameter( "LOGON_NAME");

    //=========================================================================
    // Create a form to test it.
    //=========================================================================
    wds_form l_form = new wds_form (l_out, "fmain", "test_menu.jsp");
    l_form.add( new wds_text( l_form, false, "Logon Name", "logon_name", l_logon_name, true, 30, 30));
    l_form.render_all();
    
    //=========================================================================
    // Set the context to get the menu
    //=========================================================================
    l_sp1 = new wds_oracle_sp ("wg_api_pkg.set_context", 1);
    l_sp1.setString( l_logon_name);
    //l_sp1.dump( l_out);
    l_sp1.execute();
    
    //=========================================================================
    // Now get the menu
    //=========================================================================
    l_sp = new wds_oracle_sp (l_sp1, "wg_api_pkg.get_wg_menu", 1);
    l_sp.setOutCursor();
    //l_sp.dump( l_out);
    l_sp.execute();

    wds_query l_menu = l_sp.getQuery();
    //l_out.println( "<h1>Got Menu!</h1>");
    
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
    //l_xml_menu.htmlXmlOut( l_out);
    
    //=========================================================================
    //=========================================================================
    wds_xml_doc l_xml_menu_doc = l_xml_menu.get_wds_xml_doc();
    l_xml_menu_doc.transform( wds_properties.GetProperties().http_base() + "/xlt/xml_menu.xlt", out);

    l_out.println( "<h1>Ref Cursor Returns</h1>");
    l_menu.dump( l_out);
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
