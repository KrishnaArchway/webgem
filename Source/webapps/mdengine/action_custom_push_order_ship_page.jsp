<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function numberSectionsFilledOut()
{
    dalert( 'numberSectionsFilledOut: enter');
    var l_form   = document.pstf1;
    var l_iCount = 0;

    //=========================================================================
    // SECTION 1
    //=========================================================================
    if(    (l_form.DISTRIBUTION_LIST_ORDER.value != '')
        || (l_form.DIVISION_DIST_LIST.value      != '')
      )
        l_iCount++;
    dalert( 'After Section 1: ' + l_iCount);

    //=========================================================================
    // SECTION 2
    //=========================================================================
    if( l_form.FLEET_SUBSCRIPTIONS.value != '')
        l_iCount++;
    dalert( 'After Section 2: ' + l_iCount);

    //=========================================================================
    // SECTION 3
    //=========================================================================
    if(    (l_form.SUBSCRIPTION_LIST.value   != '')
        || (l_form.SUBSCRIP_DIVIS_LINE.value != '')
      )
        l_iCount++;
    dalert( 'After Section 3: ' + l_iCount);

    //=========================================================================
    // SECTION 4
    //=========================================================================
    if(    (l_form.DIV_DEALER_LINE.value    != '')
        || (l_form.DEALER_FUNC_GROUP.value  != '')
        || (l_form.RCC_OR_DCD.value         != '')
        || (l_form.REGION.value             != '')
        || (l_form.GMMA.value               != '')
        || (l_form.ABC.value                != '')
        || (l_form.COMMERCIAL_VEHICLE.value != '')
      )
        l_iCount++;
    dalert( 'After Section 4: ' + l_iCount);

    //=========================================================================
    // SECTION 5
    //=========================================================================
    if(    (l_form.FIELD_EMPLOY_FUNC_ROL.value != '')
        || (l_form.DIVISION_WHOLESALE.value    != '')
      )
        l_iCount++;
    dalert( 'After Section 5: ' + l_iCount);

    //=========================================================================
    // SECTION 6
    //=========================================================================
    if(    (l_form.MAIL_LIST.value != '')
        || (l_form.SPO_LINE.value  != '')
      )
        l_iCount++;
    dalert( 'After Section 6: ' + l_iCount);

    //=========================================================================
    // SECTION 7
    //=========================================================================
    if( l_form.BUSINESS_PARTNERS_LIST.value != '')
        l_iCount++;
    dalert( 'After Section 7: ' + l_iCount);

    dalert( 'numberSectionsFilledOut: return');
    return l_iCount;
}


function moremainChecks( p_form)
{
    p_form = document.pstmain;

    dalert( 'action_custom_asn_kit_page:moreMainChecks');

    if(    (p_form.BTN_PRESSED.value == 'send')
        && (!confirm( 'Are you sure you want to send this Advanced Shipping Notice (ASN) Nomenclature?')))
        return 'Send Ignored';

    if(    (p_form.BTN_PRESSED.value == 'complete_and_send')
        && (!confirm( 'The current settings will not be saved.'
                    + '\r\nAre you sure you want to Complete and Send?'
                    + '\r\n'
                    + '\r\n- Clicking OK will save and exit'
                    + '\r\n- Clicking Cancel will exit without saving')))
        return 'Send Ignored';

    var i         = 0;
    var l_c2      = 'V_MINOQ_';
    var l_c3      = 'V_MAXOQ_';
    var l_c4      = 'V_STATUS_';
    var l_err     = '';
    var l_iErrNum = 1;
    dalert( 'action_custom_asn_kit_page:moreMainChecks: cp2');
    dalert( 'action_custom_asn_kit_page:moreMainChecks: cp3: ' + p_form.length);
    for( i = 0; i < p_form.length; ++i)
    {
        dalert( 'moreMainChecks iter: ' + i);
        var l_elem = p_form.elements[ i];
        dalert( 'moreMainChecks l_elem.name: ' + l_elem.name);
        if(    (l_elem.name.length > l_c2.length)
            && (l_elem.name.substring( 0, l_c2.length) == l_c2)
          )
        {
            var l_strNum = l_elem.name.substring( l_c2.length, l_elem.name.length);
            dalert( 'moreMainChecks check 1: ' + l_strNum);
            var l_this_c2 = l_c2 + l_strNum;
            var l_this_c3 = l_c3 + l_strNum;
            var l_this_c4 = l_c4 + l_strNum;

            dalert( 'values: |' + p_form[ l_this_c2].value
                          + '|' + p_form[ l_this_c3].value
                          + '|' + p_form[ l_this_c4].value);

            if(    (    (p_form.MODE.value != 'edit')
                     && (    (    (p_form[ l_this_c2].value == '')
                               || (p_form[ l_this_c3].value == '')
                             )
                          && (    (p_form[ l_this_c2].value != '')
                               || (p_form[ l_this_c3].value != '')
                             )
                        )
                   )
                || (    (p_form.MODE.value == 'edit')
                     && (    (    (p_form[ l_this_c2].value == '')
                               || (p_form[ l_this_c3].value == '')
                               || (p_form[ l_this_c4].value == '<%= wds_form.f_null_option %>')
                             )
                          && (    (p_form[ l_this_c2].value != '')
                               || (p_form[ l_this_c3].value != '')
                               || (p_form[ l_this_c4].value != '<%= wds_form.f_null_option %>')
                             )
                        )
                   )
              )
            {
                if( l_iErrNum != 1)
                    l_err += '\r\n';
                l_err += (l_iErrNum++) + ') For row ' + (parseInt( l_strNum) + 1) + ', Either '
                       + 'all or none of the values have to be set.'
                       ;
                dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
                p_form.BTN_PRESSED.value = '';
            }
        }

    }

    var l_numberSectionsFilledOut = 0;
    var l_check = false;
    dalert( 'Checking Sections');
    if(    (    (p_form.BTN_PRESSED.value == 'save_and_add_more')
             //|| (p_form.BTN_PRESSED.value == 'see_summary')
           )
        // DAE: 8/28/2006: We want to allow a call with no sections filled out.  Was: // != 1)
        && ((l_numberSectionsFilledOut = numberSectionsFilledOut()) > 1)
      )
    {
        if( l_iErrNum != 1)
            l_err += '\r\n';
        l_err += (l_iErrNum++) + ') '
                               + (l_numberSectionsFilledOut == 0 ? 'None ' : 'More than one ')
                               + 'of the sections were filled out.  Please fill out a section.';
		l_check = true;                               
        dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
        p_form.BTN_PRESSED.value = '';
    }
    
    if((p_form.BTN_PRESSED.value == 'save_and_add_more'))
    {
        if(l_check == false && document.pstf1.TYPE_SHIP_TO.value != '-null-' && document.pstf1.BUSINESS_PARTNERS_LIST.value != '')
        {
            l_err += '\r\n';
        	l_err += (l_iErrNum++) + ') '
                               + 'Please change ship type to none or remove business partner IDs.';
        	dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
        	p_form.BTN_PRESSED.value = '';
        }
        if(l_check == false && document.pstf1.TYPE_SHIP_TO.value == 'WS' && document.pstf1.DIVISION_WHOLESALE.value == '')
        {
            l_err += '\r\n';
        	l_err += (l_iErrNum++) + ') '
                               + 'Please select division in Wholesale.';
        	dalert( 'moreMainChecks err so far:\r\n\r\n' + l_err);
        	p_form.BTN_PRESSED.value = '';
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
wds_oracle_sp   l_sp1  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_page    l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    if( l_page.isDebug()) l_out.println( "<h3>" + "Starting" + ":</h3>");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);

    wds_dateobj l_now = new wds_dateobj ();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 0: " + l_now.elapsed() + "</h4>");

    //=============================================================================
    // Find out if we are ACS
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP0</h4>");
    String l_is_acs = "";
    l_is_acs = l_db.db().selectValueString( "select frmASNMainPage.is_acs( '" + l_page.session().getValue( "USER_ID") + "') "
                                            + "from dual");
    if( l_page.isDebug()) l_out.println( "<h1>is_acs: " + l_is_acs + "</h1>");

    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 1: " + l_now.elapsed() + "</h4>");
    String l_im_push_request_id = "0";
    if( l_page.parameterExists( "FK"))
    {
        wds_hash l_fks = new wds_hash (l_page.getParameterString( "FK"));
        l_im_push_request_id = l_fks.get( "IM_PUSH_REQUEST_ID");
    }
    else
        l_im_push_request_id = l_page.getParameterString( "IM_PUSH_REQUEST_ID");

    //=====================================================================
    // Find the current status of the push request.
    //=====================================================================
    String l_current_status = "P";
    if( !l_im_push_request_id.equals( "0"))
        l_current_status = l_db.db().selectValueString( "select status from im_push_requests where IM_PUSH_REQUEST_ID = " + l_im_push_request_id);
    if( l_page.isDebug()) l_out.println( "<h2>l_current_status: " + l_current_status + "</h2>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 2: " + l_now.elapsed() + "</h4>");
    String l_mode = l_page.parameterExists( "MODE")
                  ? l_page.getParameterString( "MODE")
                  : "edit"
                  ;
    if( l_page.isDebug()) l_out.println( "<h3>Mode = :" + l_mode + ":</h3>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 3: " + l_now.elapsed() + "</h4>");

    //String l_dep_val = "0";
    //if( l_page.parameterExists( "FIELD" ) ) l_dep_val = l_page.getParameterString( "FIELD");
	//if( l_dep_val.equals(wds_form.f_null_option) ) l_dep_val = "0";

    //=============================================================================
    // Screen Title
    //=============================================================================
    l_out.println( "<div class=\"screen-description\">Push Order Ship-To</div>");

    //=========================================================================
    // Page Body goes here.
    //=========================================================================

    if( l_page.isDebug()) l_out.println( "<h3>CP5</h3>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 4: " + l_now.elapsed() + "</h4>");
    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_push_order_ship_page_p.jsp");
    wds_form l_main_form = l_multi_form.main_form();

    wds_form l_form = l_multi_form.push_form( "f1");

    if( l_page.isDebug()) l_out.println( "<h3>CP6</h3>");

    //if( l_page.isDebug()) l_out.println( "<h4>l_dep_val: " + l_dep_val + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP7</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 5: " + l_now.elapsed() + "</h4>");

    Vector l_distribution_list_order_lov  = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.distribution_list_order_lov", l_mode);
    Vector l_subscription_list_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.subscription_list_lov",       l_mode);
    Vector l_type_ship_to_lov             = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.type_ship_to_lov",            l_mode);
    Vector l_division_lov                 = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.division_lov",                l_mode);
    Vector l_wholesale_div                = new Vector();
    l_wholesale_div.add(new wds_ro_pair("*ALL","*ALL Selected Above"));
    l_wholesale_div.addAll(l_division_lov);
    Vector l_dealer_line_lov              = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.dealer_line_lov",             l_mode);
    Vector l_dealer_func_group_lov        = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.dealer_func_group_lov",       l_mode);
    Vector l_rcc_or_dcd_lov               = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.rcc_or_dcd_lov",              l_mode);
    Vector l_region_lov                   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.region_lov",                  l_mode);
    Vector l_gmma_lov                     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.gmma_lov",                    l_mode);
  //Vector l_field_lov                    = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.field_lov",                   l_mode);
  //Vector l_employee_function_role_lov   = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.employee_function_role_lov",  l_dep_val);
    Vector l_spo_line_lov                 = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.spo_line_lov",                l_mode);
    Vector l_mail_list_lov                = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.mail_list_lov",               l_mode);
    Vector l_attention_lov                = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.attention_lov",               l_mode);
    Vector l_subscription_lov             = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.subscription_lov",            l_mode);
    Vector l_matrix_mail_list_lov         = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.matrix_mail_list_lov",        l_mode);
    Vector l_fleet_subscriptions_lov      = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.fleet_subscription_list_lov", l_mode);
    Vector l_commercial_vehicle_lov       = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.commercial_vehicle_lov",      l_mode);
    Vector l_division_dealer_line_lov     = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.division_dealer_line_lov",    l_mode);
    Vector l_division_field_func_role_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.field_employee_func_role_lov",l_mode);

    if( l_page.isDebug()) l_out.println( "<h4>l_division_dealer_line_lov: "
                                       + (l_division_dealer_line_lov == null ? "is null" : "is not null")
                                       + "</h4>");
    if( l_page.isDebug()) wds_utils.printNameValueVector( l_out, l_division_dealer_line_lov, "l_division_dealer_line_lov");

    if( l_page.isDebug())
    {
        l_out.println( "<h1>Dumping l_commercial_vehicle_lov</h1>");
        l_page.dump( l_out, "l_commercial_vehicle_lov", l_commercial_vehicle_lov);
    }

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 6: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Load the form.
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>CP7.6</h3>");

    //=====================================================================
    // DAE 10/7/05: ARCHWG:726
    //=====================================================================
    //
    // wg_save
    //
    //     field1	p_im_push_request_id,	   field1  as c1,   0
    //     field2	p_push_description,		   field3  as c3,   1
    //     field3	p_distribution_list_order, field21 as c21,  2
    //     field4	p_subscription_list,	   field25 as c25,  3
    //     field5	p_type_ship_to,			   field4  as c4,   4
    //     field6	p_division_dealer,		   field22 as c22,  5
    //     field7	p_dealer_line,			   field26 as c26,  6
    //     field8	p_dealer_func_group,	   field5  as c5,   7
    //     field9	p_rcc_or_dcd,			   field6  as c6,   8
    //     field10	p_region,				   field7  as c7,   9
    //     field11	p_gmma,					   field8  as c8,  10
    //     field12	p_field,				   field9  as c9,  11
    //     field13	p_employee_function_role,  field10 as c10, 12
    //     field14	p_spo_line,				   field11 as c11, 13
    //     field15	p_mail_list,			   field24 as c24, 14
    //     field16	p_business_partners_list,  field12 as c12, 15
    //     field17	p_attention,			   field13 as c13, 16
    //     field18	v_num_ship_to,			   field23 as c23, 17
    //     field19	p_total_number_of_ship_tos field14 as c14, 18
    //     field20	v_WG_PUSH_SCR_DATA_SEQ,	   field15 as c15, 19
    //     field21 	p_division_dist_list,      field16 as c16, 20
    //     field22 	p_division_subscrip_list,  field17 as c17, 21
    //     field23 	p_division_wholesale,      field18 as c18, 22
    //     field24 	p_abc,                     field19 as c19, 23
    //     field25 	p_fleet_subscription_list, field20 as c20  24
    //     field26 	p_subscription_dealer_line 	    		   25
	//
    // load_form
    //
    //     field1           as c1,   p_im_push_request_id,
    //     push_description as c2,	 push_description
    //     field3           as c3,   p_distribution_list_order,
    //     field21          as c21,  p_division_dist_list,
    //     field25          as c25,  p_fleet_subscription_list
    //     field4           as c4,   p_subscription_list,
    //     field22          as c22,  p_division_subscrip_list,
    //     field26          as c26,  p_subscription_dealer_line
    //     field5           as c5,   p_type_ship_to,
    //     field6           as c6,   p_division_dealer,
    //     field7           as c7,   p_dealer_line,
    //     field8           as c8,   p_dealer_func_group,
    //     field9           as c9,   p_rcc_or_dcd,
    //     field10          as c10,  p_region,
    //     field11          as c11,  p_gmma,
    //     field24          as c24,  p_abc
    //     field27          as c27,  p_commecial_vehicle,
    //     field12          as c12,  p_field,
    //     field13          as c13,  p_employee_function_role,
    //     field23          as c23,  p_division_wholesale,
    //     field14          as c14,  p_spo_line,
    //     field15          as c15,  p_mail_list,
    //     field16          as c16,  p_business_partners_list,
    //     field17          as c17,  p_attention,
    //     field18          as c18,  v_num_ship_to,
    //     field19          as c19,  p_total_number_of_ship_tos,
    //     field20          as c20   v_WG_PUSH_SCR_DATA_SEQ,
    //
    //-----------------------------------------------------------------------

    // put in by Bob L.

    int col_im_push_request_id       =  0;
    int col_push_description         =  1;
    int col_distribution_list_order  =  2;
    int col_division_dist_list       =  3;
    int col_fleet_subscription_list  =  4;
    int col_subscription_list        =  5;
    int col_division_subscrip_list   =  6;
    int col_subscription_dealer_line =  7;
    int col_type_ship_to             =  8;
    int col_division_dealer          =  9;
    int col_dealer_line              = 10;
    int col_dealer_func_group        = 11;
    int col_rcc_or_dcd               = 12;
    int col_region                   = 13;
    int col_gmma                     = 14;
    int col_abc                      = 15;
    int col_commecial_vehicle        = 16;
    int col_field                    = 17;
    int col_employee_function_role   = 18;
    int col_division_wholesale       = 19;
    int col_spo_line                 = 20;
    int col_mail_list                = 21;
    int col_business_partners_list   = 22;
    int col_attention                = 23;
    int col_num_ship_to              = 24;
    int col_total_number_of_ship_tos = 25;
    int col_WG_PUSH_SCR_DATA_SEQ     = 26;
    //wds_query l_load_form = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushOrderShipPage.load_form", l_im_push_request_id, l_mode);

    l_sp1 = new wds_oracle_sp( l_db.get_base_connection()
                             , "frmPushOrderShipPage.load_form"
                             , 6
                             );

    l_sp1.setString( l_im_push_request_id);
    l_sp1.setString( l_mode);
    int l_iIdxCur       = l_sp1.setOutCursor();
    int l_iManAddrCount = l_sp1.setOutInt();
    int l_iIdxCode      = l_sp1.setOutInt();
    int l_iIdxErrm      = l_sp1.setOutString();

    l_sp1.execute();

    if( l_sp1.getOutInt( l_iIdxCode) != 0)
        throw new wds_matrix_exception( l_sp1.getOutString( l_iIdxErrm));

    wds_query l_load_form = l_sp1.getQuery();
    int l_iNumManualAddr  = l_sp1.getOutInt( l_iManAddrCount);

    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
    if( l_page.isDebug()) l_load_form.dump( l_out);
    if( l_load_form.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmPushOrderShipPage.load_form returns more than one row.");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 7: " + l_now.elapsed() + "</h4>");

	String l_type_of_ship_to = "";
	if( l_page.parameterExists("self"))
	  	l_type_of_ship_to = l_page.getParameterString("TYPE_SHIP_TO");
	else
	  	l_type_of_ship_to = l_load_form.col( 0, col_type_ship_to).getString();

    if( l_page.isDebug()) l_out.println( "<h4>TYPE SHIP TO:" + l_type_of_ship_to + ":" + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 8: " + l_now.elapsed() + "</h4>");

	//if( l_dep_val.equals("0") )
	//{
	//	l_dep_val = l_load_form.col(0,col_field).getString();
    //    l_employee_function_role_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.employee_function_role_lov",  l_dep_val);
	//}

	// Division 3 loading .........

    //String l_subscription_list_id = wds_form.f_null_option;
    //if( l_page.parameterExists( "SUBSCRIPTION_LIST" ) )
    //	l_subscription_list_id = l_page.getParameterString( "SUBSCRIPTION_LIST" );
    //else
	//	l_subscription_list_id = l_load_form.col(0,col_division_dealer).getString();
	//if( l_subscription_list_id.equals(wds_form.f_null_option) ) l_subscription_list_id = "";
    //if( l_page.isDebug()) l_out.println( "<h3>l_subscription_list_id = " + l_subscription_list_id + "</h3>");
    //Vector l_abc_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.abc_lov", l_subscription_list_id );
    Vector l_abc_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "frmPushOrderShipPage.abc_lov");

    // Dealer Line Loading
    String l_dealer_line_id = wds_form.f_null_option;
    if( l_page.parameterExists( "DEALER_LINE2" ) )
    {
    	l_dealer_line_id = l_page.getParameterString( "DEALER_LINE2" );
    }
    else
    {
		l_dealer_line_id = l_load_form.col(0,col_subscription_dealer_line).getString();

    }
	if( l_dealer_line_id.equals(wds_form.f_null_option) ) l_dealer_line_id = "";
    if( l_page.isDebug()) l_out.println( "<h3>l_dealer_line_id = " + l_dealer_line_id + "</h3>");
    Vector l_subscription_dealer_line_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(), "frmPushOrderShipPage.dealer_line_lov", l_dealer_line_id );

    //=====================================================================
    // Create the top form for SKU data.
    //=====================================================================

    if( l_page.isDebug()) l_out.println( "<h3>CP8</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 9: " + l_now.elapsed() + "</h4>");

    boolean l_readonly_div_dealer_line        = true; wds_element   l_div_dealer_line          = null;
	//boolean l_readonly_subscription_list              = true; wds_sel_query l_e_subscription_list              = null;
	//boolean l_readonly_dealer_line            = true; wds_sel_query l_e_dealer_line            = null;
	boolean l_readonly_dealer_function_group  = true; wds_sel_query l_e_dealer_function_group  = null;
	boolean l_readonly_rcc_or_dcd_dealer      = true; wds_sel_query l_e_rcc_or_dcd_dealer      = null;
	boolean l_readonly_region                 = true; wds_sel_query l_e_region                 = null;
	boolean l_readonly_gma                    = true; wds_sel_query l_e_gma                    = null;
	boolean l_readonly_abc                    = true; wds_sel_query l_e_abc                    = null;
	boolean l_readonly_comm_veh               = true; wds_sel_query l_e_commercial_vehicle     = null;

    boolean l_readonly_field_func_role        = true; wds_element   l_field_func_role          = null;
  //boolean l_readonly_field                  = true; wds_sel_query l_e_field                  = null;
  //boolean l_readonly_employee_function_role = true; wds_sel_query l_e_employee_function_role = null;
	boolean l_readonly_division_wholesale              = true; wds_element   l_e_division_wholesale              = null;

	boolean l_readonly_spo_line               = true; wds_element   l_e_spo_line               = null;
	boolean l_readonly_mail_list              = true; wds_element   l_e_mail_list              = null;

	if( l_type_of_ship_to.equals("DL") )
	{
        l_readonly_div_dealer_line        = false;
		//l_readonly_subscription_list              = false;
		//l_readonly_dealer_line            = false;
		l_readonly_dealer_function_group  = false;
		l_readonly_rcc_or_dcd_dealer      = false;
		l_readonly_region                 = false;
		l_readonly_gma                    = false;
		l_readonly_abc                    = false;
		l_readonly_comm_veh               = false;
	}
	else if( l_type_of_ship_to.equals("WS") )
	{
        l_readonly_field_func_role        = false;
      //l_readonly_field                  = false;
	  //l_readonly_employee_function_role = false;
		l_readonly_division_wholesale              = false;
	}
	else if( l_type_of_ship_to.equals("SD") )
	{
		l_readonly_spo_line               = false;
		l_readonly_mail_list              = false;
    }

    if( l_page.isDebug()) l_out.println( "<h3>CP8b</h3>");
	String l_onChange = " onChange=\"dalert('x1'); "
                      + "document.body.style.cursor = 'wait'; "
	                  + "document.pstmain.action = "
  					  + "'action_custom_push_order_ship_page.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, true); dalert('x3');\" "
					  ;

    if( l_page.isDebug()) l_out.println( "<h3>CP8</h3>");
    wds_sel_query l_e = null;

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
    if( l_page.isDebug()) l_out.println( "<h2>l_bLocked: "    + (l_bLocked ? "true" : "false")    + "</h2>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 10: " + l_now.elapsed() + "</h4>");
    if( l_im_push_request_id.equals( "0"))
    l_multi_form.add(                              new wds_hidden(    l_form, "im_push_request_id", l_im_push_request_id));                                                                                                            // 01
    else
    l_multi_form.add(                              new wds_text(      l_form, true,                                                 "Push ID",                                "im_push_request_id",  l_im_push_request_id, true, 12)); // 01
    if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    l_multi_form.add(                              new wds_text(      l_form, true,                                                 "Push Name",                              "push_description",            "",    false, 40));                   // 02
    if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    l_multi_form.add(                              new wds_cb_values( l_form, l_bLocked ? true : false, "What distribution list should receive this order<br/>- Choose all that apply", "distribution_list_order",     "",    false, l_distribution_list_order_lov));
  //l_multi_form.add(                       l_e =  new wds_sel_query( l_form, false,                                                "Division",                               "division_dist_list",                   "",    false, l_division_lov                ));
  //l_e.set_null( wds_form.f_null_option, "*None");
    if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    l_multi_form.add(                              new wds_cb_values( l_form, false,                                                "Divisions<br/>- Choose all that apply",  "division_dist_list",                   "",    false, l_division_lov                ));

    if( l_page.isDebug()) l_out.println( "<h4>CP101</h4>");
    l_multi_form.add(                              new wds_frm_separator(l_form));
    if( l_page.isDebug()) l_out.println( "<h4>CP102</h4>");
    l_multi_form.add(                              new wds_cb_values( l_form, l_bLocked ? true : false, "Fleet Subscriptions<br/>- Choose all that apply", "fleet_subscriptions",     "",    false, l_fleet_subscriptions_lov));

    if( l_page.isDebug()) l_out.println( "<h4>CP103</h4>");
    l_multi_form.add(                              new wds_frm_separator(l_form));
  //l_multi_form.add( l_e                        = new wds_sel_query( l_form, l_bLocked ? true : false, "What subscription should receive this order",     "subscription_list",       "",    false, l_subscription_list_lov      ));
  //l_e.set_null( wds_form.f_null_option, "*None");
    if( l_page.isDebug()) l_out.println( "<h4>CP104</h4>");
    l_multi_form.add(                              new wds_cb_values( l_form, l_bLocked ? true : false, "Subscriptions<br/>- Choose all that apply",      "subscription_list",       "",    false, l_subscription_list_lov      ));
  //l_multi_form.add(                       l_e =  new wds_sel_query( l_form, false,                                                "Divisions",                               "division_subscrip_list",                   "",    false, l_division_lov               ));
  //l_e.set_null( wds_form.f_null_option, "*None");
    if( l_page.isDebug()) l_out.println( "<h4>CP105</h4>");
    l_multi_form.add(                              new wds_cb_values( l_form, false,                    "Division / Lines<br/>- Choose all that apply",    "subscrip_divis_line",          "",    false, l_division_dealer_line_lov   ));
  //l_multi_form.add( l_e                        = new wds_sel_query( l_form, false,                                                "Dealer Line",                            "subscription_dealer_line",                "",    false, l_subscription_dealer_line_lov           ));
  //l_e.set_null( wds_form.f_null_option, "*None");

    //l_multi_form.add( new wds_frm_txt( l_form, "Subscriptions listed here are used to facilitate a push request"));
    if( l_page.isDebug()) l_out.println( "<h4>CP106</h4>");
    l_multi_form.add(                              new wds_frm_separator(l_form));
    if( l_page.isDebug()) l_out.println( "<h4>CP107</h4>");
    l_multi_form.add( l_e                        = new wds_sel_query( l_form, l_bLocked ? true : false,                             "Type of Ship to",                        "type_ship_to",                "",    false, l_type_ship_to_lov           ));
    l_e.set_null( wds_form.f_null_option, "None");
	l_e.setMoreAttrib( l_onChange);
    l_multi_form.add(                              new wds_frm_section(   l_form, "DEALER"));



    if( l_page.isDebug()) l_out.println( "<h4>CP108</h4>");
    l_multi_form.add( l_div_dealer_line            = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_div_dealer_line,          "Division / Lines<br/>- Choose all that apply",    "div_dealer_line",         "",    false, l_division_dealer_line_lov));
    //l_multi_form.add( l_e_subscription_list              = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_subscription_list,              "Division",                               "subscription_list",                   "",    false, l_division_lov               ));
    //l_e_subscription_list.set_null( wds_form.f_null_option, "*None");
    //if( l_page.isDebug()) l_out.println( "<h4>CP109</h4>");
    //l_multi_form.add( l_e_dealer_line            = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_dealer_line,            "Dealer Line",                            "dealer_line",                 "",    false, l_dealer_line_lov            ));



    if( l_page.isDebug()) l_out.println( "<h4>CP110</h4>");
    /*Added by Shrinivas Jagtap for PDS 101413 Push Order*/
    //l_multi_form.add( l_e_dealer_function_group  = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_dealer_function_group,  "Dealer Function Group","dealer_func_group", "",    false, l_dealer_func_group_lov      ));
    l_multi_form.add( new wds_hidden(l_form, "dealer_func_group", ""));
    /*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
    
	if( l_page.isDebug()) l_out.println( "<h4>CP111</h4>");
    l_multi_form.add( l_e_rcc_or_dcd_dealer      = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_rcc_or_dcd_dealer,      "DCD or RCC Dealers",                     "rcc_or_dcd",                  "",    false, l_rcc_or_dcd_lov             ));
    if( l_page.isDebug()) l_out.println( "<h4>CP112</h4>");
    l_multi_form.add( l_e_region                 = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_region,                 "Region",                                 "region",                      "",    false, l_region_lov                 ));
    if( l_page.isDebug()) l_out.println( "<h4>CP113</h4>");
    l_multi_form.add( l_e_gma                    = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_gma,                    "GMMA",                                   "gmma",                        "",    false, l_gmma_lov                   ));
    if( l_page.isDebug()) l_out.println( "<h4>CP114</h4>");
    l_multi_form.add( l_e_abc                    = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_abc,                    "A/B/C",                                  "abc",                         "",    false, l_abc_lov                    ));
    if( l_page.isDebug()) l_out.println( "<h4>CP115</h4>");
    l_multi_form.add( l_e_commercial_vehicle     = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_comm_veh,               "Commercial Dealer",                      "commercial_vehicle",          "",    false, l_commercial_vehicle_lov    ));

    l_multi_form.add(                              new wds_frm_section(   l_form, "WHOLESALE"));
    if( l_page.isDebug()) l_out.println( "<h4>CP116</h4>");
    l_multi_form.add( l_field_func_role          = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_field_func_role,        "Employee Function Role<br/>- Choose all that apply",    "field_employ_func_rol",         "",    false, l_division_field_func_role_lov));
  //l_multi_form.add( l_e_field                  = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_field,                  "Field",                                  "field",                       "",    false, l_field_lov                  ));
  //if( l_page.isDebug()) l_out.println( "<h4>CP117</h4>");
  //l_multi_form.add( l_e_employee_function_role = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_employee_function_role, "Employee Function Role",                 "employee_function_role",      "",    false, l_employee_function_role_lov ));
    if( l_page.isDebug()) l_out.println( "<h4>CP118</h4>");
    l_multi_form.add( l_e_division_wholesale              = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_division_wholesale,              "Division",                               "division_wholesale",                   "",    false, l_wholesale_div               ));
  //l_multi_form.add( l_e_division_wholesale              = new wds_sel_query( l_form, l_bLocked ? true : l_readonly_division_wholesale,              "Division",                               "division_wholesale",                   "",    false, l_wholesale_div               ));
  //l_e_division_wholesale.set_null( wds_form.f_null_option, "*None");

     /*Added by Shrinivas Jagtap for PDS 101413 Push Order*/	
//    l_multi_form.add( new wds_frm_section(   l_form, "SPO /ACDelco"));
	l_multi_form.add( new wds_frm_section(   l_form, "ACDelco"));
    /*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
    if( l_page.isDebug()) l_out.println( "<h4>CP119</h4>");
    l_multi_form.add( l_e_mail_list              = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_mail_list,              "Mail List",                              "mail_list",                   "",    true,  l_mail_list_lov              ));
    if( l_page.isDebug()) l_out.println( "<h4>CP120</h4>");
    /*Added by Shrinivas Jagtap for PDS 101413 Push Order*/
//    l_multi_form.add( l_e_spo_line               = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_spo_line,               "SPO Line",                               "spo_line",                    "",    false, l_spo_line_lov               ));
    l_multi_form.add( l_e_spo_line               = new wds_cb_values( l_form, l_bLocked ? true : l_readonly_spo_line,               "ACDelco Product Line",                               "spo_line",                    "",    false, l_spo_line_lov               ));
     /*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 11: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP9</h3>");
    l_multi_form.add(                              new wds_frm_separator(l_form));
	wds_element l_e_business_partner_ids = null;
    if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    l_multi_form.add( l_e_business_partner_ids   = new wds_textarea(  l_form, l_bLocked ? true : false,  "Business Partner IDs (Comma Delimited)", "business_partners_list",      "",    false, 4000, 4, 60, "Soft")); // 15
	l_e_business_partner_ids.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
    l_multi_form.add(                              new wds_frm_separator(l_form));
    if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
    l_multi_form.add(                              new wds_sel_query( l_form, l_bLocked ? true : false,  "(*) Attention",                              "attention",                   "",    false, l_attention_lov              ));
  //if( l_page.isDebug()) l_out.println( "<h4>CP100</h4>");
  //  l_multi_form.add(                              new wds_int(       l_form, true,   "Number of Ship-To's for this screen",    "number_of_ship_tos",   "",    false, 12));                   // 06

    //=========================================================================
    // DAE 10/3/05: Concern ARCHGM:725
    //=========================================================================
    //=========================================================================
    // SGW 10/14/05: Removed Concern ARCHGM:734
    //=========================================================================
//    l_multi_form.add(                              new wds_int(       l_form, true,   "Total Number of Ship-To's Selected",     "total_number_of_ship_tos","", false, 12));                   // 06
    //=========================================================================
    // SGW 10/14/05: Removed Concern ARCHGM:734
    //=========================================================================
    //=========================================================================
    // DAE 10/3/05: Concern ARCHGM:725
    //=========================================================================

	//=====================================================================
	// Deal with the Type of Ship to nulls and stuff
	//=====================================================================

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 12: " + l_now.elapsed() + "</h4>");
	//l_e_subscription_list             .set_null( wds_form.f_null_option, "*None");
	//l_e_dealer_line           .set_null( wds_form.f_null_option, "*None");
	/*Added by Shrinivas Jagtap for PDS 101413 Push Order*/
	//l_e_dealer_function_group .set_null( wds_form.f_null_option, "*None");
	/*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
	l_e_rcc_or_dcd_dealer     .set_null( wds_form.f_null_option, "*None");
	l_e_region                .set_null( wds_form.f_null_option, "*None");
	l_e_gma                   .set_null( wds_form.f_null_option, "*None");
	l_e_abc                   .set_null( wds_form.f_null_option, "*None");
	l_e_commercial_vehicle    .set_null( wds_form.f_null_option, "*None");

  //l_e_field                 .set_null( wds_form.f_null_option, "*None");
  //l_e_employee_function_role.set_null( wds_form.f_null_option, "*None");
  //_e_division_wholesale             .set_null( wds_form.f_null_option, "*None");

  //l_e_spo_line              .set_null( wds_form.f_null_option, "*None");
  //l_e_mail_list             .set_null( wds_form.f_null_option, "*None");

  //l_e_subscription_list.setMoreAttrib( l_onChange);
  //l_e_field.setMoreAttrib( l_onChange);

    //=====================================================================
    // Load the form
    //=====================================================================
    if( l_page.parameterExists( "self"))
        l_form.load_request( request);
    else
        l_form.load_values( l_load_form);
    if( l_page.isDebug()) l_form.dump( l_out, "FORM_PART");

    if( l_page.isDebug()) l_out.println( "<h3>CP11</h3>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 13: " + l_now.elapsed() + "</h4>");

	//=====================================================================
	// Deal with the Type of Ship to options
	//=====================================================================

	if( !l_type_of_ship_to.equals("DL") )
	{
        l_div_dealer_line         .setVal("");
		//l_e_subscription_list             .setVal("");
		//l_e_dealer_line           .setVal("");
		/*Added by Shrinivas Jagtap for PDS 101413 Push Order*/
		//l_e_dealer_function_group .setVal("");
		/*Ended by Shrinivas Jagtap for PDS 101413 Push Order*/
		l_e_rcc_or_dcd_dealer     .setVal("");
		l_e_region                .setVal("");
		l_e_gma                   .setVal("");
		l_e_abc                   .setVal("");
	    l_e_commercial_vehicle    .setVal("");
	}

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 14: " + l_now.elapsed() + "</h4>");
	if( !l_type_of_ship_to.equals("WS") )
	{
        l_field_func_role         .setVal("");
      //l_e_field                 .setVal("");
	  //l_e_employee_function_role.setVal("");
		l_e_division_wholesale             .setVal("");
	}

	if( !l_type_of_ship_to.equals("SD") )
	{
		l_e_spo_line              .setVal("");
		l_e_mail_list             .setVal("");
	}

	//-------------------------------------------------------------------

    l_multi_form.render_all();
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 15: " + l_now.elapsed() + "</h4>");

    //l_out.println( "<p>Subscriptions listed here are used to facilitate a push request<p>");

    if( l_page.isDebug()) l_out.println( "<h3>CP12</h3>");
    l_out.println( "<form name=\"dummy1\" action=\"\" onSubmit=\"return false;\">"
               //+ "<input "
               //+ "type=\"button\" "
               //+ "class=\"form-button\" "
               //+ "name=\"addresses\" "
               //+ "value=\"Click to Manually Enter Additional Addresses (Old Way)\" "
               //+ "onClick=\""
               //        //+ "if( confirm( 'Are you sure you want to loose changes?')) "
               //        //+ "{ "
               //              + "document.pstmain." + wds_form.f_button_field + ".value = this.name; "
               //              + "processmain( document.main); "
               //        //+ "} "
               //          + "\" "
               //+ ">"
               //+ "<br/>"
                 + "<input "
                 + "type=\"button\" "
                 + "class=\"form-button\" "
                 + "name=\"addresses_new\" "
                 + ( l_bLocked
                   ? "value=\"Show Additional Addresses\" "
                   : "value=\"Click to Manually Enter Additional Addresses\" "
                   )
                 + "onClick=\""
                         //+ "if( confirm( 'Are you sure you want to loose changes?')) "
                         //+ "{ "
                               + "document.pstmain." + wds_form.f_button_field + ".value = this.name; "
                               + "processmain( document.main); "
                         //+ "} "
                           + "\" "
                 + ">"
                 + "</form>");

    l_out.println( "<p>Current Number of manual addresses: " + l_iNumManualAddr + "<p>");
    l_out.println( "<p>Orders from manually entered addresses will not be included in a consolidated box<p>");

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 16: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h3>CP13</h3>");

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

    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 17: " + l_now.elapsed() + "</h4>");
    if( l_page.isDebug()) l_out.println( "<h4>CP14</h4>");

    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================

    Vector l_columns = new Vector ();
    l_columns.add( "V_SKU_");             // 01
    l_columns.add( "V_FQ_");              // 02
    l_columns.add( "V_SUB_");             // 03
    l_columns.add( "V_MAILLIST_");        // 04
    l_columns.add( "V_QTYTHISSCRN_");     // 05
    //=========================================================================
    // SGW 10/14/05: Removed Concern ARCHGM:734
    //=========================================================================
//    l_columns.add( "V_TTLQTYTHISPUSH_");  // 06
//    l_columns.add( "V_QUANAVAIL_");       // 07
//    l_columns.add( "V_QUANTITYREMAIN_");  // 08
    //=========================================================================
    // SGW 10/14/05: Removed Concern ARCHGM:734
    //=========================================================================
    l_columns.add( "V_ID_");              // 09

    //=====================================================================
    // Create the matrix
    //=====================================================================
    // For Blanks Use:
    //wds_query l_load_matrix = new wds_query( l_columns, l_num_comp_skus);
    // Otherwise
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP15 load_matrix_rows: " + l_im_push_request_id + "</h4>");
    wds_query l_load_matrix = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmPushOrderShipPage.load_matrix_rows", l_im_push_request_id, l_mode);
    if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");
    if( l_page.isDebug()) l_load_matrix.dump( l_out);
    l_load_matrix.trim();
    if( l_page.isDebug()) l_out.println( "<h2>After Trim</h2>");
    if( l_page.isDebug()) l_load_matrix.dump( l_out);

    if( l_columns.size() != l_load_matrix.num_cols() ) throw new wds_form_exception ("**UNEXPECTED: action_custom_push_order_ship_page.jsp: Matrix returns more columns than columns defined");
    if( l_load_matrix.num_rows() == 0                ) throw new wds_form_exception ("**UNEXPECTED: action_custom_push_order_ship_page.jsp: Matrix returns no rows");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 18: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Iterate matrix query results in
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>CP16:" + l_load_matrix.num_rows() + "</h4>");
    for( int l_idx = 0; l_idx < l_load_matrix.num_rows(); ++l_idx)
    {
        if( l_page.isDebug()) l_out.println( "<h4>CP17: " + l_idx + "</h4>");
        l_multi_form.add( new wds_utext    ( l_form2, true,                     "Item",                     ((String)l_columns.get( 0)) + l_idx, "", false, 40));                                        // 10
        l_multi_form.add( new wds_int      ( l_form2, l_bLocked ? true : false, "Fixed Qty",                ((String)l_columns.get( 1)) + l_idx, "", false, 12));                     // 11
		
		l_multi_form.add( new wds_checkbox ( l_form2, l_bLocked ? true : false, "Use US-SSM Subscription Quantity",((String)l_columns.get( 2)) + l_idx, "", false ));                        // 12
        l_multi_form.add( new wds_checkbox ( l_form2, l_bLocked ? true : false, "Use CCA Subscription Quantity",  ((String)l_columns.get( 3)) + l_idx, "", false ));                        // 13

		/*l_multi_form.add( new wds_checkbox ( l_form2, l_bLocked ? true : false, "Use VSSM Subscription Quantity",((String)l_columns.get( 2)) + l_idx, "", false ));                        // 12
        l_multi_form.add( new wds_checkbox ( l_form2, l_bLocked ? true : false, "Use SPO Subscription Quantity",  ((String)l_columns.get( 3)) + l_idx, "", false ));                        // 13
		*/

        //=====================================================================
        // DAE 7/17/06: Concern ARCHGM:849
        //=====================================================================
        //l_multi_form.add( new wds_text     ( l_form2, true,                     "Qty for this screen",      ((String)l_columns.get( 4)) + l_idx, "", false, 40));                                        // 14
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 4)) + l_idx, ""));

        //=====================================================================
        // DAE 10/3/05: Concern ARCHGM:725
        //=====================================================================

        //=========================================================================
        // SGW 10/14/05: Removed Concern ARCHGM:734
        //=========================================================================
        //l_multi_form.add( new wds_text     ( l_form2, true,  "Total Qty for this push",((String)l_columns.get( 5)) + l_idx, "", false, 40));                                         // 15
        //l_multi_form.add( new wds_text     ( l_form2, true,  "Quantity Available",     ((String)l_columns.get( 6)) + l_idx, "", false, 40));                                         // 16
        //l_multi_form.add( new wds_text     ( l_form2, true,  "Quantity Remaining",     ((String)l_columns.get( 7)) + l_idx, "", false, 40));                                         // 17

        //=========================================================================
        // SGW 10/14/05: Removed Concern ARCHGM:734
        //=========================================================================
        //=====================================================================
        // DAE 10/3/05: Concern ARCHGM:725
        //=====================================================================

        //=====================================================================
        // This will be loaded in load_grid_values below.  It will contain
        // the ID
        //=====================================================================
        l_multi_form.add( new wds_hidden   ( l_form2, ((String)l_columns.get( 5)) + l_idx,  "")); // 28
    }
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 19: " + l_now.elapsed() + "</h4>");

    if( l_page.parameterExists( "self"))
        l_form2.load_request( request);
    else
        l_form2.load_grid_values( l_load_matrix);
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 20: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // Load the matrix of values...
    //=====================================================================

    if( l_page.isDebug()) l_out.println( "<h4>CP18</h4>");
    l_out.println( "<table class=\"four-to-five-cols-table\"  style=\"height: 125;\" ><tr><td>");
    l_out.println( "<div class=\"four-to-five-cols-box\"  style=\"height: 125;\" >");
    l_multi_form.render_all( l_load_matrix, l_columns.size(), false, true);
    l_out.println( "</div>");
    l_out.println( "</td></tr></table>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 21: " + l_now.elapsed() + "</h4>");

    //=====================================================================
    // A little trick here to HIDE the main form which has no form elements
    //=====================================================================
    //l_out.println( "<style type=\"text/css\">.form-table{visibility: hidden}</style>");

    // Now, make the main submit button.
    if( l_page.isDebug()) l_out.println( "<h4>CP19</h4>");

    if( l_bNotLocked)
    {
      //l_main_form.addButton( "calculate"        ,	"Calculate",         "", "");
        l_main_form.addButton( "save_and_add_more",	"Save",              "", "");
    }
    l_main_form.addButton( "see_summary"      , "See Summary",       "", "");
  //l_main_form.addButton( "see_detail"       , "See Detail",        "", "");
    if( l_bNotLocked)
        l_main_form.addButton( "complete_and_send", "Complete And Send", "", "");

    l_main_form.addButton( "email"             ,	"Email Summary / Exit",              "", "");
    l_main_form.addButton( "exit"             ,	"Exit",              "", "");
  //l_main_form.addButton( "addresses"        ,	"Addresses",         "", "");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 22: " + l_now.elapsed() + "</h4>");

    l_main_form.add( new wds_hidden( l_main_form, wds_form.f_button_field, "submit")); // 29
    l_main_form.add( new wds_hidden( l_main_form, "mode", l_mode));                    // 30
//    l_main_form.setSubmitButtonText( "Click Here to Submit Distribution");

    l_main_form.m_table_class = "form-table-hide";

    if( l_page.isDebug()) l_out.println( "<h4>render_main</h4>");
    l_multi_form.render_main();

    if( l_page.isDebug()) l_out.println( "<h4>CP20</h4>");
    if( l_page.isDebug()) l_out.println( "<h4>Time Checkpoint 23: " + l_now.elapsed() + "</h4>");

    if( l_bLocked)
        l_out.println( "<p>** The status of this Push Order is not <b>Open</b>.  It's information is read only.</p>");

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
    if( l_sp1 != null)
        l_sp1.closeStmt();
    if( l_db != null)
        l_db.close();
}
%>
