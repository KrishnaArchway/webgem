<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*																		  
,java.util.*
,java.io.*" %>
<script >
function moremainChecks( p_form)
{
    var l_err = '';    
    return l_err;
}
</script>
<%
//=============================================================================
// For this next phase of development, this page will need two query parameters
// for testing it:
//
// 1) BUSINESS_PARTNER_ID - This is the ID value that we are loading into the page.
//
// 2) MODE - This is in opation parameter that is defaulted below if not set
//           in the query parameter.  It values are in the set ( 'new',
//           'edit'}.
//
// All query parmaters and values are case sensitive.
//=============================================================================
String l_client              = "1";    // GM client is always 1
String l_mode                = "edit"; // default mode to edit for testing
String l_business_partner_id = "";     // 

String l_pres_id = "600";
String l_aid     = "954";
String l_scrn_id = "539";

wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================
    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Screen Title" + ":</h3>");

    l_out.println( "<div class=\"screen-description\">Business Partner Maintenance Screen</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");
    
    l_page.addCustomPageBreadCrumbs( l_out, "GMBPUS");
    
    //=========================================================================
    // Page Body goes here.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Page Body goes here</h3>");

    wds_form l_form = new wds_form ( l_out, "main", "action_update_response.jsp?I=" + request.getParameter( "I") + "&PRES_ID=" + l_pres_id + "&AID=" + l_aid + "&SCRN_ID=" + l_scrn_id );

    //=====================================================================
    // Check on BUSINESS_PARTNER_ID and MODE
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Check on BUSINESS_PARTNER_ID and MODE" + "</h3>");
    
    if( l_page.parameterExists( "BUSINESS_PARTNER_ID"))
        l_business_partner_id = l_page.getParameterString( "BUSINESS_PARTNER_ID");  
        
    if( l_business_partner_id == "" )
        l_mode = "new";    
    
    if( l_page.parameterExists( "MODE"))
        l_mode = l_page.getParameterString( "MODE");
        
    if( l_page.isDebug()) l_out.println( "<h3>" + "Check on BUSINESS_PARTNER_ID and MODE" + " l_mode = "                + l_mode                + "</h3>");
    if( l_page.isDebug()) l_out.println( "<h3>" + "Check on BUSINESS_PARTNER_ID and MODE" + " l_business_partner_id = " + l_business_partner_id + "</h3>");

    //=====================================================================
    // Call Form_Load
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Call Load_Form" + "</h3>");
    
    wds_query l_load_form = wds_oracle_sp.get_cursor_2( l_db.get_base_connection(), "frmBPMaintenancePage.load_form", l_business_partner_id, l_mode);
    if( l_page.isDebug()) l_load_form.dump( l_out);
    if( l_load_form.num_rows() > 1)
        throw new wds_form_exception ("**UNEXPECTED: frmBPMaintenance.load_form returns more then one row.");
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Set Input Parameters" + "</h3>");
    
    boolean l_bMakeReadOnly = true;
    String  l_I = request.getParameter( "I" );
    if( l_I != null )
    {
        wds_hash l_pks = new wds_hash ( l_I );
        if( l_page.isDebug()) l_pks.dump( l_out);
    
        //=========================================================================
        // DAE ARCHWG:742
        //=========================================================================
        int l_IsManualAddition = l_db.db().selectValueInt( "select count(*) "
                                                         + "from business_partner "
                                                         + "where business_partner_id = " + l_pks.get( "BUSINESS_PARTNER_ID") + " "
                                                         + "and data_source = 'MANUAL ADDITION'");
                                               
        if( l_page.isDebug()) l_out.println( "<h3>" + "BUSINESS_PARTNER_ID = " + l_pks.get( "BUSINESS_PARTNER_ID") + "</h3>");
        if( l_page.isDebug()) l_out.println( "<h3>" + "l_IsMA_Dash_Record  = " + l_IsManualAddition                + "</h3>");
                                               
        if( l_IsManualAddition == 1)
            l_bMakeReadOnly = false;
    }
    else
        l_bMakeReadOnly = false;

    //=========================================================================
    // Vectors
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Vectors</h3>");
                                                                                                                                                  
    Vector l_status_lov               = wds_oracle_sp.get_dd_1( l_db.get_base_connection(),"frmGMBPDetailMaint.bp_status_lov"               ,""); // select a.GEM_LOOKUP_CODE, a.GEM_LOOKUP_CODE_DESCRIPTION from LOOKUP_CODES a where 1=1 and a.GEM_TABLE_NAME = 'BUSINESS_PARTNER' and GEM_COLUMN_NAME = 'STATUS' and a.GEM_LOOKUP_CODE <> 'D'  order by GEM_LOOKUP_CODE_DESCRIPTION 
    Vector l_type_lov                 = wds_oracle_sp.get_dd_1( l_db.get_base_connection(),"frmGMBPDetailMaint.bp_business_partner_type_lov",""); // select a.BUSINESS_PARTNER_TYPE, a.DESCRIPTION from BUSINESS_PARTNER_TYPE a where 1=1 and a.business_partner_type in (select business_partner_type from client_bpart_types where client = '1') order by DESCRIPTION
    Vector l_country_lov              = wds_oracle_sp.get_dd_0( l_db.get_base_connection(),"GM_WG_COMMON_LOV_PKG.cCOUNTRY"                     ); // exec GM_WG_COMMON_LOV_PKG.cCountry( :o_out_cur, :o_out_int2, :o_out_varchar3
    Vector l_region_lov               = wds_oracle_sp.get_dd_1( l_db.get_base_connection(),"frmGMBPDetailMaint.bp_region_lov"               ,""); // select a.GEM_LOOKUP_CODE, a.GEM_LOOKUP_CODE_DESCRIPTION from LOOKUP_CODES a where 1=1 and a.GEM_TABLE_NAME = 'BP_DIVISION_MARKETING_ORGS' AND a.GEM_COLUMN_NAME = 'MO_CODE' AND gem_lookup_code_status = 'A' order by GEM_LOOKUP_CODE_DESCRIPTION
    Vector l_commercial_residence_lov = wds_oracle_sp.get_dd_1( l_db.get_base_connection(),"frmGMBPDetailMaint.bp_commercial_residence_lov" ,""); // select a.GEM_LOOKUP_CODE, a.GEM_LOOKUP_CODE_DESCRIPTION from LOOKUP_CODES a where 1=1 and a.OBSOLETE_DATE IS NULL and a.GEM_TABLE_NAME = 'BUSINESS_PARTNER' and a.GEM_COLUMN_NAME = 'COMMERCIAL_RESIDENTIAL_FLAG' order by GEM_LOOKUP_CODE_DESCRIPTION
    Vector l_employee_job_code_lov    = wds_oracle_sp.get_dd_1( l_db.get_base_connection(),"frmGMBPDetailMaint.bp_employee_job_code_lov"    ,""); // select a.GEM_LOOKUP_CODE, a.GEM_LOOKUP_CODE_DESCRIPTION from LOOKUP_CODES a where 1=1 and a.GEM_TABLE_NAME = 'BUSINESS_PARTNER' and GEM_COLUMN_NAME = 'JOB_CODE_SYMBOL' order by GEM_LOOKUP_CODE_DESCRIPTION 

    if( l_page.isDebug())
    {
        l_page.dump( l_out, "l_status_lov",               l_status_lov );
        l_page.dump( l_out, "l_type_lov",                 l_type_lov   );
        l_page.dump( l_out, "l_country_lov",              l_country_lov);
        l_page.dump( l_out, "l_region_lov",               l_region_lov );
        l_page.dump( l_out, "l_commercial_residence_lov", l_commercial_residence_lov );
        l_page.dump( l_out, "l_employee_job_code_lov",    l_employee_job_code_lov );
    }

    //=====================================================================        
    // Create the form .
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");

	String l_onChange = "onChange=\"dalert('x1'); document.pstmain.action = "
  					  + "'action_custom_bp_maintenance_page.jsp?self=Y'; dalert('x2');"
  					  + "processmain(this.form, false); dalert('x3');\""
					  ;
    if( l_page.isDebug()) l_out.println( "<h3>Create the form 1</h3>");
    
    String l_current_country = ( (    (l_page.parameterExists ( "dispchg" ) )
                                   || (!l_page.parameterExists( "self"    ) ) )
                               ? l_load_form.col( 0,30 ).getString()
                               : l_page.getParameterString( "K_0_BILL_TO_COUNTRY" )
                               );
    if( l_page.isDebug()) l_out.println( "<h3>Create the form 2</h3>");
    
    boolean country_is_USA = (l_current_country != null) && (l_current_country.equals( "USA") ) ? true : false;                                   
    if( country_is_USA )
        { if( l_page.isDebug()) l_out.println( "<h3>Country is USA</h3>"); }
    else
        { if( l_page.isDebug()) l_out.println( "<h3>Country is not USA</h3>"); }
                                          
    String l_current_zip = ( (    (l_page.parameterExists( "dispchg"))
                               || (!l_page.parameterExists( "self"  )))
                           ? l_load_form.col( 0,31 ).getString()
                           : l_page.getParameterString( "K_0_BILL_TO_ZIP" )
                           );

    Vector l_states = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                          , ( country_is_USA
                                            ? "GM_WG_COMMON_LOV_PKG.cSTATE_ZIP"
                                            : "GM_WG_COMMON_LOV_PKG.cSTATE_COUNTRY"
                                            )
                                          , ( country_is_USA
                                            ? l_current_zip
                                            : l_current_country
                                            )
                                          );
                                          
    if( l_page.isDebug()) l_out.println( "<h4>l_current_country: "
                                       + l_current_country
                                       + "l_current_zip: "
                                       + l_current_zip
                                       + "</h4>");

    if( l_page.isDebug()) l_out.println( "<h3>Create the form -- Start add form elements</h3>");
/* c1  */ l_form.add(       new wds_text      ( l_form, true,  "Business Partner",       "K_0_BUSINESS_PARTNER",            "",                true,  10, 10));
/* c2  */ l_form.add(       new wds_sel_query ( l_form, false, "Status",                 "K_0_STATUS",                      "",                true,  l_status_lov));
/* c3  */ l_form.add(       new wds_date      ( l_form, true,  "Date Status Changed",    "K_0_STATUS_CHANGED_DATE",         "",                false ));

//-- Added by Vikrant for Cadillac Calenders: Allow Types Drop Down on Manual Insert to user Role of Analyst and above
if(l_mode.equalsIgnoreCase("new")){
	if(l_page.session().getValue( "IS_INV_ANALYST").equalsIgnoreCase("Y")){
		l_type_lov = new Vector();
		l_type_lov.add( new wds_ro_pair("NE","Non-Employee"));
		l_type_lov.add( new wds_ro_pair("S","Supplier"));
		l_type_lov.add( new wds_ro_pair("DV","Dropship Vendor"));
		l_type_lov.add( new wds_ro_pair("CN","Consumer"));
		l_type_lov.add( new wds_ro_pair("I","Internal"));
	}else {
		l_type_lov = new Vector();
		l_type_lov.add( new wds_ro_pair("NE","Non-Employee"));
	}
	
	/* c4  */ l_form.add(       new wds_sel_query ( l_form, false,  "Type",                   "K_0_BUSINESS_PARTNER_TYPE",       "",                true,  l_type_lov));
}else{
	/* c4 */  l_form.add(       new wds_sel_query ( l_form, true,  "Type",                   "K_0_BUSINESS_PARTNER_TYPE",       "",                true,  l_type_lov));
}
/* c5  */ l_form.add(       new wds_text      ( l_form, false, "Company",                "K_0_COMPANY",                     "",                false, 40, 40));
/* c6  */ l_form.add(       new wds_text      ( l_form, true,  "Primary Name",           "K_0_PRIMARY_NAME",                "   ",             true,  40, 70));
/* c7  */ l_form.add(       new wds_text      ( l_form, false, "Salutation",             "K_0_SALUTATION",                  "",                false, 4,  4 ));
/* c8  */ l_form.add(       new wds_text      ( l_form, false, "First Name",             "K_0_FIRST_NAME",                  "",                false, 20, 20));
/* c9  */ l_form.add(       new wds_text      ( l_form, false, "Middle Initial",         "K_0_MIDDLE_INITIAL",              "",                false, 1,  1 ));
/* c10 */ l_form.add(       new wds_text      ( l_form, false, "Last Name",              "K_0_LAST_NAME",                   "",                false, 40, 40));
/* c11 */ l_form.add(       new wds_text      ( l_form, false, "Suffix",                 "K_0_SUFFIX",                      "",                false, 10, 10));
/* c12 */ l_form.add(       new wds_text      ( l_form, false, "Nick Name",              "K_0_NICK_NAME",                   "",                false, 20, 20));
/* c13 */ l_form.add(       new wds_text      ( l_form, true,  "Secondary Name",         "K_0_SECOND_NAME",                 "   ",             true,  40, 70));
/* c14 */ l_form.add(       new wds_text      ( l_form, false, "Salutation",             "K_0_SALUTATION2",                 "",                false, 4,  4 ));
/* c15 */ l_form.add(       new wds_text      ( l_form, false, "First Name",             "K_0_FIRST_NAME2",                 "",                false, 40, 40));
/* c16 */ l_form.add(       new wds_text      ( l_form, false, "Middle Initial",         "K_0_MIDDLE_INITIAL2",             "",                false, 1,  1 ));
/* c17 */ l_form.add(       new wds_text      ( l_form, false, "Last Name",              "K_0_LAST_NAME2",                  "",                false, 40, 40));
/* c18 */ l_form.add(       new wds_text      ( l_form, false, "Suffix",                 "K_0_SUFFIX2",                     "",                false, 10, 10));
/* c19 */ l_form.add(       new wds_text      ( l_form, false, "Nick Name",              "K_0_NICK_NAME2",                  "",                false, 20, 20));
/* c20 */ l_form.add(       new wds_text      ( l_form, true,  "Tertiary Name",          "K_0_THIRD_NAME",                  "   ",             true,  40, 70));
/* c21 */ l_form.add(       new wds_text      ( l_form, false, "Salutation",             "K_0_SALUTATION3",                 "",                false, 4,  4 ));
/* c22 */ l_form.add(       new wds_text      ( l_form, false, "First Name",             "K_0_FIRST_NAME3",                 "",                false, 40, 40));
/* c23 */ l_form.add(       new wds_text      ( l_form, false, "Middle Initial",         "K_0_MIDDLE_INITIAL3",             "",                false, 1,  1 ));
/* c24 */ l_form.add(       new wds_text      ( l_form, false, "Last Name",              "K_0_LAST_NAME3",                  "",                false, 40, 40));
/* c25 */ l_form.add(       new wds_text      ( l_form, false, "Suffix",                 "K_0_SUFFIX3",                     "",                false, 10, 10));
/* c26 */ l_form.add(       new wds_text      ( l_form, false, "Nick Name",              "K_0_NICK_NAME3",                  "",                false, 20, 20));
/* c27 */ l_form.add(       new wds_text      ( l_form, true,  "Ship-to Address",        "K_0_SHIP_TO_ADDRESS",             " ",               true,  40, 70));
/* c28 */ l_form.add(       new wds_text      ( l_form, false, "Address1",               "K_0_BILL_TO_ADDRESS1",            "",                true,  40, 40));
/* c29 */ l_form.add(       new wds_text      ( l_form, false, "Address2",               "K_0_BILL_TO_ADDRESS2",            "",                false, 40, 40));
/* c30 */ l_form.add(       new wds_text      ( l_form, false, "Address3",               "K_0_BILL_TO_ADDRESS3",            "",                false, 40, 40));

          wds_element l_e = null;
/* c31 */ l_form.add( l_e = new wds_sel_query ( l_form, false, "Country",                "K_0_BILL_TO_COUNTRY",             "",                true,  l_country_lov));
          l_e.setMoreAttrib( l_onChange);
    
          if( country_is_USA )
          {
/* c32 */ l_form.add( l_e = new wds_text      ( l_form, false, "Zip",                    "K_0_BILL_TO_ZIP",                 "",                true , 10, 10));
          if( country_is_USA ) l_e.setMoreAttrib( l_onChange);
              Vector l_cities = wds_oracle_sp.get_dd_1( l_db.get_base_connection()
                                                    , "GM_WG_COMMON_LOV_PKG.cCITY_ZIP"
                                                    , l_current_zip
                                                    );
/* c33 */ l_form.add(       new wds_sel_query ( l_form, false, "City",                   "K_0_BILL_TO_City",                "",                true, l_cities)); 
/* c34 */ l_form.add(       new wds_sel_query ( l_form, false, "State / Province",       "K_0_BILL_TO_STATE_PROVINCE",      "",                true, l_states ));
          }
          else
          {
/* c32 */ l_form.add( l_e = new wds_text      ( l_form, false, "Zip",                    "K_0_BILL_TO_ZIP",                 "",                false, 10, 10));
/* c33 */ l_form.add(       new wds_text      ( l_form, false, "City",                   "K_0_BILL_TO_CITY",                "",                false, 16, 40));   
/* c34 */ l_form.add(       new wds_sel_query ( l_form, false, "State / Province",       "K_0_BILL_TO_STATE_PROVINCE",      "",                false, l_states ));
          }
/* c35 */ l_form.add(       new wds_radio     ( l_form, false, "Commercial Residential", "K_0_COMMERCIAL_RESIDENTIAL_FLAG", "C",               true,  l_commercial_residence_lov, false));
/* c36 */ l_form.add(       new wds_sel_query ( l_form, true,  "Region",                 "K_0_MO_CODE",                     "",                false, l_region_lov));
/* c37 */ l_form.add(       new wds_text      ( l_form, true,  "District / Territory",   "K_0_DISTRICT_AREA_TERRITORY",     "",                false, 25, 25));
/* c38 */ l_form.add(       new wds_text      ( l_form, true,  "Zone",                   "K_0_ZONE",                        "",                false, 25, 25));
/* c39 */ l_form.add(       new wds_text      ( l_form, false, "Day Phone",              "K_0_BILL_TO_DAY_PHONE_NUMBER",    "",                false, 20, 20));
/* c40 */ l_form.add(       new wds_text      ( l_form, false, "Fax Number",             "K_0_BILL_TO_FAX_NUMBER",          "",                false, 20, 20));
/* c41 */ l_form.add(       new wds_text      ( l_form, false, "Cell Phone",             "K_0_BILL_TO_NIGHT_PHONE_NUMBER",  "",                false, 20, 20));
/* c42 */ l_form.add(       new wds_text      ( l_form, false, "Service Phone",          "K_0_SERVICE_PHONE_NUMBER",        "",                false, 20, 20));
/* c43 */ l_form.add(       new wds_text      ( l_form, false, "Service Fax Number",     "K_0_SERVICE_FAX_NUMBER",          "",                false, 20, 20));
/* c44 */ l_form.add(       new wds_email_addr( l_form, false, "E Mail Address",         "K_0_BILL_TO_E_MAIL",              "",                false, 40, 60));
/* c45 */ l_form.add(       new wds_text      ( l_form, true,  "Source of Address",      "K_0_DATA_SOURCE",                 "Manual Addition", false, 30, 30));
/* c46 */ l_form.add(       new wds_sel_query ( l_form, false, "Employee Job Code",      "K_0_JOB_CODE_SYMBOL",             "",                false, l_employee_job_code_lov));
/* c47 */ l_form.add(       new wds_date      ( l_form, true,  "Record Creation Date",   "K_0_RECORD_CREATION_DATE",        "",                true ));
/* c48 */ l_form.add(       new wds_date      ( l_form, true,  "Last Updated Date",      "K_0_DATE_WHEN_ADDED_OR_CHANGED",  "",                true ));
/* c49 */ l_form.add(       new wds_text      ( l_form, true,  "Last Updated By",        "K_0_USER_ID",                     "",                true,  30, 30));

    if( l_bMakeReadOnly)
    {
        if( l_page.isDebug()) l_out.println( "<h4>THIS PAGE IS READ ONLY</h4>");
        l_form.set_read_only();
    }

    //=====================================================================        
    // Load the form
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>Load the form</h3>");

    if( l_page.parameterExists( "self"))
     	l_form.load_request( request);
    else
        l_form.load_values( l_load_form);

    //=====================================================================        
    // Add Hidden Fields
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h3>Add Hidden Fields</h3>");
    
    l_form.add( new wds_hidden( l_form, "K_0_CLIENT"             , l_client             ));
    l_form.add( new wds_hidden( l_form, "K_0_BUSINESS_PARTNER_ID", l_business_partner_id));
    l_form.add( new wds_hidden( l_form, "BUSINESS_PARTNER_ID"    , l_business_partner_id));

    //=====================================================================
    // Buttons
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Buttons</h3>");
    
    if( !l_bMakeReadOnly ) l_form.addButton( "reset" , "Reset", "", "");
                           l_form.addButton( "back"  , "Back",  "", "", "history.go(-1);" );
    if( !l_bMakeReadOnly ) l_form.addButton( "save"  , "Save",  "", "");
    
    //=========================================================================
    // Close the page up
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Close the page up</h3>");
        
    l_form.render_all();
    //l_out.println( "</td></tr></table>");
    //l_form.m_table_class = "form-table-hide";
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






