<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function onPageLoad()
{
    dalert( 'loading page');
    document.f1.STOCK_NUMBER.focus();
}
</script>
<%
String l_client         = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - Search Page</div>");
    
    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    
    //l_out.println( "<h1>Hello World</h1>");
    
    wds_form l_form = new wds_form (l_out, "f1", "action_custom_asn_sku_search_p.jsp");
    
    //l_form.add( new wds_text( l_form, false, "Please enter the Item Number", "stock_number", "", true, 20));
    l_form.add( new wds_frm_txt( l_form, "Please Enter the Item Number. No Special Characters. Upper Case Letters and Numbers Only. 20 Characters max."));
    String l_sku = "";
    if( l_page.parameterExists( "STOCK_NUMBER"))
        l_sku = l_page.getParameterString( "STOCK_NUMBER");
    wds_srch_base l_sb = null;
    l_form.add( l_sb = new wds_srch_text( l_form, false, "Item Number", "STOCK_NUMBER", l_sku, true, 20
                                        , "631"
                                        , "45"
                                        , ""
                                        , "STOCK_NUMBER"
                                        ));
    //l_sb.setMainMoreAttrib( " onKeyPress=\"this.value = this.value.toUpperCase();\" onKeyUp=\"this.value = this.value.toUpperCase();\" ");
    l_sb.setMainMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
    //l_form.add( new wds_hidden( l_form, "I", "e60f7a2b18ea3ca9505b0558a2df67afed2670405f16f612bbc8d1d6a9436f93aaa3491e6c2ad3f3ce092566f531b8bec88b50f402d201fe"));
    //l_form.add( new wds_hidden( l_form, "SCRN_ID", "319"));
    //l_form.add( new wds_hidden( l_form, "AID", "1017"));
    
    l_form.addButton( "new_sku",   "Create Set-up of a New Item"
                    , "action_custom_asn_sku_search_p.jsp"
                    ,  "");
    l_form.addButton( "new_sku2",  "Continue Set-up of an Item"
                    , "action_custom_asn_sku_search_p.jsp"
                    ,  "");
    l_form.addButton( "clone_sku", "Clone an Existing Item"
                    , "action_custom_asn_sku_search_p.jsp"
                    , "");
    l_form.addButton( "repl_sku",  "Replenish an Existing Item"
                    , "action_custom_asn_sku_search_p.jsp"
                    , "");
    l_form.addButton( "edit_sku",  "Edit an Existing Item"
                    , "action_custom_asn_sku_search_p.jsp"
                    , "");
    
    l_form.add( new wds_hidden( l_form, wds_form.f_button_field, "submit"));
    l_form.useLinks();
    
    l_form.setStackButtons( true);
    l_form.render_all();
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    //wds_htmlstream l_hstr = new wds_htmlstream ();
    //l_hstr.print( l_out.str());
    //l_out.print( l_hstr.str());
        
    l_page.bottom();
    l_out.add_skin( l_page.session());
}
//=============================================================================
//=============================================================================
// JSP EXCEPTION HANDLING: Not part of the application logic
//=============================================================================
//=============================================================================
catch( wds_xml_session_exception e)
{
    l_out.println( "<h2>Session Terminated</h2>");
    wds_html_page.clientSideTimedRedirect( l_out, mde_action_base.m_logon_page, 2);
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>wds_xml_session_exception</h2>");
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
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
