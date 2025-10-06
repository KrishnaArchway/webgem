<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_vect_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_db                     = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=========================================================================
    // Process the form here.
    //=========================================================================
    l_sp = new wds_oracle_sp (l_db.get_base_connection()
                             , "frmASNBatch.submit"
                             , 12
                             );

    //Vector l_skus = new Vector ();
    // To Do.  Parse and load the sku parameters here.
    // (!) IDEA: Make a method in wds_xml_vect_page to do the standard parsing
    // for lists of SKU's.  Look to the Store Attributes implementations in the
    // mde_aol package to achieve this.

    l_sp.setString( "list_skus");
  //l_sp.setArray(  l_skus);
    l_sp.setArray(       wds_utils.deDupVector( l_page.getParameterREArray( "SKU_LIST", "([\n\r\t,]+)")));
    l_sp.setStringBlank( l_page.getParameterString( "COST_CENTER"));
    l_sp.setStringBlank( l_page.getParameterString( "OWNER"));
    l_sp.setStringDrop(  l_page.getParameterString( "STAKE_HOLDER"),  wds_form.f_null_option);
    l_sp.setStringDrop(  l_page.getParameterString( "BUSINESS_UNIT"), wds_form.f_null_option);
    l_sp.setStringBlank( l_page.getParameterString( "RFS_DATE"));
    l_sp.setArray(       l_page.getParameterArray(  "TYPE_"));
    l_sp.setArray(       l_page.getParameterArray(  "ACTION_",        wds_form.f_null_option));
    l_sp.setArray(       l_page.getParameterArray(  "EMAIL_",         wds_form.f_null_option));

    int l_iIdxCode = l_sp.setOutInt();
    int l_iIdxMsg  = l_sp.setOutString();
    
    if( l_page.isDebug()) l_out.println( "<pre>" + l_sp.exec_str() + "</pre>");
    l_sp.execute();
    
    int    l_iSQLCode = l_sp.getOutInt( l_iIdxCode);   // 19
    String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg); // 20

    if( l_page.isDebug())
        l_out.println( "<h2>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h2>");

    l_page.process_error( l_out, l_iSQLCode, l_SQLMsg, "Close", "javascript:window.close();");

    if( l_iSQLCode == 0)
        wds_html_page.forwardRawURL( session, request, response, l_out, l_SQLMsg);

    //=========================================================================
    // Close the page up
    //=========================================================================
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
//catch( wds_matrix_exception e)
//{
//    //=========================================================================
//    // This will trap any of the matrix and vector functions used in loading
//    // the form.
//    //=========================================================================
//    String l_errMsg = e.getMessage();
//    l_out.println( "<div class=\"known-exception-text\">");
//    if( l_errMsg.indexOf( "|") != -1)
//    {
//        Vector l_messages = wds_utils.split( l_errMsg, "|");
//        l_out.println( "<ul>");
//        for( int i = 0; i < l_messages.size(); ++i)
//            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
//        l_out.println( "</ul>");
//
//    }
//    else
//        l_out.println( l_errMsg);
//    l_out.println( "</div>");
//
//    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
//    l_out.add_skin();
//}
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    l_out.println( "<h2>wds_xml_session_exception</h2>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    wds_html_page.forwardURL( session, request, response, out, "logon.jsp");
    l_out.add_skin();
}
catch( Exception e)
{
    l_out.println( "<h2>System Error</h2>");
    l_out.println( "<div class=\"known-exception-text\">"
                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
                 + "</div>");
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    l_out.add_skin();
    wds_properties.GetProperties().process_exception_email( e, "action_custom_action_view");
}
finally
{
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
