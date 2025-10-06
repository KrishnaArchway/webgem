<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
//=============================================================================
// This multi_form assumes that the JavaScript the stored procedure
// frmASNEmailPage.email_type_lov will return exactly 5 items.  One of which
// has "creation" in column 0.  The javascript below reflects this fact.
//=============================================================================
function copyEmailAddresses( p_src, p_dst)
{
    var i = 0;
    for( i = 0; i < 20; ++i)
        p_dst.elements[ i + 1].value = p_src.elements[ i].value;
}

function checkMinToContinue()
{
    if( document.f1.SKU_LIST.value.length == 0)
    {
        alert( 'You have to have a Comma Delimited List of SKUs to continue');
        return false;
    }
    return true;
}

function checkEmailPair( p_action, p_email_addr)
{
    if(     (    (p_action.value     == '<%= wds_form.f_null_option %>')
              && (p_email_addr.value != '')
            )
        ||  (    (p_action.value     != '<%= wds_form.f_null_option %>')
              && (p_email_addr.value == '')
            )
      )
    {
        return false;
    }
    
    return true;
}

function moremainChecks( p_form, p_force)
{
    var l_errs = new Array ();
    
    if( document.pstmain.<%= wds_form.f_button_field %>.value == 'list_skus')
        return '';
    
    //xalert( 'moremainChecks');
    //xalert( 'moremainChecks: ' + document.pstmain.<%= wds_form.f_button_field %>.value);
    var l_button = document.pstmain.<%= wds_form.f_button_field %>.value;
    
    p_form = document.pstmain;
    //xalert( 'moremainChecks: action_0.name'  + p_form.ACTION_0.name);
    //xalert( 'moremainChecks: action_0.value' + p_form.ACTION_0.value);
    //xalert( 'moremainChecks: email_0.name'   + p_form.EMAIL_0.name);
    //xalert( 'moremainChecks: email_0.value'  + p_form.EMAIL_0.value);
    
    //=========================================================================
    // Make sure that the email information is filled out in pairs.
    //=========================================================================
    if(    (!checkEmailPair( p_form.ACTION_0,  p_form.EMAIL_0))
        || (!checkEmailPair( p_form.ACTION_1,  p_form.EMAIL_1))
        || (!checkEmailPair( p_form.ACTION_2,  p_form.EMAIL_2))
        || (!checkEmailPair( p_form.ACTION_3,  p_form.EMAIL_3))
        || (!checkEmailPair( p_form.ACTION_4,  p_form.EMAIL_4))
        || (!checkEmailPair( p_form.ACTION_5,  p_form.EMAIL_5))
        || (!checkEmailPair( p_form.ACTION_6,  p_form.EMAIL_6))
        || (!checkEmailPair( p_form.ACTION_7,  p_form.EMAIL_7))
        || (!checkEmailPair( p_form.ACTION_8,  p_form.EMAIL_8))
        || (!checkEmailPair( p_form.ACTION_9,  p_form.EMAIL_9))
        || (!checkEmailPair( p_form.ACTION_10, p_form.EMAIL_10))
        || (!checkEmailPair( p_form.ACTION_11, p_form.EMAIL_11))
        || (!checkEmailPair( p_form.ACTION_12, p_form.EMAIL_12))
        || (!checkEmailPair( p_form.ACTION_13, p_form.EMAIL_13))
        || (!checkEmailPair( p_form.ACTION_14, p_form.EMAIL_14))
        || (!checkEmailPair( p_form.ACTION_15, p_form.EMAIL_15))
        || (!checkEmailPair( p_form.ACTION_16, p_form.EMAIL_16))
        || (!checkEmailPair( p_form.ACTION_17, p_form.EMAIL_17))
        || (!checkEmailPair( p_form.ACTION_18, p_form.EMAIL_18))
        || (!checkEmailPair( p_form.ACTION_19, p_form.EMAIL_19))
        || (!checkEmailPair( p_form.ACTION_20, p_form.EMAIL_20))
        || (!checkEmailPair( p_form.ACTION_21, p_form.EMAIL_21))
        || (!checkEmailPair( p_form.ACTION_22, p_form.EMAIL_22))
        || (!checkEmailPair( p_form.ACTION_23, p_form.EMAIL_23))
        || (!checkEmailPair( p_form.ACTION_24, p_form.EMAIL_24))
        || (!checkEmailPair( p_form.ACTION_25, p_form.EMAIL_25))
        || (!checkEmailPair( p_form.ACTION_26, p_form.EMAIL_26))
        || (!checkEmailPair( p_form.ACTION_27, p_form.EMAIL_27))
        || (!checkEmailPair( p_form.ACTION_28, p_form.EMAIL_28))
        || (!checkEmailPair( p_form.ACTION_29, p_form.EMAIL_29))
        || (!checkEmailPair( p_form.ACTION_30, p_form.EMAIL_30))
        || (!checkEmailPair( p_form.ACTION_31, p_form.EMAIL_31))
        || (!checkEmailPair( p_form.ACTION_32, p_form.EMAIL_32))
        || (!checkEmailPair( p_form.ACTION_33, p_form.EMAIL_33))
        || (!checkEmailPair( p_form.ACTION_34, p_form.EMAIL_34))
        || (!checkEmailPair( p_form.ACTION_35, p_form.EMAIL_35))
        || (!checkEmailPair( p_form.ACTION_36, p_form.EMAIL_36))
        || (!checkEmailPair( p_form.ACTION_37, p_form.EMAIL_37))
        || (!checkEmailPair( p_form.ACTION_38, p_form.EMAIL_38))
        || (!checkEmailPair( p_form.ACTION_39, p_form.EMAIL_39))
      )
        l_errs.push( 'If either the email type, or email address is filled\r\n        out, then they both have to be filled out.  This is\r\n        not the case with at least one email entry.');

    if( l_button == 'update')
    {
        //=====================================================================
        // If we are pressing the "Update" button, then at least one of the
        // remaining items must be set.
        //=====================================================================
        if(    (p_form.ACTION_0.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_1.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_10.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_11.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_12.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_13.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_14.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_15.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_16.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_17.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_18.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_19.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_2.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_20.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_21.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_22.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_23.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_24.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_25.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_26.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_27.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_28.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_29.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_3.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_30.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_31.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_32.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_33.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_34.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_35.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_36.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_37.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_38.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_39.value     == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_4.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_5.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_6.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_7.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_8.value      == '<%= wds_form.f_null_option %>')
            && (p_form.ACTION_9.value      == '<%= wds_form.f_null_option %>')
            && (p_form.BUSINESS_UNIT.value == '<%= wds_form.f_null_option %>')
            && (p_form.STAKE_HOLDER.value  == '<%= wds_form.f_null_option %>')
            && (p_form.COST_CENTER.value   == '')
            && (p_form.EMAIL_0.value       == '')
            && (p_form.EMAIL_1.value       == '')
            && (p_form.EMAIL_10.value      == '')
            && (p_form.EMAIL_11.value      == '')
            && (p_form.EMAIL_12.value      == '')
            && (p_form.EMAIL_13.value      == '')
            && (p_form.EMAIL_14.value      == '')
            && (p_form.EMAIL_15.value      == '')
            && (p_form.EMAIL_16.value      == '')
            && (p_form.EMAIL_17.value      == '')
            && (p_form.EMAIL_18.value      == '')
            && (p_form.EMAIL_19.value      == '')
            && (p_form.EMAIL_2.value       == '')
            && (p_form.EMAIL_20.value      == '')
            && (p_form.EMAIL_21.value      == '')
            && (p_form.EMAIL_22.value      == '')
            && (p_form.EMAIL_23.value      == '')
            && (p_form.EMAIL_24.value      == '')
            && (p_form.EMAIL_25.value      == '')
            && (p_form.EMAIL_26.value      == '')
            && (p_form.EMAIL_27.value      == '')
            && (p_form.EMAIL_28.value      == '')
            && (p_form.EMAIL_29.value      == '')
            && (p_form.EMAIL_3.value       == '')
            && (p_form.EMAIL_30.value      == '')
            && (p_form.EMAIL_31.value      == '')
            && (p_form.EMAIL_32.value      == '')
            && (p_form.EMAIL_33.value      == '')
            && (p_form.EMAIL_34.value      == '')
            && (p_form.EMAIL_35.value      == '')
            && (p_form.EMAIL_36.value      == '')
            && (p_form.EMAIL_37.value      == '')
            && (p_form.EMAIL_38.value      == '')
            && (p_form.EMAIL_39.value      == '')
            && (p_form.EMAIL_4.value       == '')
            && (p_form.EMAIL_5.value       == '')
            && (p_form.EMAIL_6.value       == '')
            && (p_form.EMAIL_7.value       == '')
            && (p_form.EMAIL_8.value       == '')
            && (p_form.EMAIL_9.value       == '')
            && (p_form.OWNER.value         == '')
            && (p_form.RFS_DATE.value      == '')
          )
            l_errs.push( 'At least one other item (other than SKUs) needs to be set');
    }
    
    return  l_errs.length > 0
          ? '   - ' + l_errs.join( '\r\n   - ')
          : '';
}
</script>
<%

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp0  = null;
wds_oracle_sp   l_sp1  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    if( l_page.isDebug()) l_page.dump( l_out);
    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");
    l_db   = new mde_custom_page (l_page, l_out);

    l_out.println( "<div class=\"screen-description\">Bulk SKU Update</div>");

    //=============================================================================
    // Get Vector Data
    //=============================================================================
    String l_dep_stakeholder = "0";
    if( l_page.parameterExists( "self"))
        l_dep_stakeholder = l_page.getParameterString( "STAKE_HOLDER");

    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");
    Vector l_stakeholder_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.stakeholder_lov",     "");
    Vector l_business_unit_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNMainPage.business_unit_lov",   l_dep_stakeholder);
    if( l_page.isDebug()) l_out.println( "<h4>frmASNMainPage.business_unit_lov(" + l_dep_stakeholder + ")</h4>");

    //=============================================================================
    // Create a Multi_form
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP2</h4>");
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_asn_bulk_sku_upd_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    //=============================================================================
    // Create the TOP form
    //=============================================================================
	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					  + "'action_custom_asn_bulk_sku_upd.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, false); dalert('x3');\""
					  ;

    if( l_page.isDebug()) l_out.println( "<h4>CP3</h4>");
    wds_form l_form1 = l_multi_form.push_form( "f1");
    l_multi_form.add(new wds_textarea(l_form1, false, "Comma Delimited List of SKUs", "SKU_LIST",      "", true, 10000, 8, 70, "Soft"));
    l_multi_form.add(new wds_frm_txt(l_form1, "Only Populate The Fields That The Changes Will Effect", "read-only-value"));
    if( l_page.isDebug())
    l_multi_form.add(  new wds_text(        l_form1, false, "Cost Center",                  "COST_CENTER",   "", false, 26));
    else
    l_multi_form.add(  new wds_cost_cntr(   l_form1, false, "Cost Center",                  "COST_CENTER",   "", false));
    wds_srch_base s = null;
    l_multi_form.add(s=new wds_srch_text(   l_form1, false, "(*) Owner (EDSNet ID)",        "OWNER",         "", false,  20
                                       , "552"
                                       , "1017"
                                       , ""
                                       , "OWNER->BUSINESS_PARTNER"
                                       ));
    s.ForceUpper();
    wds_element e = null;
    l_multi_form.add(e=new wds_sel_query(   l_form1, false, "Stakeholder",                  "STAKE_HOLDER",  "", false, l_stakeholder_lov));
	e.setMoreAttrib( l_onChange );
    l_multi_form.add(  new wds_sel_query(   l_form1, false, "Business Unit",                "BUSINESS_UNIT", "", false, l_business_unit_lov));
    l_multi_form.add(  new wds_date_future( l_form1, false, "Review for Scrap Date",        "RFS_DATE",      "", false));

    if( l_page.parameterExists( "self"))
        l_form1.load_request( request);
    l_multi_form.render_all();

    //=====================================================================
    // Get the list of sections in this page
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP4</h4>");
    l_sp0 = new wds_oracle_sp( l_db.get_base_connection()
                             , "frmASNEmailPage.list_sections"
                             , 3);
    int l_iIdxCur  = l_sp0.setOutCursor();
    int l_iIdxCode = l_sp0.setOutInt();
    int l_iIdxErrm = l_sp0.setOutString();
    l_sp0.execute();
    if( l_sp0.getOutInt( l_iIdxCode) != 0)
        throw new wds_oracle_exception( "action_custom_asn_email_page.jsp : " + l_sp0.getOutString( l_iIdxErrm));
    wds_query l_selections_query = l_sp0.getQuery();
    if( l_selections_query.num_cols() != 2)
        throw new wds_oracle_exception( "action_custom_asn_email_page.jsp : " + l_sp0.getOutString( l_iIdxErrm));
    if( l_page.isDebug()) l_selections_query.dump( l_out, "The email sections");

    //=====================================================================
    // Get the vector of different email types.  Please note that we are
    // explicitly omitting the "creation" type.  We are also assuming that
    // if another email "type" is added (and subsequently returned in 
    // frmASNEmailPage.email_type_lov) that it will also be shown here.
    //
    // However, when that is done, the custom JavaScript at the top of this
    // file will need to be adjusted.
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");
    Vector l_dd_email_type_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmASNEmailPage.email_type_lov", "x");
    if( l_page.isDebug()) wds_utils.printNameValueVector( l_out, l_dd_email_type_lov, "Email Types");

    //=============================================================================
    // Create The Email Items.
    //=============================================================================
    int l_iCount = 0;
    for( int l_selections_idx = 0; l_selections_idx < l_selections_query.num_rows(); ++l_selections_idx)
    {
        if( !l_selections_query.col( l_selections_idx, 0).getString().equals( "creation"))
        {
            //=================================================================
            // ** IMPORTANT **
            //
            // NOTE: The com.wds.html.wds_email_form object is NOT GENERIC.  It
            // is designed to be used with this jsp file.
            //=================================================================
            wds_form l_form2 = l_multi_form.push_form( new wds_email_form( l_out
                                                                         , "email_form_" + l_selections_idx
                                                                         , ""
                                                                         , "email_form_0"
                                                                         , l_selections_query.col( l_selections_idx, 1).getString()
                                                                         ));

            for( int i = 0; i < 10; ++i)
            {
                l_multi_form.add( new wds_sel_query(  l_form2, false, "", "action_" + l_iCount, "", false, l_dd_email_type_lov));
                l_multi_form.add( new wds_email_addr( l_form2, false, "", "email_" + l_iCount,  "", false, 60, 100));
                l_multi_form.add( new wds_hidden(     l_form2, "type_" + l_iCount, l_selections_query.col( l_selections_idx, 0).getString()));
                l_iCount++;
            }
    
            if( l_page.parameterExists( "self"))
                l_form2.load_request( request);
            l_form2.render_all();
        }
    }

    //=============================================================================
    // Render the complete form.
    //=============================================================================
    l_main_form.addButton( "list_skus", "List SKUs", ""
                                                   , ""
                                                   , "if(    (checkMinToContinue()) "
                                                   +    " && (setButtonPresses( 'main', 'BTN_PRESSED', 'list_skus')) "
                                                   +    " && (processmain( this.form, false, true))) " 
                                                   + "{ "
                                                     + "var l_form_" + l_main_form.form_name() + " = openList( 'win_" + l_main_form.form_name() + "', 'action_custom_asn_bulk_sku_upd_popup.jsp'); "
                                                     + "l_form_" + l_main_form.form_name() + ".target = 'win_" + l_main_form.form_name() + "'; "
                                                   + "} "
                                                   + "return false; "
                                                   );
    l_main_form.addButton( "update",    "Update",        "", "");
    l_main_form.addButton( "exit",      "Cancel / Exit", ""
                                                       , ""
                                                       , "location.href = 'action_menu_request.jsp?PRES_ID=0'; "
                                                       + "return false; "
                                                       );

    l_main_form.m_table_class = "form-table-hide";
    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");
    l_multi_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit"));
    l_multi_form.render_main();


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
    if( l_sp0 != null)
        l_sp0.closeStmt();
    if( l_sp1 != null)
        l_sp1.closeStmt();
    if( l_db != null)
       l_db.close();
}
%>
