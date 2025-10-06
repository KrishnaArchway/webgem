<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function moremainChecks(p_form)
{
    p_form = document.pstmain;
    
    dalert( 'action_custom_personalization_page:moreMainChecks');
    
    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN)?')))
        return 'Send Ignored';

    var i         = 0;
    var l_c1      = 'V_ELEMENT_';
    var l_c2      = 'V_DESC_';
    var l_c3      = 'V_TYPE_';
    var l_c4      = 'V_LENGTH_';
    var l_c5      = 'V_SEQ_';
    var l_c6      = 'V_STATUS_';
    var l_c7      = 'V_GEM_COLUMN_';
    //var l_c8      = 'V_ID_';
    var l_c9      = 'V_MANDATORY_FLAG_';
    
    var l_err     = '';
    var l_iErrNum = 1;
    dalert( 'action_custom_personalization_page:moreMainChecks: cp2');
    dalert( 'action_custom_personalization_page:moreMainChecks: cp3: ' + p_form.length);
    for( i = 0; i < 10; ++i)
    {
	        dalert( 'moreMainChecks iter: ' + i);
            var l_this_c1 = l_c1 + i;
            var l_this_c2 = l_c2 + i;
            var l_this_c3 = l_c3 + i;
            var l_this_c4 = l_c4 + i;
            var l_this_c5 = l_c5 + i;
            var l_this_c6 = l_c6 + i;
            var l_this_c7 = l_c7 + i;
            //var l_this_c8 = l_c8 + i;
            var l_this_c9 = l_c9 + i;
            
            //alert( 'values1: ' + p_form[ l_this_c1].value);
            //alert( 'values2: ' + p_form[ l_this_c2].value);
            //alert( 'values3: ' + p_form[ l_this_c3].value);
            //alert( 'values4: ' + p_form[ l_this_c4].value);
            //alert( 'values5: ' + p_form[ l_this_c5].value);
            //alert( 'values6: ' + p_form[ l_this_c6].value);
            //alert( 'values7: ' + p_form[ l_this_c7].value);
            //if(     (p_form[ l_this_c1].value != '' && (p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c5].value == ''))
        	//||  (p_form[ l_this_c6].value != '-null-' && (p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == ''))
      		//||  (p_form[ l_this_c5].value != '' && (p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == ''))
            //)
            //{
               // l_err =  'For row ' + (parseInt( i) + 1) + ', Personalization Element, Status and Seq. are required.';
            //}
            
            //if(     (p_form[ l_this_c2].value != '' || p_form[ l_this_c3].value != '-null-' || p_form[ l_this_c4].value != '' 
            	//	 || p_form[ l_this_c7].value != '-null-')
		        //&&  (p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == '')
             //)
            //{
              //  l_err =  'For row ' + (parseInt( i) + 1) + ', Personalization Element, Status and Seq. are required.';
            //}
            
//            if(     (p_form[ l_this_c2].value != '' || p_form[ l_this_c3].value != '-null-' || p_form[ l_this_c4].value != '') 
  //          		 && (p_form[ l_this_c7].value != '-null-') 
    //        )
      //      {
        //        l_err =  'For row ' + (parseInt( i) + 1) + ', either Description, Type and Length are required or Gem Column is required.';
          //  }
             if( (p_form[ l_this_c2].value != '' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c3].value == '-null-' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == ''))
		     || 
		     (p_form[ l_this_c1].value != '' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c3].value == '-null-' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c5].value == ''))
		     ||
		     (p_form[ l_this_c3].value != '-null-' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == ''))
		     ||
		     (p_form[ l_this_c4].value != '' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c3].value == '-null-'
		        || p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == ''))
		     ||
		     (p_form[ l_this_c5].value != '' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c3].value == '-null-' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c6].value == '-null-' || p_form[ l_this_c1].value == ''))
		     ||
		     (p_form[ l_this_c6].value != '-null-' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c3].value == '-null-' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == ''))
			 ||	
			 (p_form[ l_this_c9].value != '-null-' && 
             (p_form[ l_this_c9].value == '-null-' || p_form[ l_this_c2].value == '' || p_form[ l_this_c3].value == '-null-' || p_form[ l_this_c4].value == '' 
		        || p_form[ l_this_c1].value == '' || p_form[ l_this_c5].value == '')) 	
		     )
             {
                l_err =  'For row ' + (parseInt( i) + 1) + ', Personalization Element, Description, Type, Length, Seq., Status and Mandatory are required.';
            }
    }
    return l_err;
}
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
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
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

    //=============================================================================
    // Set input parameters
    //=============================================================================
    String l_sku = l_page.getParameterString( "STOCK_NUMBER");
    String l_mode = l_page.getParameterString( "MODE");
    String l_show_changes = l_page.session().getValue( "ASN_CHANGES_SHOWN");
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");    

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Advanced Shipping Notice (ASN) / Item Maintenance Screen - Personalization Page</div>");
    
    //=============================================================================
    // Form
    //=============================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_asn_personalization_page_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");
    l_form.ShowChanges( l_show_changes.equals( "Y"));
    
    //=====================================================================        
    // Create the top form for SKU data.
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");
    l_multi_form.add( new wds_text(      l_form, true,  "Item Number", "stock_number", l_sku, false, 20));
    l_multi_form.render_all();

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");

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
    wds_form l_form2 = l_multi_form.push_form( "f2");
    //l_form2.ShowChanges( l_show_changes.equals( "Y"));

    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");    
	Vector l_dd_type_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPersonalizationPage.type_lov",         l_mode);
	Vector l_dd_status_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPersonalizationPage.status_lov",         l_mode);
	Vector l_dd_gemelement_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNPersonalizationPage.gem_element_name_lov",         l_mode);
	
//Added by Shrinivas Jagtap for Mandatory POD job# 79199
	Vector l_mandatory_flag_lov = new Vector(2);
		l_mandatory_flag_lov.add(new wds_ro_pair("Y", "Yes"));
		l_mandatory_flag_lov.add(new wds_ro_pair("N", "No"));
//Ends
    if( l_page.isDebug()) l_out.println( "<h4>CP2</h4>");    
    
    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================
    
    //=====================================================================
    // Vector Definition for the matrix columns
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");    
    Vector l_columns = new Vector ();
    l_columns.add( "V_ELEMENT_");   // 0
    l_columns.add( "V_DESC_");    // 1
    l_columns.add( "V_TYPE_");    // 2
    l_columns.add( "V_LENGTH_");     // 3
    l_columns.add( "V_SEQ_"); // 4
    l_columns.add( "V_STATUS_");     // 5
    l_columns.add( "V_GEM_COLUMN_");     // 6
    l_columns.add( "V_ID_");     // 7
//Added by Shrinivas Jagtap for Mandatory POD job# 79199
    l_columns.add( "V_MANDATORY_FLAG_");     // 8
//Ends
     //===================================================================== //
     //                            Create the matrix
     //=====================================================================
              l_sp2 = new wds_oracle_sp ( l_db.get_base_connection() ,
       "frmASNPersonalizationPage.load_matrix_rows" , 6); l_sp2.setString( l_sku);
    l_sp2.setString( l_mode);        int l_iNewCur  = l_sp2.setOutCursor(); int
     l_iOldCur  = l_sp2.setOutCursor(); int l_iIdxCode = l_sp2.setOutInt(); int
                         l_iIdxErrm = l_sp2.setOutString();

    if( l_page.isDebug()) l_sp2.dump( l_out);
    l_sp2.execute();
        
    if( l_sp2.getOutInt( l_iIdxCode) != 0)
        throw new wds_matrix_exception( "** SQL ERROR: (" + l_sp2.getOutInt( l_iIdxCode) + "): " + l_sp2.getOutString( l_iIdxErrm));

    wds_query l_new_matrix = l_sp2.getQuery( 0, 0, l_iNewCur);
    if( l_page.isDebug()) l_new_matrix.dump( l_out, "l_new_matrix");
    wds_query l_old_matrix = l_sp2.getQuery( 0, 0, l_iOldCur);
    if( l_page.isDebug()) l_old_matrix.dump( l_out, "l_old_matrix");
    
    if( l_columns.size() != l_new_matrix.num_cols())
        throw new wds_form_exception ("**UNEXPECTED: action_custom_personalization_page.jsp: Matrix returns more columns then columns defined "+l_columns.size()+" proc: "+l_new_matrix.num_cols());
    
    l_out.println( "<div style=\"font-family: Arial; font-size: 10pt; border: 2px solid #a0b0b0; padding: 3px 6px 3px 6px; margin-bottom: 10px;\">"+
    	"<span align=\"left\">Please enter a Personalization Element - This will appear on the stores and ask the user to enter the required information. Limit 30 characters. <br>  &nbsp;&nbsp;&nbsp;e.g. \"Sales Persons Name\".<br>");  
    l_out.println( "Please enter Description Text - This is a longer description to aid the user in what to enter.  Limit 100 characters. <br>  &nbsp;&nbsp;&nbsp;e.g. \"Please enter the dealership salespersons name.  It will appear in the top right corner of the personalized brochure.\"<br>");
    l_out.println( "Please enter a Type - Is the data entered by the user a date, a number or text.<br>");
    l_out.println( "Please enter a Length - What is the maximum length of data the user can enter.  Max. 1000<br>");    
    l_out.println( "Please Enter a Sequence - This will determine the order the questions are displayed on the store.<br>");
    l_out.println( "Please enter a Status - Active / Inactive.<br>");
//Added by Shrinivas Jagtap for Mandatory POD job# 79199    
    l_out.println( "Please indicate whether the data element is mandatory or not.<br><br>");
//Ends
    l_out.println( "Please leave GEM Column blank.</span></div>");  
    
    //=========================================================================
    // Compare every column in the matrix except for column 5 (start numbering
    // cols from zero)
    //=========================================================================
    //if(    (l_show_changes.equals( "Y"))
        //&& (!l_new_matrix.compare( l_old_matrix, null)))
           // l_out.println( "<div class=\"old-changed-values-text\">Values Changed!</div>");
    //=========================================================================
    
    //=====================================================================
    // Iterate matrix query results and create the form widget elements.
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_new_matrix.num_rows() + "</h4>");
    for( int l_idx = 0; l_idx < l_new_matrix.num_rows(); ++l_idx)
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP7: " + l_idx + "</h4>");    
        //l_multi_form.add( new wds_text(      l_form, false,  "&nbsp;", ((String)l_columns.get(0)) + l_idx, "", false, 5));
        //l_multi_form.add( new wds_int(      l_form, true,  "test1", ((String)l_columns.get(1)) + l_idx, "2", false, 15));
        //l_multi_form.add( new wds_sel_query( l_form2, false, "Division/Line",((String)l_columns.get(1)) + l_idx,  (String)l_columns.get(1), false, l_dd_divisionline));
        //l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get(0)) + l_idx,  ""));  
        l_multi_form.add( new wds_text(      l_form2, false,  "Personalization Element", ((String)l_columns.get(0)) + l_idx, "", false, 20, 30));
        l_multi_form.add( new wds_text(      l_form2, false,  "Description Text", ((String)l_columns.get(1)) + l_idx, "", false, 25, 100));
        l_multi_form.add( new wds_sel_query( l_form2, false, "Type",((String)l_columns.get(2)) + l_idx,  (String)l_columns.get(2), false, l_dd_type_lov));
        l_multi_form.add( new wds_int      ( l_form2, false, "Length",    ((String)l_columns.get( 3)) + l_idx,  (String)l_columns.get( 3),  false, 4));
        l_multi_form.add( new wds_int      ( l_form2, false, "Seq.",    ((String)l_columns.get( 4)) + l_idx,  (String)l_columns.get( 4),  false, 4,2));
        l_multi_form.add( new wds_sel_query( l_form2, false, "Status",((String)l_columns.get(5)) + l_idx,  (String)l_columns.get(5), false, l_dd_status_lov));
        l_multi_form.add( new wds_sel_query( l_form2, false, "Mandatory",((String)l_columns.get(8)) + l_idx,  (String)l_columns.get(8), false, l_mandatory_flag_lov));
        l_multi_form.add( new wds_sel_query( l_form2, false, "Gem Column",((String)l_columns.get(6)) + l_idx,  (String)l_columns.get(6), false, l_dd_gemelement_lov));
        //=================================================================
        // This will be loaded in load_grid_values below.  It will contain
        // the ID
        //=================================================================
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get(7)) + l_idx,  ""));
        
        
    }
    l_form2.load_grid_values( l_new_matrix, l_new_matrix); // l_old_matrix);

    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        

    if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");    
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"width: 875;height: 286;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"width: 875;height: 335;\" >");
    l_multi_form.render_all( l_new_matrix, l_columns.size());
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");

    //=====================================================================
    // A little trick here to HIDE the main form which has no form elements
    //=====================================================================
    //l_out.println( "<style type=\"text/css\">.form-table{visibility: hidden}</style>");
    
    // Now, make the main submit button.
    if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");    
  //l_main_form.addButton( "prev_page",  "< Prev. Page",     "", "");
  //l_main_form.addButton( "next_page",  "Next Page >",      "", "");
    l_main_form.addButton( "save_exit", "Save / Exit", ""
                                                     , ""
                                                     , "if( confirm( 'Do you want to save?\\r\\n\\r\\n- Clicking OK will save and exit\\r\\n- Clicking Cancel will exit without saving')) "
                                                     + "{ if( setButtonPresses( '" + l_main_form.form_name() + "'"
                                                                           + ", '" + l_main_form.f_button_field + "'"
                                                                           + ", 'save_exit')) "
                                                           + "process" + l_main_form.form_name() + "(this); "
                                                     + "} "
                                                     + "else "
                                                     + "{ "
                                                     + " location.href = 'action_custom_asn_sku_search.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                     + " return false; "
                                                     + "} "
                                                     );
    l_main_form.addButton( "save",       "Next Page >",      "", "");
    if( !l_mode.equals( "edit"))
    l_main_form.addButton( "send",       "Send",             "", "");
    l_main_form.addButton( "exit",      "Cancel / Exit",        "action_custom_asn_cancel_exit.jsp"
                                                     , ""
                                                     , "location.href = 'action_custom_asn_cancel_exit.jsp?STOCK_NUMBER=" + wds_utils.escape( l_page.getParameterString( "STOCK_NUMBER")) + "'; "
                                                     + "return false; "
                                                     );

    l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
    l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));
    l_main_form.setSubmitButtonText( "Click Here to Submit Distribution");

    l_main_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");    
    l_multi_form.render_main();

   //l_out.println( "<div class=\"extra-form-instructions\">At least one component needs to be entered to Send.</div>");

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
    if( l_db != null)
        l_db.close();
}
%>
