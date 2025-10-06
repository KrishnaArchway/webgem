<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    p_form = document.pstmain;

    if(    (p_form.<%= wds_form.f_button_field %>.value == 'exit')
        && (!confirm( 'Are you sure you want to exit without saving?')))
        return 'Exit Ignored';
    
    if( p_force != null)
        return '';
        
    var l_err            = '';
    
    if(    (l_err.length == 0)
        && (p_form.<%= wds_form.f_button_field %>.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';
    
    return l_err;
}
function copyEmailAddresses( p_src, p_dest)
{
    var l_section = "V_SECTION_";
    dalert( 'CopyEmailAddresses: (' + p_src + ', ' + p_dest + ')');
    var l_form = document.main;
    var i = 0;
    dalert( 'CopyEmailAddresses: l_form.elements.length: ' + l_form.elements.length);

    //=========================================================================
    // Find the first and last colum that is the destination section
    //=========================================================================
    var l_iBeginDestIndex = -1;
    var l_iEndDestIndex   = -1;

    for( i = 0; i < l_form.elements.length; ++i)
    {
        //document.write( '<p>l_form.elements[' + i + '].name: ' + ( l_form.elements[ i] == null
        //                                                         ? 'l_form.element[ ' + i + '] is null '
        //                                                         : ( l_form.elements[ i].name == null
        //                                                           ? 'l_form.element[ ' + i + '].name is null '
        //                                                           : l_form.elements[ i].name
        //                                                           )
        //                                                         )
        //              );
        //document.write( '<p>l_form.elements[' + i + '].type: ' + ( l_form.elements[ i] == null
        //                                                         ? 'l_form.element[ ' + i + '] is null '
        //                                                         : ( l_form.elements[ i].type == null
        //                                                           ? 'l_form.element[ ' + i + '].type is null '
        //                                                           : l_form.elements[ i].type
        //                                                           )
        //                                                         )
        //              );
        
        //dalert( 'CopyEmailAddresses: i: ' + i + ' name: ' + l_form.elements[ i].name);
        if(    (l_form.elements[ i].name.length > l_section.length)
            && (l_form.elements[ i].name.substring( 0, l_section.length) == l_section)
            && (l_form.elements[ i].value == p_dest))
        {
            // This is a section hidden varible
            var l_number = l_form.elements[ i].name.substring( l_section.length, l_form.elements[ i].name.length);
            dalert( 'Destination Found number ' + l_number);

            if( l_iBeginDestIndex == -1)
                l_iBeginDestIndex = l_number;
            l_iEndDestIndex = l_number;
        }
    }

    dalert( 'CopyEmailAddresses: l_iBeginDestIndex: ' + l_iBeginDestIndex + ' l_iEndDestIndex: ' + l_iEndDestIndex);
    
    //=========================================================================
    // Clean up all of the currently set values in the destination section
    //=========================================================================
    var l_cleanIdx = 0;
    for( l_cleanIdx = parseInt( l_iBeginDestIndex); l_cleanIdx <= parseInt( l_iEndDestIndex); ++l_cleanIdx)
    {
        //dalert( 'clearing: ' + l_cleanIdx + ' l_iEndDestIndex: ' + l_iEndDestIndex);
        l_form[ ("V_EMAIL_TYPE_" + l_cleanIdx)].value = '<%= wds_form.f_null_option %>';
        l_form[ ("V_EMAIL_ADDR_" + l_cleanIdx)].value = '';
    }
    dalert( 'CopyEmailAddresses: Cleaning Destination slots complete');

    //=========================================================================
    // FInally, copy the values
    //=========================================================================
    var l_iDestBaseIndex = 0;
    for( i = 0; i < l_form.elements.length; ++i)
    {
        //dalert( 'CopyEmailAddresses(Write): i: ' + i + ' name: ' + l_form.elements[ i].name);
        if(    (l_form.elements[ i].name.length > l_section.length)
            && (l_form.elements[ i].name.substring( 0, l_section.length) == l_section)
            && (l_form.elements[ i].value == p_src))
        {
            // This is a section hidden varible
            var l_number = l_form.elements[ i].name.substring( l_section.length, l_form.elements[ i].name.length);
            dalert( 'Source Found number ' + l_number);
    
            if( l_form[ ("V_EMAIL_ADDR_" + l_number)].value.length != 0 )
            {
                dalert( 'Found non null entry l_iBeginDestIndex: ' + l_iBeginDestIndex + ' l_iDestBaseIndex: ' + l_iDestBaseIndex + 'email:' + l_form[ ("V_EMAIL_TYPE_" + l_number)].value + ':');
                var l_iDestPos = parseInt( l_iBeginDestIndex) + parseInt( l_iDestBaseIndex);
                dalert( 'Found non null entry in ' + l_number + ' l_iDestPos: ' + l_iDestPos + ' l_iEndDestIndex: ' + l_iEndDestIndex);
                if( l_iDestPos <= l_iEndDestIndex)
                {
                    dalert( 'Writing to slot ' + l_iDestPos);
                  //dalert( 'selectedIndex: ' + l_form[ ("V_EMAIL_TYPE_" + l_number)].selectedIndex);
                  //l_form[ ("V_EMAIL_TYPE_" + l_iDestPos)].options[ l_form[ ("V_EMAIL_TYPE_" + l_number)].selectedIndex].selected = true;
                    l_form[ ("V_EMAIL_TYPE_" + l_iDestPos)].selectedIndex = l_form[ ("V_EMAIL_TYPE_" + l_number)].selectedIndex;
                    l_form[ ("V_EMAIL_ADDR_" + l_iDestPos)].value         = l_form[ ("V_EMAIL_ADDR_" + l_number)].value;
                }
                else
                    alert( 'There are no slots available.');
            }
            l_iDestBaseIndex++;
        }
    }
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
String l_client         = "1";
int    l_num_comp_skus  = 20;

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp0  = null;
wds_oracle_sp   l_sp2  = null;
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
    String l_sku  = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");

    //=============================================================================
    // Screen Titls
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - E-Mail Page</div>");
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    wds_form l_form = new wds_form ( l_out, "f1", "");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    if( l_page.isDebug()) l_out.println( "<h3>CP4:" + l_show_changes + "</h3>");
    l_form.add( new wds_text(      l_form, true,  "Item Number", "stock_number", l_sku, false, 20));
    l_form.setSubmitButtonText( "");
    l_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    
    wds_form l_form2 = new wds_form ( l_out, "main", "action_custom_asn_email_page_p.jsp");
    l_form2.ShowChanges( l_show_changes.equals( "Y"));

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");
    
    //=====================================================================        
    // Get the list of sections in this page
    //=====================================================================        
    l_sp0 = new wds_oracle_sp( l_db.get_base_connection()
                             , "frmASNEmailPage.list_sections"
                             , 3);
    int l_iIdxCur  = l_sp0.setOutCursor();
    int l_iIdxCode = l_sp0.setOutInt();
    int l_iIdxErrm = l_sp0.setOutString();
    
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
    l_sp0.execute();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");
    
    if( l_sp0.getOutInt( l_iIdxCode) != 0)
        throw new wds_oracle_exception( "action_custom_asn_email_page.jsp : " + l_sp0.getOutString( l_iIdxErrm));
    
    wds_query l_selections_query = l_sp0.getQuery();
    if( l_page.isDebug()) l_out.println( "################  " + l_selections_query.num_cols());
    if( l_selections_query.num_cols() != 2)
        throw new wds_oracle_exception( "action_custom_asn_email_page.jsp : " + l_sp0.getOutString( l_iIdxErrm));
    
    //=====================================================================        
    // Create a matrix form.
    //
    // They key to this is that each column must append a number to it's
    // name for each element.  That number must start by 0, increment by 1
    // and be the same for all form elements.  When this is done, the
    // frame work will allow easy loading of matrix column vectors to be
    // passed into stored procedures in vector form.
    //
    // Please note that the VCHAR_ARRAY named type is the vector that will
    // be passed into the stored procedure.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");    
    Vector l_dd_email_type_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEmailPage.email_type_lov", l_mode);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
    
    if( l_page.isDebug()) l_out.println( "<h4>CP2</h4>");    
    
    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================
    
    //=====================================================================
    // Vector Definition for the matrix columns
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");    
    Vector l_columns = new Vector ();
    l_columns.add( "V_SECTION_");    // 0
    l_columns.add( "V_EMAIL_TYPE_"); // 1
    l_columns.add( "V_EMAIL_ADDR_"); // 2
    l_columns.add( "V_ID_");         // 3
    
    //=====================================================================
    // Create the matrix
    //=====================================================================
    //wds_query l_combined_qry = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmASNEmailPage.load_matrix_rows", l_sku, l_mode);
    //if( l_page.isDebug()) l_combined_qry.dump( l_out, "l_combined_qry");
    //wds_query l_new_matrix = new wds_query( 2, 0, l_combined_qry);
    //if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    //wds_query l_old_matrix = new wds_query( 2, 1, l_combined_qry);
    //if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    l_sp2 = new wds_oracle_sp ( l_db.get_base_connection()
                              , "frmASNEmailPage.load_matrix_rows"
                              , 6);
                     l_sp2.setString( l_sku);        
                     l_sp2.setString( l_mode);        
    int l_iNewCur2  = l_sp2.setOutCursor();
    int l_iOldCur2  = l_sp2.setOutCursor();
    int l_iIdxCode2 = l_sp2.setOutInt();
    int l_iIdxErrm2 = l_sp2.setOutString();

    if( l_page.isDebug()) l_sp2.dump( l_out);
    l_sp2.execute();
        
    if( l_sp2.getOutInt( l_iIdxCode2) != 0)
        throw new wds_matrix_exception( "** SQL ERROR: (" + l_sp2.getOutInt( l_iIdxCode2) + "): " + l_sp2.getOutString( l_iIdxErrm2));

    wds_query l_new_matrix = l_sp2.getQuery( 0, 0, l_iNewCur2);
    if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    wds_query l_old_matrix = l_sp2.getQuery( 0, 0, l_iOldCur2);
    if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");

    //=========================================================================
    // Compare every column in the matrix except for column 5 (start numbering
    // cols from zero)
    //=========================================================================
    if(    (l_show_changes.equals( "Y"))
        && (!l_new_matrix.compare( l_old_matrix, wds_utils.YNVector( "3", l_new_matrix.num_cols()))))
            l_out.println( "<div class=\"old-changed-values-text\">Values Changed!</div>");
    //=========================================================================
    
    if( l_columns.size() != l_new_matrix.num_cols())
        throw new wds_form_exception ("**UNEXPECTED: action_custom_asn_email_page.jsp: Matrix returns more columns then columns defined");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");
    
    //=====================================================================
    // Iterate matrix query results and create the form widget elements.
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_new_matrix.num_rows() + "</h4>");
    Vector l_c1 = new Vector ();
    Vector l_c2 = new Vector ();
    Vector l_c3 = new Vector ();
    if( l_page.isDebug()) l_out.println( "<table border=\"1\" cellspacing=\"0\">");
    for( int l_iSection = 0; l_iSection < l_selections_query.num_rows(); ++l_iSection)
    {
        for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
        {
            if( l_selections_query.col( l_iSection, 0).getString().equals( l_new_matrix.col( l_idx, 0).getString()))
            {
                wds_element l_e = null;
                l_form2.add( l_e = new wds_hidden   ( l_form2, ((String)l_columns.get( 0)) + l_idx,  ""));
                l_c1.add( (Object)l_e);    
                l_form2.add( l_e = new wds_sel_query( l_form2, false, "Email Type",    ((String)l_columns.get( 1)) + l_idx,  "",  false, l_dd_email_type_lov));
                l_c2.add( (Object)l_e);    
                l_form2.add( l_e = new wds_email_addr(l_form2, false, "Email Address", ((String)l_columns.get( 2)) + l_idx,  "",  false, 60, 100));
              //l_form2.add( l_e = new wds_text(      l_form2, false, "Email Address", ((String)l_columns.get( 2)) + l_idx,  "",  false, 60, 100));
                l_c3.add( (Object)l_e);    
                l_form2.add( l_e = new wds_hidden   ( l_form2, ((String)l_columns.get( 3)) + l_idx,  ""));
                if( l_page.isDebug()) l_out.println( "<tr><td>" + l_iSection + "</td><td>" + l_idx + "</td><td>" + l_form2.numberOfElementsInForm() + "</td></tr>");
            }
        }
    }
    if( l_page.isDebug()) l_out.println( "</table>");
    
    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        
    l_form2.load_grid_values( l_new_matrix); // , l_old_matrix);
    if( l_page.isDebug()) l_out.print( l_form2.htmlDump( "l_form2"));
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");
    
    int l_iSection = 0;

    if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");    
    l_form2.addButton( "save_exit", "Save / Exit", ""
                                                , ""
                                                , "if( confirm( 'Do you want to save?\\r\\n\\r\\n- Clicking OK will save and exit\\r\\n- Clicking Cancel will exit without saving')) "
                                                + "{ if( setButtonPresses( '" + l_form2.form_name() + "'"
                                                                      + ", '" + wds_form.f_button_field + "'"
                                                                      + ", 'save_exit')) "
                                                      + "process" + l_form2.form_name() + "(this); "
                                                + "} "
                                                + "else "
                                                + "{ "
                                                + " location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + " return false; "
                                                + "} "
                                                );
    l_form2.addButton( "save",       "Next Page >",      "", "");
    if( !l_mode.equals( "edit"))
    l_form2.addButton( "send",       "Send",             "", "");
    l_form2.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                , ""
                                                , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                + "return false; "
                                                );
    
    if( l_page.isDebug()) l_out.println( "<h4>CP10</h4>");    
    l_form2.add( new wds_hidden( l_form2, "STOCK_NUMBER", l_sku));
    if( l_page.isDebug()) l_out.println( "<h4>CP10a/h4>");    
    l_form2.add( new wds_hidden( l_form2, wds_form.f_button_field, "submit"));
    if( l_page.isDebug()) l_out.println( "<h4>CP10b</h4>");    
    l_form2.add( new wds_hidden( l_form2, "mode", l_mode));
    if( l_page.isDebug()) l_out.println( "<h4>CP10c</h4>");    
    l_form2.setSubmitButtonText( "Click Here to Submit Distribution");
    if( l_page.isDebug()) l_out.println( "<h4>CP10d</h4>");    
    
    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");    


    //=========================================================================
    // Make the form
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");
    String l_initial_type = "";
    l_iSection = 0;

    if( l_page.isDebug()) l_out.println( "<h4>Final Element Count: " + l_form2.numberOfElementsInForm() + "</h4>");
    l_form2.form_header();
    
    //wds_stream l_out2 = new wds_sstream ();
    
    l_out.println( "<table cellspacing=\"0\">");   // <-----------------------------------------------+
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)                                  // |
    {                                                                                              // |
        //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "</h4>");                      // |
        if( !l_initial_type.equals( l_new_matrix.col( l_idx, 0).getString()))                      // |
        {                                                                                          // |
        //if( l_page.isDebug()) l_out.println( "################CT  "+l_iSection+" and " + l_selections_query.num_rows()); //KKK 20240607
        
            if( l_iSection >= l_selections_query.num_rows())                                       // |
                throw new wds_form_exception( "** UNEXPECTED: Section count exceeds sections.");   // |
            //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "a</h4>");                 // |
            if( l_initial_type.length() > 0)                                                       // |
            {                                                                                      // |
                    l_out.println( "</table>");                                                    // |
                    l_out.println( "</span>");                                                     // |
                    l_out.println( "</div></td>");                                                        // |
                    l_out.println( "</tr></table></td>");
                     int lintCount = l_iSection-1;
                    if((lintCount) != l_selections_query.num_rows())
                    {
	                    if(l_selections_query.col(lintCount, 1).getString() != null && l_selections_query.col(lintCount, 1).getString().split("Over-Limit").length > 1)
						{
	                        l_out.println( "<td class=\"email-table-cell\">"  
	                         + "<div class=\"email-table-cell-info\">"                                               // |
	                         + "* Over-Limit Approval Email is required to send if an over max limit is entered"     // |
	                         + "</div>"                                                                              // |
	                         );
							l_out.println( "</td>");                                          // |
						}
					}
                    if((lintCount) != l_selections_query.num_rows())
                    {
	                    if(l_selections_query.col(lintCount, 1).getString() != null && l_selections_query.col(lintCount, 1).getString().split("Backorders").length > 1)
						{
	                        l_out.println( "<td class=\"email-table-cell\">"  
	                         + "<div class=\"email-table-cell-info\">"                                               // |
	                         + "* Backorder Notice Email is required to send if ASN is Backorder Allowed"     // |
	                         + "</div>"                                                                              // |
	                         );
							l_out.println( "</td>");                                          // |
						}
					}
					l_out.println( "</tr>");  // <---------------------------------------------------+ End a Row
            }  
            	
                                                                                                // |
            //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "b</h4>");                 // |
            l_out.println( "<tr><td class=\"email-table-cell\">"  // <--------------------------------+------------+ Start A row
                         + "<div class=\"email-table-cell-info\">"                                               // |
                         + l_selections_query.col( l_iSection, 1).getString()                                    // |
                         + "</div>"                                                                              // |
                         );                                                                                      // |
            //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "b</h4>");                               // |
            if( l_iSection != 0)                                                                                 // |
            {                                                                                                    // |
                //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "c</h4>");                           // |
                l_out.println( "<input class=\"form-button\" "                                                   // |
                             + "type=\"button\" "                                                                // |
                             + "name=\"same_button_" + l_iSection + "\" "                                        // |
                             + "value=\"Same as Receiving\" "                                                    // |
                             + "onClick=\"copyEmailAddresses( '"                                                 // |
                                                            + l_selections_query.col( 0, 0).getString()          // |
                                                            + "', '"                                             // |
                                                            + l_selections_query.col( l_iSection, 0).getString() // |
                                                            + "');\" "                                           // |
                             + ">");                                                                             // |
                                                                                                                 // |
                //l_out.println( "<span class=\"form-matrix\">");                                                // |
                //l_out.println( "<table cellspacing=\"0\"><tr><th>"                                             // |
                //             + "Same as above"                                                                 // |
                //             + "</th><td>"                                                                     // |
                //             );                                                                                // |
                //((wds_element)l_cbv.get( l_iSection)).render();                                                // |
                //l_out.println( "</td></tr></table>");                                                          // |
            }                                                                                                    // |
            l_out.println( "</td><td class=\"email-table-cell\">");  // <-------------------------------------------+ Divide Main Table
                l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 70;\"><tr><td>");      // |
                l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 70;\">");                  // |
                l_out.println( "<span class=\"form-matrix\">");                                                  // |
                l_out.println( "<table cellspacing=\"0\">");                                                     // |
            l_iSection++;                                                                                        // |
        }                                                                                                        // |
                                                                                                                 // |
        l_out.println( "<tr>");                                                                                  // |
        l_out.println( "<td>");                                                                                  // |
            ((wds_element)l_c1.get( l_idx)).post_form();                                                         // |
            //l_out.println( ((wds_element)l_c2.get( l_idx)).getChangeMsg());                                    // |
            ((wds_element)l_c2.get( l_idx)).render();                                                            // |
            ((wds_element)l_c2.get( l_idx)).renderChangeMsg();                                                   // |
        l_out.println( "</td>");                                                                                 // |
        l_out.println( "<td>");                                                                                  // |
            //l_out.println( ((wds_element)l_c3.get( l_idx)).getChangeMsg());                                    // |
            ((wds_element)l_c3.get( l_idx)).render();                                                            // |
            ((wds_element)l_c3.get( l_idx)).renderChangeMsg();                                                   // |
        l_out.println( "</td>");  
        l_out.println( "</tr>");                                                                             // |
                                                                                                                 // |
        //if( l_page.isDebug()) l_out.println( "<h4>xx: " + l_idx + "d</h4>");                                   // |
        l_initial_type = l_new_matrix.col( l_idx, 0).getString();                                                // |
    }                                                                                                            // |
                                                                                                                 // |
    if( l_new_matrix.num_rows() > 0)                                                                             // |
    {                                                                                                            // |
            l_out.println( "</table>");                                                                          // |
            l_out.println( "</span>");                                                                           // |
            l_out.println( "</div>");                                                                            // |
            l_out.println( "</td></tr></table>");                                                                // |
        l_out.println( "</td>");
        l_out.println( "<td class=\"email-table-cell\">"  
                         + "<div class=\"email-table-cell-info\">"                                               // |
                        // + "* Backorder Notice Email is required to send if ASN is Backorder Allowed"     // |
                         + "</div>"                                                                              // |
                         );
		l_out.println( "</td></tr>"); 
        // <--------------------------------------------------------------------------+ // Last Row End
        l_out.println( "</table>");
    }
    
    //l_out.print( l_out2.str());
    
    l_form2.form_footer();
    
    l_form2.client_js();
    l_form2.post_form();
    //l_out.println( "<div class=\"extra-form-instructions\">Order-Limit Approval is required to Send if an order limit is entered.</div>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");
    //l_form2.render_all();
    
    if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");    
    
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
    if( l_sp2 != null)
        l_sp2.closeStmt();
    if( l_sp0 != null)
        l_sp0.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
