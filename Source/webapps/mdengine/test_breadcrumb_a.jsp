<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
</script>
<%
//=================================================================================  
// Breadcrumb Test - Bob Lindemann
//
//
//=================================================================================
String l_client = "1";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_parm_page l_page = new wds_xml_parm_page(session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");

    String l_to   = "";
	String l_from = "";

    if( l_page.parameterExists("TO")  ) l_to   = l_page.getParameterString( "TO" );
    if( l_page.parameterExists("FROM")) l_from = l_page.getParameterString( "FROM" );
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");
    
    l_page.addCustomPageBreadCrumbs( l_out , "BCtest_A" , "BC test A" , "test_breadcrumb_a.jsp?x=x" );

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");
    
	if( l_page.parameterExists("TO"))
    	l_out.println( "<div class=\"screen-description\">" + "Breadcrumb Test A (" + l_from + "-->" + l_to + ")</div>");
	else
    	l_out.println( "<div class=\"screen-description\">" + "Breadcrumb Test A" + "</div>");

    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");                            
											 
    wds_form l_form = new wds_form ( l_out, "main", "");

	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					  + "'test_breadcrumb_a.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, true); dalert('x3');\""
					  ;

    wds_element l_e = null;
    l_form.add( l_e = new wds_checkbox( l_form, false, "Self Test", "self_test", "", false)); 
	l_e.setMoreAttrib( l_onChange );
  
    //=====================================================================
    // Add the Buttons
    //=====================================================================
    if( l_page.isDebug() ) l_out.println( "<h3>Add the Buttons</h3>" );

    l_form.addButton( "back" , "Back" , "", "", "history.go( -1);");
    l_form.addButton( "A"    , "A"    , "", "","location.href = 'test_breadcrumb_a.jsp?TO=A&FROM=A'");
    l_form.addButton( "B"    , "B"    , "", "","location.href = 'test_breadcrumb_b.jsp?TO=B&FROM=A'");
    l_form.addButton( "C"    , "C"    , "", "","location.href = 'test_breadcrumb_c.jsp?TO=C&FROM=A'");
    l_form.addButton( "D"    , "D"    , "", "","location.href = 'test_breadcrumb_d.jsp?TO=D&FROM=A'");
    l_form.addButton( "E"    , "E"    , "", "","location.href = 'test_breadcrumb_e.jsp?TO=E&FROM=A'");
    l_form.addButton( "F"    , "F"    , "", "","location.href = 'test_breadcrumb_f.jsp?TO=F&FROM=A'");

	l_form.render_all();

    //=========================================================================
    // Close the page up
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Close the page up</h3>" );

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
