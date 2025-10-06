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
    dalert( 'action_custom_push_order_page::makemainChecks');
    if( p_force != null)
        return '';

    p_form = document.pstmain;

    var l_err = '';
    var l_iErrNum = 1;

    var i         = 0;
    var l_c2      = 'V_STFN_';
    var l_c3      = 'V_STLN_';
    var l_c4      = 'V_STCO_';
    var l_c5      = 'V_ADDR_';
    var l_c6      = 'V_ADDR2_';
    var l_c7      = 'V_CITY_';
    var l_c8      = 'V_STATE_';
    var l_c9      = 'V_ZIP_';
    var l_c10     = 'V_COUNTRY_';
    var l_c11     = 'V_ID_';
    var l_err     = '';
    var l_iErrNum = 1;
    var l_iEntriesMade = 0;
    dalert( 'action_custom_push_order_page:moreMainChecks: cp2');
    dalert( 'action_custom_push_order_page:moreMainChecks: cp3: ' + p_form.length);
    for( i = 0; i < p_form.length; ++i)
    {
        //dalert( 'moreMainChecks iter: ' + i);
        var l_elem = p_form.elements[ i];
        //dalert( 'moreMainChecks l_elem.name: ' + l_elem.name);
        if(    (l_elem.name.length > l_c2.length)
            && (l_elem.name.substring( 0, l_c2.length) == l_c2)
          )
        {
            dalert( 'moreMainChecks looking at: ' + l_elem.name);
            var l_strNum = l_elem.name.substring( l_c2.length, l_elem.name.length);
            dalert( 'moreMainChecks l_strNum: ' + l_strNum);

            var l_this_c2  = l_c2  + l_strNum;
            var l_this_c3  = l_c3  + l_strNum;
            var l_this_c4  = l_c4  + l_strNum;
            var l_this_c5  = l_c5  + l_strNum;
            var l_this_c6  = l_c6  + l_strNum;
            var l_this_c7  = l_c7  + l_strNum;
            var l_this_c8  = l_c8  + l_strNum;
            var l_this_c9  = l_c9  + l_strNum;
            var l_this_c10 = l_c10 + l_strNum;
            var l_this_c11 = l_c11 + l_strNum;

            //dalert( 'l_this_c2: '  + l_this_c2);
            //dalert( 'l_this_c3: '  + l_this_c3);
            //dalert( 'l_this_c4: '  + l_this_c4);
            //dalert( 'l_this_c5: '  + l_this_c5);
            //dalert( 'l_this_c6: '  + l_this_c6);
            //dalert( 'l_this_c7: '  + l_this_c7);
            //dalert( 'l_this_c8: '  + l_this_c8);
            //dalert( 'l_this_c9: '  + l_this_c9);
            //dalert( 'l_this_c10: ' + l_this_c10);
            //
            //dalert( 'check c2: '  +  (p_form[ l_this_c2].value != ''));
            //dalert( 'check c3: '  +  (p_form[ l_this_c3].value != ''));
            //dalert( 'check c4: '  +  (p_form[ l_this_c4].value != ''));
            //dalert( 'check c5: '  +  (p_form[ l_this_c5].value != ''));
            //dalert( 'check c6: '  +  (p_form[ l_this_c6].value != ''));
            //dalert( 'check c7: '  + ((p_form[ l_this_c7].value != '') && (p_form[ l_this_c7].value != '<%= wds_form.f_null_option %>')));
            //dalert( 'check c8: '  + ((p_form[ l_this_c8].value != '') && (p_form[ l_this_c8].value != '<%= wds_form.f_null_option %>')));
            //dalert( 'check c9: '  +  (p_form[ l_this_c9].value != ''));
            //dalert( 'check c10: ' + ((p_form[ l_this_c10].value != '') && (p_form[ l_this_c10].value != '<%= wds_form.f_null_option %>')));

            if(     (p_form[ l_this_c2].value != '')
                ||  (p_form[ l_this_c3].value != '')
                ||  (p_form[ l_this_c4].value != '')
                ||  (p_form[ l_this_c5].value != '')
                ||  (p_form[ l_this_c6].value != '')
                || ((p_form[ l_this_c7].value != '') && (p_form[ l_this_c7].value != '<%= wds_form.f_null_option %>'))
                || ((p_form[ l_this_c8].value != '') && (p_form[ l_this_c8].value != '<%= wds_form.f_null_option %>'))
                ||  (p_form[ l_this_c9].value != '')
                || ((p_form[ l_this_c10].value != '') && (p_form[ l_this_c10].value != '<%= wds_form.f_null_option %>'))
              )
            {
                dalert( 'select type: ' + p_form[ l_this_c10].type);
                dalert( 'values: |' + p_form[ l_this_c2].value
                              + '|' + p_form[ l_this_c3].value
                              + '|' + p_form[ l_this_c4].value
                              + '|' + p_form[ l_this_c5].value
                              + '|' + p_form[ l_this_c6].value
                              + '|' + p_form[ l_this_c7].value
                              + '|' + p_form[ l_this_c8].value
                              + '|' + p_form[ l_this_c9].value
                              + '|' + p_form[ l_this_c10].value);

                if(    (p_form[ l_this_c2].value == '')        // First Name
                    || (p_form[ l_this_c3].value == '')        // Last Name
                    || (p_form[ l_this_c4].value == '')        // Company
                    || (p_form[ l_this_c5].value == '')        // Address Line 1
                  //|| (p_form[ l_this_c6].value == '')        // Address Line 2
                    || (    (p_form[ l_this_c7].value == '<%= wds_form.f_null_option %>')        // City
                         //&& (p_form[ l_this_c7].type == 'select')
                       )
                    || (p_form[ l_this_c7].value == '')        // City
                    || (    (p_form[ l_this_c8].value == '<%= wds_form.f_null_option %>')        // State
                         //&& (p_form[ l_this_c8].type == 'select')
                       )
                    || (p_form[ l_this_c8].value == '')        // State
                    || (p_form[ l_this_c9].value == '')        // Zip
                    || (p_form[ l_this_c10].value == '<%= wds_form.f_null_option %>')       // Country
                  //|| (p_form[ l_this_c10].value == '')       // Country
                  )
                {

                  //alert( 'c2: ' + (p_form[ l_this_c2].value == '') + '\r\n'        // First Name
                  //     + 'c3: ' + (p_form[ l_this_c3].value == '') + '\r\n'        // Last Name
                  //     + 'c4: ' + (p_form[ l_this_c4].value == '') + '\r\n'        // Company
                  //     + 'c5: ' + (p_form[ l_this_c5].value == '') + '\r\n'        // Address Line 1
                  //     + 'c6: ' + (p_form[ l_this_c6].value == '') + '\r\n'        // Address Line 2
                  //     + 'c7: ' + (p_form[ l_this_c7].value == '<%= wds_form.f_null_option %>') + '\r\n'        // City
                  //     + 'c8: ' + (p_form[ l_this_c7].value == '') + '\r\n'        // City
                  //     + 'c9: ' + (p_form[ l_this_c8].value == '<%= wds_form.f_null_option %>') + '\r\n'        // State
                  //     + 'c10: ' + (p_form[ l_this_c8].value == '') + '\r\n'        // State
                  //     + 'c11: ' + (p_form[ l_this_c9].value == '') + '\r\n'        // Zip
                  //     + 'c12: ' + (p_form[ l_this_c10].value == '<%= wds_form.f_null_option %>') + '\r\n'       // Country
                  //     + '\r\n'
                  //     + 'RETURN IS THE DISPOSTION'
                  //     );

                    if( l_iErrNum != 1)
                        l_err += '\r\n';
                    l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ' '
                           + 'the following address fields must be filled out:\r\n'
                           + '- First Name\r\n'
                           + '- Last Name\r\n'
                           + '- Company\r\n'
                           + '- Address Line 1\r\n'
                         //+ '- Address Line 2\r\n'
                           + '- City\r\n'
                           + '- State\r\n'
                           + '- Zip\r\n'
                           + '- Country\r\n'
                           ;
                    dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
                }
                else if (p_form[ l_this_c11].value == '0')
                    l_iEntriesMade++;
            }
            else
                dalert( 'moreMainChecks looking at: ' + l_elem.name);
        }
    }

    dalert( 'l_iEntriesMade: ' + l_iEntriesMade + 'l_err.length: ' + l_err.length);
    if(    (l_err.length == 0)
        && (l_iEntriesMade == 0))
        l_err = 'At least one address needs to be entered to Save.';

    dalert( 'action_custom_push_order_page::makemainChecks: l_err so far;\r\n\r\n' + l_err);
    return l_err;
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
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
String          l_mode = ""; // "new" or anlything else.  Example: "notnew";
mde_custom_page l_db   = null;
wds_oracle_sp   l_sp   = null;
wds_oracle_sp   l_sp1  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    if( l_page.isDebug()) l_page.dump( l_out);

    //=============================================================================
    // Find out if we are ACS
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");
    String l_is_acs = "";
    l_is_acs = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') "
                                            + "from dual");
    if( l_page.isDebug()) l_out.println( "<h1>is_acs: " + l_is_acs + "</h1>");

    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP1</h4>");
    String l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID");

    //=====================================================================
    // Find the current status of the push request.
    //=====================================================================
    String l_current_status = "P";
    if( !l_im_push_request_id.equals( "0"))
        l_current_status = l_db.db().selectValueString( "select status from im_push_requests where IM_PUSH_REQUEST_ID = " + l_im_push_request_id);
    if( l_page.isDebug()) l_out.println( "<h2>l_current_status: " + l_current_status + "</h2>");
    //=========================================================================
    // DAE 10/24/2005: ARCHWG:749
    // 
    //                    old logic                    new logic
    // 
    //                O    P    C    R              O    P    C    R
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | is acs  |EDIT|EDIT| RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //              |EDIT|EDIT| RO | RO | not acs |EDIT| RO | RO | RO |
    //              +----+----+----+----+         +----+----+----+----+
    //
    //=========================================================================
    boolean l_bNotLocked = (l_current_status.equals( "P") && l_is_acs.equals( "Y")) || l_current_status.equals( "O");
    boolean l_bLocked    = !l_bNotLocked;
    if( l_page.isDebug()) l_out.println( "<h2>l_bNotLocked: " + (l_bNotLocked ? "true" : "false") + "</h2>");
    if( l_page.isDebug()) l_out.println( "<h2>l_bLocked: " + (l_bLocked ? "true" : "false") + "</h2>");

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Push Order Manual Additional Addresses</div>");

    //=====================================================================
    // Load the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP2:" + l_im_push_request_id + "</h3>");
    wds_query l_load_form = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushManAddrPage.load_form", l_im_push_request_id, l_mode);
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
    if( l_page.isDebug()) l_load_form.dump( l_out);
    if( l_load_form.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmPushManAddrPage.load_form returns more then one row.");

    //=====================================================================
    // Create the form
    //=====================================================================
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_push_manual_addresses_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");

    //=====================================================================
    // Create the top form for SKU data.
    //=====================================================================

    if( l_page.isDebug()) l_out.println( "<h3>CP3</h3>");

    if( l_page.isDebug()) l_out.println( "<h1>Setting: " + l_im_push_request_id + "</h3>");
    l_multi_form.add( new wds_hidden( l_form, "im_push_request_id", l_im_push_request_id));
    l_multi_form.add( new wds_text(   l_form, true,  "Push Name", "push_description", "", true, 40));                   // 02

    if( l_page.parameterExists( "self"))
     	l_form.load_request( request);
    else
        l_form.load_values( l_load_form);

    l_multi_form.render_all();

    if( l_page.isDebug()) l_out.println( "<h3>CP4</h3>");

    //=====================================================================
    // Drop downs
    //=====================================================================
    Vector l_countries        = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "GM_WG_COMMON_LOV_PKG.cCOUNTRY");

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

    if( l_page.isDebug()) l_out.println( "<h4>CP5</h4>");

    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================

    Vector l_columns = new Vector ();
    l_columns.add( "V_STFN_");      // 03
    l_columns.add( "V_STLN_");      // 04
    l_columns.add( "V_STCO_");      // 05
    l_columns.add( "V_ADDR_");      // 06
    l_columns.add( "V_ADDR2_");     // 07
    l_columns.add( "V_CITY_");      // 08
    l_columns.add( "V_STATE_");     // 09
    l_columns.add( "V_ZIP_");       // 10
    l_columns.add( "V_COUNTRY_");   // 11
    l_columns.add( "V_PHONE_");     // 12
    l_columns.add( "V_ID_");        // 13

    //=====================================================================
    // Retrieve Values
    //=====================================================================
    //wds_query l_load_matrix = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushManAddrPage.load_matrix_rows", l_im_push_request_id, l_mode);
    l_sp1 = new wds_oracle_sp( l_db.get_base_connection()
                             , "frmPushManAddrPage.load_matrix_rows"
                             , 6
                             );

    l_sp1.setString( l_im_push_request_id);
    l_sp1.setString( l_mode);
    int l_idxNumNew  = l_sp1.setOutInt();
    int l_idxIdxCur  = l_sp1.setOutCursor();
    int l_idxIdxCode = l_sp1.setOutInt();
    int l_idxIdxErrm = l_sp1.setOutString();

    l_sp1.execute();

    if( l_sp1.getOutInt( l_idxIdxCode) != 0)
        throw new wds_matrix_exception( l_sp1.getOutString( l_idxIdxErrm));

    int l_iNumNew = l_sp1.getOutInt( l_idxNumNew);
    wds_query l_load_matrix = l_sp1.getQuery();
    l_sp1.closeStmt();

    if( l_page.isDebug())
    {
        l_out.println( "<h2>Matrix Returned as</h2>");
        l_load_matrix.dump( l_out);
    }
    
    if( l_load_matrix.num_rows() == 0)
        l_out.println( "<h2>No Addresses Defined for this push</h2>");
    else
    {
        if( l_columns.size() != l_load_matrix.num_cols())
            throw new wds_form_exception ("**UNEXPECTED: action_custom_push_order_page.jsp: Matrix returns more columns then columns defined");

        //=====================================================================
        // Create the matrix
        //=====================================================================
        // Iterate matrix query results in
        //=====================================================================
        if( l_page.isDebug()) l_out.println( "<h4>CP6:" + l_load_matrix.num_rows() + "</h4>");
        String l_onChange = "onChange=\""
                          + "dalert('x1'); "
                          + "document.pstmain.action = 'action_custom_push_manual_addresses.jsp?self=Y'; "
                          + "dalert('x2');"
      			          + "processmain(this.form, false); "
                          + "dalert('x3');"
                          + "\""
					          ;
        int l_iROZone = l_load_matrix.num_rows() - l_iNumNew;
        if( l_page.isDebug()) l_out.println( "<h3>Num RO: " + l_iROZone + "</h3>");
        for( int l_idx = 0; l_idx < l_load_matrix.num_rows(); ++l_idx)
        {
            if( l_page.isDebug()) l_out.println( "<h4>CP7: " + l_idx + "</h4>");
            boolean l_bRO = l_idx < l_iROZone ? true : false;
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "First Name",      ((String)l_columns.get( 0))  + l_idx, "", false, 16, 20));                // 18
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Last Name",       ((String)l_columns.get( 1))  + l_idx, "", false, 16, 40));                // 19
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Company",         ((String)l_columns.get( 2))  + l_idx, "", false, 16, 40));                // 20
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Address Line 1",  ((String)l_columns.get( 3))  + l_idx, "", false, 16, 40));                // 21
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Address Line 2",  ((String)l_columns.get( 4))  + l_idx, "", false, 16, 40));                // 22

            //=====================================================================
            // ARCHWG:568
            //=====================================================================
            String l_current_country = ( (l_page.parameterExists( "self"))
                                       ? l_page.getParameterString( ((String)l_columns.get( 8)) + l_idx)
                                       : l_load_matrix.col( l_idx, 8).getString()
                                       );
            String l_current_zip = ( (l_page.parameterExists( "self"))
                                   ? l_page.getParameterString( ((String)l_columns.get( 7)) + l_idx)
                                   : l_load_matrix.col( l_idx, 7).getString()
                                   );
            if( l_page.isDebug()) l_out.println( "<h4>l_current_country: "
                                               + l_current_country
                                               + "l_current_zip: "
                                               + l_current_zip
                                               + "</h4>");
            if( l_current_country.equals( "USA"))
            {
                Vector l_cities = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                                      , "GM_WG_COMMON_LOV_PKG.cCITY_ZIP"
                                                      , l_current_zip
                                                      );
                l_multi_form.add(   new wds_sel_query( l_form2, l_bLocked ? true : l_bRO, "City",            ((String)l_columns.get( 5))  + l_idx, "", false, l_cities));              // 23
            }
            else
                l_multi_form.add(   new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "City",            ((String)l_columns.get( 5))  + l_idx, "", false, 16, 40));                // 23

          //l_multi_form.add(       new wds_text     ( l_form2, l_bRO, "State",           ((String)l_columns.get( 6))  + l_idx, "", false, 2));                     // 24
            Vector l_states = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                                  , ( l_current_country.equals( "USA")
                                                    ? "GM_WG_COMMON_LOV_PKG.cSTATE_ZIP"
                                                    : "GM_WG_COMMON_LOV_PKG.cSTATE_COUNTRY"
                                                    )
                                                  , ( l_current_country.equals( "USA")
                                                    ? l_current_zip
                                                    : l_current_country
                                                    )
                                                  );
            //if( l_states.size() > 0)
            l_multi_form.add(       new wds_sel_query( l_form2, l_bLocked ? true : l_bRO, "State",           ((String)l_columns.get( 6))  + l_idx, "", false, l_states));              // 24
            //else
            //l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "State",           ((String)l_columns.get( 6))  + l_idx, "", false, 2));                     // 24

            wds_element l_e = null;
            l_multi_form.add( l_e = new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Zip",             ((String)l_columns.get( 7))  + l_idx, "", false, 10));                    // 25
            if( l_current_country.equals( "USA"))
                l_e.setMoreAttrib( l_onChange);
          //l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Country",         ((String)l_columns.get( 10)) + l_idx, "", false, 16, 20));                // 26
            l_multi_form.add( l_e = new wds_sel_query( l_form2, l_bLocked ? true : l_bRO, "Country",         ((String)l_columns.get( 8)) + l_idx, "", false, l_countries));           // 26
            l_e.setMoreAttrib( l_onChange);
            l_multi_form.add(       new wds_text     ( l_form2, l_bLocked ? true : l_bRO, "Phone",           ((String)l_columns.get( 9)) + l_idx, "", false, 15));                    // 27

            // This will be loaded in load_grid_values below.  It will contain
            // the ID

            l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 10)) + l_idx,  ""));   // 28
        }

        //=========================================================================
        // The old way
        //=========================================================================
        //if( l_page.parameterExists( "dispchg"))
        //    l_form2.load_grid_values( l_load_matrix);
        //else if( l_page.parameterExists( "self"))
        // 	l_form2.load_request( request);
        //else
        //    l_form2.load_grid_values( l_load_matrix);
        //=========================================================================
        // The new way
        //=========================================================================
        if( l_page.parameterExists( "self"))
        {
            l_form2.load_request( request);
            if( l_page.isDebug()) l_out.println( "<h4>Loaded request </h4>");
        }
        else
        {
            l_form2.load_grid_values( l_load_matrix);
            if( l_page.isDebug()) l_out.println( "<h4>Loaded matrix 2</h4>");
        }

        //=====================================================================
        // Load the matrix of values...
        //=====================================================================

        if( l_page.isDebug()) l_out.println( "<h4>CP8</h4>");
      //l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
      //l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
      //l_out.println( "<table class=\"grid-scroll-rectangle\"  style=\"height: 490px;\" ><tr><td>");
      //l_out.println( "<div class=\"grid-scroll-box\"  style=\"height: 490px;\" >");
        l_multi_form.render_all( l_load_matrix, l_columns.size());
      //l_out.println( "</div>");
      //l_out.println( "</td></tr></table>");

        // Now, make the main submit button.
        if( l_page.isDebug()) l_out.println( "<h4>CP9</h4>");

        wds_hash l_hash = new wds_hash ();
        l_hash.add( "IM_PUSH_REQUEST_ID", l_im_push_request_id);
        l_main_form.addButton( "back", "Back", ""
                                             , ""
                                             , "location.href = 'action_custom_push_order_ship_page.jsp?I=" + l_hash.encrypt() + "'; "
                                             + "return false; "
                                             );
      //l_main_form.addButton( "back", "Back", "", "", "history.go( -1);");
        if( l_bNotLocked)
        l_main_form.addButton( "save", "Save", "", "");

        l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit")); // 29
        l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));                    // 30

        l_main_form.m_table_class = "form-table-hide";

        if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");
        l_multi_form.render_main();

        if( l_page.isDebug()) l_out.println( "<h4>CP11</h4>");

        //=========================================================================
        // Close the page up
        //=========================================================================
        //wds_htmlstream l_hstr = new wds_htmlstream ();
        //l_hstr.print( l_out.str());
        //l_out.print( l_hstr.str());
    }

    if( l_bLocked)
        l_out.println( "<p>** The status of this Push Order is not PENDING. Information on this screen cannot be modified.</p>");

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
    if( l_sp1 != null)
        l_sp1.closeStmt();
    if( l_sp != null)
        l_sp.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
