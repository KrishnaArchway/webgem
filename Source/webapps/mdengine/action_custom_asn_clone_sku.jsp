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

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    
    //l_out.println( "<h1>Hello World</h1>");
    
    l_db   = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku = l_page.getParameterString( "STOCK_NUMBER");
    if( l_page.isDebug()) l_out.println( "<h4>l_sku: " + l_sku + "</h4>");    
    
    l_out.println( "<div class=\"screen-description\">" 
                 + "Advanced Shipping Notice (ASN) / Item Maintenance Screen <BR>"
                 + "Clone Item" 
                 + "</div>");
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    //=========================================================================
    // Create the form
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h2>CP1</h2>");    
    wds_form l_form = new wds_form(l_out, "main", "action_custom_asn_clone_sku_p.jsp"); 
    
    l_form.add( new wds_text(  l_form, true,  "Existing Item Number","stock_number",             "", true,  20));
    l_form.add( new wds_text(  l_form, true,  "Existing Item Status","status",                   "", true,  20 ));
    l_form.add( new wds_int(   l_form, true,  "Existing Item Advanced Shipping Notice (ASN) Number", "curr_asn_nomenclauter_id", "", true,  12 ));
    l_form.add( new wds_utext( l_form, false, "New Item Number","new_stock_number","", true,  20 ));
    l_form.add( new wds_text(  l_form, false, "New Description", "new_description","", true,  40, 60));
    
    //=========================================================================   
    // Load the form
    //=========================================================================   
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h2>CP2</h2>");    
    wds_query l_load_value = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNClonePage.load_form", l_sku, "[NOT USED]");
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");    
    if( l_page.isDebug()) l_load_value.dump( l_out);
    if( l_load_value.num_rows() > 1)
        throw new wds_matrix_exception ("Stock number returned too many rows: " + l_load_value.num_rows());
    if( l_load_value.num_rows() == 0)
        throw new wds_matrix_exception ("Stock number not found.");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    
    l_form.load_values( l_load_value);
    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    l_form.addButton( "continue",   "Continue",      "", "");
    l_form.addButton( "back",       "Back",          "", "", "history.go( -1);");
     
    l_form.render_all();
	l_out.println("<script>document.main.NEW_STOCK_NUMBER.focus();</script>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
    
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
catch( wds_matrix_exception e)
{
    //=========================================================================
    // This will trap any of the matrix and vector functions used in loading
    // the form.
    //=========================================================================
    String l_errMsg = e.getMessage();
    l_out.println( "<div class=\"known-exception-text\">");
    if( l_errMsg.indexOf( "|") != -1)
    {
        Vector l_messages = wds_utils.split( l_errMsg, "|");
        l_out.println( "<ul>");
        for( int i = 0; i < l_messages.size(); ++i)
            l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
        l_out.println( "</ul>");
        
    }
    else
        l_out.println( l_errMsg);
    l_out.println( "</div>");

    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>&nbsp;&nbsp;");
    l_out.add_skin();
}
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
    if( l_db != null)
       l_db.close();
}
%>
