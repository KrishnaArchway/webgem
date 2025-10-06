<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,org.w3c.dom.*
,java.io.*" %>
<script >
<!--
//=============================================================================
// Inputs will come in groups of six per row.
//
// 0. V_AOL_PROFILE_ID_X     - This is the AOL_PROFILE_ID for the row.
//
// 1. V_LAST_ROM_PER_DISP_X  - This is the rom per display value before the user
//                             altered it (if he altered it)
//
// 2. V_ROM_PER_DISP_X       - This is the rom per display value after the user
//                             altered it (if he altered it)
//
// 3. V_LAST_ACTIVE_X        - This is the valid_flag value before the user
//                             altered it (if he altered it)
//
// 4. V_IS_ACTIVE_X          - This will be "Y" if the checkbox is checked else "N"
//
// 5. V_ACTIVE_X             - This the checkbox element and will set V_IS_ACTIVE_X
//                             to "Y" when it is checked else "N"
//
//=============================================================================
function verifyFields( p_form)
{
    var i              = 0;
    var l_num_per_line = 6;
    var l_num_buttons  = 3;
    var l_errs         = new Array ();
    var l_iRow         = 1;    
    
    dalert( 'action_custom_rom_profile_update_request::varifyFields');
    dalert( 'p_form.elements.length: ' + p_form.elements.length);
    dalert( 'l_ParentROMsIncluded: ' + l_ParentROMsIncluded);
    if( l_ParentROMsIncluded == 'Yes')
    {
        dalert( 'l_ParentROMsIncluded: was Yes');
        alert( 'Update of ROMs is not allowed when the parent profile is marked as "ROMs Included"');
        return false;
    }
    else
    {
        for( i = 0; i < (p_form.elements.length - l_num_buttons); i += l_num_per_line)
        {
            dalert( 'row ' + l_iRow);
            var l_ROM_PER_DISP = p_form.elements[ l_num_per_line * i + 2];
            dalert( 'l_ROM_PER_DISP.value.length: ' + l_ROM_PER_DISP.value.length);
            if( l_ROM_PER_DISP.value.length == 0)
                l_errs.push( 'On Row ' + l_iRow + ' "ROM Per Display" needs to be filled out');
            if( !isNumeric( l_ROM_PER_DISP.value))
                l_errs.push( 'On Row ' + l_iRow + ' "ROM Per Display" is not an integer value');
            l_iRow++;
        }
    }
    dalert( 'action_custom_rom_profile_update_request.jsp');

    if( l_errs.length > 0)
    {
        dalert( 'l_errs.length: ' + l_errs.length);
        alert( '   - ' + l_errs.join( '\r\n   - ') + '\r\n\r\nPlease correct and resubmit.');
        return false;
    }
    return true; // This means that you can send this form.
}
-->
</script>
<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) SKU - This is the STOCK_NUMBER value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client         = "195";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_aol_profile_id = l_page.getParameterString( "AOL_PROFILE_ID");
    if( l_page.isDebug()) l_out.println( "<h4>l_aol_profile_id: " + l_aol_profile_id + "</h4>");

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Update ROMs Screen</div>");

    l_page.session().popAdjustList( 3);
    l_page.addCustomPageBreadCrumbs( l_out
                                   , "ACRPUR"
                                   , "Update ROMs Screen"
                                   , "action_custom_rom_profile_update_request.jsp"
                                   + "?AID="    + request.getParameter( "AID")
                                   + "&I="      + request.getParameter( "I")
                                   + "&PRES_ID" + request.getParameter( "PRES_ID")
                                   );
    l_out.println( "<br/>");

    //=========================================================================
    //=========================================================================
    // Get the header information
    //=========================================================================
    //=========================================================================
    wds_query l_vector = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                   , "frmAOLPackageProfile.aol_packages_search_id"
                                                   , l_aol_profile_id);
    l_out.println( "<script language=\"Javascript\">");
    l_out.println( "var l_ParentROMsIncluded = '" + l_vector.col( 0, 6).getString() + "';");
    l_out.println( "</script>");
    Vector l_partners = wds_utils.split( l_vector.col( 0, 9).getString(), "|");
    l_vector.col( 0, 9).changeValue( "");
    if( l_page.isDebug()) l_vector.dump( l_out, "l_vector");
    wds_xml_query l_vector_xml_query = new wds_xml_query (l_vector);
    wds_xml_doc   l_vector_xml_doc   = l_vector_xml_query.get_wds_xml_doc();

    //=========================================================================
    // Here, we are going to make one of the columns have nested sub-nodes.
    //=========================================================================
    Element  l_root          = l_vector_xml_doc.getDocumentElement();
    Element  l_partner_list  = l_vector_xml_doc.createElement( "partners");
    for( int i = 0; i < l_partners.size(); ++i)
    {
        Text    l_textNode = l_vector_xml_doc.createTextNode( (String)l_partners.get( i));
        Element l_partner  = l_vector_xml_doc.createElement( "partner");
        l_partner.appendChild( l_textNode);
        l_partner_list.appendChild( l_partner);
    }
    l_root.appendChild( l_partner_list);

    if( l_page.isDebug()) l_vector_xml_doc.dump( l_out, "l_vector_xml_doc");
    String l_tx_file1 = l_page.properties().http_base() + "/xlt/action_cutom_package_profile_record.xlt";
    if( l_page.isDebug()) l_out.println( "<h5>l_tx_file1</h5><pre>" + l_tx_file1 + "</pre>");
    l_vector_xml_doc.transform( l_tx_file1, l_out.getWriter());

    //=========================================================================
    //=========================================================================
    // The the main matrix information.
    //=========================================================================
    //=========================================================================
    wds_query l_profiles = wds_oracle_sp.get_cursor_1( l_db.get_base_connection()
                                                     , "frmAOLPackageProfile.rom_profile_matrix"
                                                     , l_aol_profile_id);
    if( l_page.isDebug()) l_profiles.dump( l_out, "l_profiles");
    wds_xml_query l_profiles_xml_query = new wds_xml_query (l_profiles);
    wds_xml_doc   l_profiles_xml_doc   = l_profiles_xml_query.get_wds_xml_doc();

    //=========================================================================
    // Here, we are going to make one of the columns have nested sub-nodes.
    //=========================================================================
    //if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    Element  l_root2          = l_profiles_xml_doc.getDocumentElement();
    l_root2.setAttribute( "return_url", l_page.session().get_next_to_last_bc_url());
    //if( l_page.isDebug()) l_out.println( "<h4>CP101</h4>");
	NodeList l_root2_children = l_root2.getChildNodes();
    //if( l_page.isDebug()) l_out.println( "<h4>CP102</h4>");
	Element  l_rows          = (Element)l_root2_children.item( 1);
    //if( l_page.isDebug()) l_out.println( "<h4>CP103</h4>");
	NodeList l_rows_children = l_rows.getChildNodes();
    //if( l_page.isDebug()) l_out.println( "<h4>CP104</h4>");
    for( int i = 0; i < l_rows_children.getLength(); ++i)
    {
        //if( l_page.isDebug()) l_out.println( "<h4>CP105: " + i + "</h4>");
	    Element  l_row          = (Element)l_rows_children.item( i);
        //if( l_page.isDebug()) (new wds_xml_node( (Node)l_row)).dump( l_out, 0);
        //if( l_page.isDebug()) l_out.println( "<h4>CP106</h4>");
	    NodeList l_row_children = l_row.getChildNodes();
        //if( l_page.isDebug()) l_out.println( "<h4>CP107: " + l_row_children.getLength() + "</h4>");
        
        Element  l_col          = (Element)l_row_children.item( 4);
        //if( l_page.isDebug()) l_out.println( "<h4>CP108</h4>");
        NodeList l_rom_partners = l_col.getChildNodes();
        //if( l_page.isDebug()) l_out.println( "<h4>CP109</h4>");
        Text     l_textVal      = (Text)l_rom_partners.item( 0);
        //if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
        //if( l_page.isDebug()) (new wds_xml_node( (Node)l_textVal)).dump( l_out, 0);
        //if( l_page.isDebug()) l_out.println( "<h4>CP111</h4>");

        Vector l_vec_rom_partners = wds_utils.split( l_textVal.getNodeValue(), "|");
        //if( l_page.isDebug()) l_out.println( "<h4>CP112</h4>");
        Element l_elem_partners = l_profiles_xml_doc.createElement( "partners");
        //if( l_page.isDebug()) l_out.println( "<h4>CP113</h4>");
        for( int j = 0; j < l_vec_rom_partners.size(); ++j)
        {
            //if( l_page.isDebug()) l_out.println( "<h4>CP114</h4>");
            Text    l_text        = l_profiles_xml_doc.createTextNode( (String)l_vec_rom_partners.get( j));
            //if( l_page.isDebug()) l_out.println( "<h4>CP115</h4>");
            Element l_elem_partner = l_profiles_xml_doc.createElement( "partner");
            //if( l_page.isDebug()) l_out.println( "<h4>CP116</h4>");
            l_elem_partner.appendChild( l_text);
            //if( l_page.isDebug()) l_out.println( "<h4>CP117</h4>");
            l_elem_partners.appendChild( l_elem_partner);
        }
                        
        //if( l_page.isDebug()) l_out.println( "<h4>CP118</h4>");
        (new wds_xml_node( (Node)l_col)).removeChildren();
        //if( l_page.isDebug()) l_out.println( "<h4>CP119</h4>");
        l_col.appendChild( l_elem_partners);
        //if( l_page.isDebug()) l_out.println( "<h4>CP120</h4>");

        //Text    l_textNode = l_vector_xml_doc.createTextNode( (String)l_partners.get( i));
        //Element l_partner  = l_vector_xml_doc.createElement( "partner");
        //l_partner.appendChild( l_textNode);
        //l_partner_list.appendChild( l_partner);
    }

    if( l_page.isDebug()) l_profiles_xml_doc.dump( l_out, "l_profiles_xml_doc");
    String l_tx_file2 = l_page.properties().http_base() + "/xlt/action_cutom_package_profile_roms.xlt";
    if( l_page.isDebug()) l_out.println( "<h5>l_tx_file2</h5><pre>" + l_tx_file2 + "</pre>");
    l_profiles_xml_doc.transform( l_tx_file2, l_out.getWriter());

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
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
