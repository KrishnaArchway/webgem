<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function processSelectAll( p_form)
{
    dalert( 'processSelectAll');

    on = new Boolean(false);

    if( document.main.SelectAll.value == 'Select All' )
    {
        on = true;
        document.main.SelectAll.value = 'Clear All';
    }
    else
    {
        on = false;
        document.main.SelectAll.value = 'Select All';
    }

    var l_prefix = 'cb_PROFILES_EXCEPT_';

    for( i=0; i<document.main.length; i++   )
    {
        var l_elem = document.main.elements[i]; 

        if( l_elem.name.length > l_prefix.length )
        {
            if( l_elem.name.substring( 0, l_prefix.length) == l_prefix )
            {
                var l_name_selected = l_prefix + l_elem.name.substring( l_prefix.length,l_elem.name.length);
            
                document.main[ l_name_selected ].checked = on;
            }
        }
    }

    return '';
}
</script>
<%
//=================================================================================  
// Inactive Shipment Maint - SOW_30248_05_Inactive_Shipment_Screen.doc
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

    String l_store            = l_page.getParameterString( "STORE"            );
    String l_date_range       = l_page.getParameterString( "DATE_RANGE"       );
    String l_job_number       = l_page.getParameterString( "JOB_NUMBER"       );
    String l_partner_id       = l_page.getParameterString( "PARTNER_ID"       );
    String l_ship_inactive_id = l_page.getParameterString( "SHIP_INACTIVE_ID" );
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");
    
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "AOLIS_Profiles"
                                   , "Reinstate Specific Profiles"
                                   , "action_custom_reinstate_shipments_specific_page.jsp"
	                               + "?STORE="            + l_store
	                               + "&DATE_RANGE="       + l_date_range
	                               + "&JOB_NUMBER="       + l_job_number
	                               + "&PARTNER_ID="       + l_partner_id
	                               + "&SHIP_INACTIVE_ID=" + l_ship_inactive_id
                                   );

    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    l_out.println( "<div class=\"screen-description\">Reinstate Specific Profiles</div>");

    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");                            

    wds_form l_form = new wds_form ( l_out, "main", "action_custom_reinstate_shipments_specific_page_p.jsp");
  
    //=============================================================================
    // Initialize the vectors
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Initialize the vectors</h3>");

    Vector l_profiles_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmAOLInactiveShipment.pkg_profile_lov", l_partner_id);
    if( l_page.isDebug()) l_page.dump( l_out, "Profiles", l_profiles_lov );

    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");                            
    
    l_form.add( new wds_text    ( l_form, true , "Store"     , "STORE"               , l_store         , false, 20));
    l_form.add( new wds_text    ( l_form, true , "Date Range", "DATE_RANGE"          , l_date_range    , false, 20));
    l_form.add( new wds_text    ( l_form, true , "Job Number", "JOB_NUMBER"          , l_job_number    , false, 20));
    l_form.add( new wds_text    ( l_form, true , "Profiles"  , "ALL_PROFILE_FLAG"    , "ALL"           , false, 20));
    l_form.add( new wds_frm_txt ( l_form,        "Exceptions", "wds-frm-txt-normal"));        
    l_form.add( new wds_hidden  ( l_form                     , "SHIP_INACTIVE_ID"    , l_ship_inactive_id ));
    l_form.add( new wds_hidden  ( l_form                     , "PARTNER_ID"          , l_partner_id       ));
    
    l_form.add( new wds_cb_values ( l_form, false, "" , "profiles_except", "", false, l_profiles_lov));
    
    //=====================================================================
    // Add the Buttons
    //=====================================================================
    if( l_page.isDebug() ) l_out.println( "<h3>Add the Buttons</h3>" );

    l_form.addButton( "reinstate_all_selected","Reinstate All Selected" ,"" ,"");
    l_form.addButton( "SelectAll"             , "Select All"            ,"" ,"" , "processSelectAll( document.main );");
    l_form.addButton( "back"                  , "Back"                  ,"" ,"" , "history.go( -1);");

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
