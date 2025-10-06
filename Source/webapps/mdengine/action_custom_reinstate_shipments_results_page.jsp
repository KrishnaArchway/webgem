<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >
function processSelectAll( p_form)
{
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

	var l_prefix = 'VSC_';

	for( i=0; i<document.main.length; i++	)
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
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out  = new mde_skinstream (out, " multi_form=\"Y\" ");
mde_custom_page l_db   = null;

String          l_cache_prefix      = "rs_";
String          l_cache_name_stores = "stores";
wds_oracle_sp   l_sp = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================

    wds_xml_parm_page l_page = new wds_xml_parm_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");

	String l_partner_id     = l_page.getParameterString( "PARTNER_ID");
    String l_pkg_profile    = l_page.getParameterString( "PKG_PROFILE");
    String l_start_date     = l_page.getParameterString( "START_DATE");
    if("".equals(l_start_date)) l_start_date = "-null-";
    String l_end_date       = l_page.getParameterString( "END_DATE");
    if("".equals(l_end_date)) l_end_date = "-null-";

    wds_xml_query l_query_stores_doc = l_page.session().getCachedQuery( l_cache_prefix + l_cache_name_stores);
    wds_query     l_query_stores     = l_query_stores_doc.get_wds_query();

    if( l_page.isDebug())
    {
    	l_out.println( "<h4>Display Stores XML</h4>");    l_query_stores_doc.htmlXmlOut( l_out);
    	l_out.println( "<h4>Display Stores Matrix</h4>"); l_query_stores.dump( l_out);
    }
				   			
	String l_message = "";
	if( l_page.parameterExists("MESSAGE") ) 
		l_message = l_page.getParameterString( "MESSAGE");
	else
		l_message = "";
    if( l_page.isDebug()) l_out.println( "<h4>l_message: " + l_message + "</h4>");    
    
    //=============================================================================
    // Screen Title
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");

    String l_screen_title = "";
    if( l_message.equals("") ) l_screen_title = "Reinstate Shipments";
	else                       l_screen_title = "Reinstate Shipments (" + l_message + ")";

    l_out.println( "<div class=\"screen-description\">" + l_screen_title + "</div>");
    
    //=============================================================================
    // Add Breadcrumbs for this page.
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>" + "Add Breadcrumbs for this page" + ":</h3>");

	if( l_page.parameterExists("SPECIFIC") )
	{ 
		int count = l_page.getParameterInt("SPECIFIC");
		for( int i=0;i<count;i++)
			l_page.session().popAdjustList();
	}

    l_page.addCustomPageBreadCrumbs( l_out
                                   , "AOLIS_Results"
                                   , l_screen_title
                                   , "action_custom_reinstate_shipments_results_page.jsp?PARTNER_ID=" + l_partner_id 
                                   );
  
    //=====================================================================
    // Create the form
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");							 

    wds_form l_form = new wds_form ( l_out, "main", "action_custom_reinstate_shipments_results_page_p.jsp");

    //=========================================================================
    // Load the form with values.
    //=========================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Load the form with values</h3>");
    
    l_form.setMoreMainAttrib( "enctype=\"multipart/form-data\"");
    
    l_form.form_header();
    l_form.add( new wds_hidden( l_form , "PARTNER_ID" , l_partner_id ));
    l_form.add( new wds_hidden( l_form , "PKG_PROFILE" , l_pkg_profile ));
    l_form.add( new wds_hidden( l_form , "START_DATE" , l_start_date ));
    l_form.add( new wds_hidden( l_form , "END_DATE" , l_end_date ));
    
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
    if( l_page.isDebug()) l_out.println( "<h3>Create a matrix form</h3>");
    
    //=====================================================================
    // STORED PROCEDURE CALLS:
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>STORED PROCEDURE CALLS:</h4>");    
    
    Vector l_columns = new Vector();

    l_columns.add( "VS_"   ); // 0	STORE
    l_columns.add( "VDF_"  ); // 1	DATE_FROM 
    l_columns.add( "VDT_"  ); // 2	DATE_TO   
    l_columns.add( "VJN_"  ); // 3	JOB_NUMBER
    l_columns.add( "VAPF_" ); // 4	ALL_PROFILE_FLAG
    l_columns.add( "VPII_" ); // 5	PROFILE_INACTIVE_ID
    l_columns.add( "VP_"   ); // 6	PROFILE
    l_columns.add( "VIS_"  ); // 7	INACTIVE_STAUTS
    l_columns.add( "VPS_"  ); // 8	PROFILE_STATUS
    l_columns.add( "VSII_" ); // 9	SHIP_INACTIVE_ID
    
    //=====================================================================
    // Create the matrix
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Create the matrix</h4>");    

    //=====================================================================
    // Iterate matrix query results in 
    //=====================================================================
    if( l_page.isDebug()) l_out.println( "<h4>Iterate matrix query results in</h4>");    

	Vector l_vector_checkbox         = new Vector();
	Vector l_vector_store            = new Vector();
	Vector l_vector_date_from        = new Vector();
	Vector l_vector_date_to          = new Vector();
	Vector l_vector_job_number       = new Vector();
	Vector l_vector_profiles         = new Vector();
	Vector l_vector_profiles_link    = new Vector();
	Vector l_vector_exceptions       = new Vector();
	Vector l_vector_ship_inactive_id = new Vector();
	Vector l_vector_date_range       = new Vector();

    wds_query l_matrix_query = null;
    boolean l_exception_row = false;
	int l_idx = 0;
	String l_last_ship_inactive_id = "";
	int row_index = 0;
	boolean l_done = false;
	int l_data_index = 0;
	int l_data_count = 0;
    int l_stores_count = l_query_stores.num_rows();

   	if( l_page.isDebug()) l_out.println( "<h2>l_stores_count: " + l_stores_count + "</h3>");

    int l_block_max   = 500; // The maximum number of stores to process per block
	int l_block_start = 0;   // The start of the next blok to use
	while( !l_done )
    {								
		if( l_block_start >= l_stores_count ) l_done = true;
		else
		{
		    int l_end = l_block_start + l_block_max;
			if( l_end > l_stores_count )
				l_end = l_stores_count;

			if( l_page.isDebug()) l_out.println( "<h2>temp_query: " + l_block_start + " - " + l_end + "</h3>");
			wds_query l_temp_query = new wds_query( l_query_stores, l_block_start, l_end );
    	    if( l_page.isDebug())
    	    { 
    	    	l_out.println( "<h4>Display Temp Query</h4>"); 
    	    	l_temp_query.dump( l_out);
			}

			l_block_start = l_end;
			l_data_index = 0;
			l_data_count = l_temp_query.num_rows();
			if( l_page.isDebug()) l_out.println( "<h2>l_data_count: " + l_data_count + "</h3>");

            if( l_page.isDebug()) l_out.println( "<h2>l_temp_query: " + l_temp_query + "</h3>");
            if( l_page.isDebug()) l_out.println( "<h2>l_pkg_profile: " + l_pkg_profile + "</h3>");
            if( l_page.isDebug()) l_out.println( "<h2>l_start_date: " + l_start_date + "</h3>");
            if( l_page.isDebug()) l_out.println( "<h2>l_end_date: " + l_end_date + "</h3>");

    		l_sp = new wds_oracle_sp( l_db.get_base_connection()
        		                   , "frmAOLInactiveShipment.load_matrix_rows"
        	    		           , 7
        	            	      	 + l_temp_query.num_cols()
        	                       );
    		
			                 l_sp.setString( l_partner_id ); // 1
			                 l_sp.setMatrix( l_temp_query ); // x
                             l_sp.setString( l_pkg_profile );// 2
                             l_sp.setString( l_start_date ); // 3
                             l_sp.setString( l_end_date );   // 4
			                 l_sp.setOutCursor();			 // 5
			int l_iIdxCode = l_sp.setOutInt();				 // 6
			int l_iIdxMsg  = l_sp.setOutString();			 // 7
			
            l_sp.execute();
			
			int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                                            
			String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg ); 
      		
			if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
			
			l_matrix_query = l_sp.getQuery();
			
    		if( l_page.isDebug()) l_out.println( "<h2>Matrix Returned as</h2>");    
			if( l_page.isDebug()) l_matrix_query.dump( l_out);
			if( l_columns.size() != l_matrix_query.num_cols())
        		throw new wds_form_exception ("**UNEXPECTED: action_custom_reinstate_shipments_results_page.jsp: Matrix returns more columns then columns defined");

			l_data_index = 0;
			l_data_count = l_matrix_query.num_rows();
			if( l_data_count == 0 ) l_done = true;
            l_sp.closeStmt();
		}

		if( !l_done )
		{
			int l_data_row = 0;
            int l_data_row_count = l_matrix_query.num_rows();
            while( l_data_row < l_data_row_count )
            {	
	    		String l_name_store_checked    = "VSC_"                      + row_index;
				String l_name_store            = ((String)l_columns.get( 0)) + row_index;
				String l_name_date_from        = ((String)l_columns.get( 1)) + row_index;
				String l_name_date_to          = ((String)l_columns.get( 2)) + row_index;
				String l_name_job_number       = ((String)l_columns.get( 3)) + row_index;
				String l_name_profiles         = ((String)l_columns.get( 4)) + row_index;
				String l_name_profiles_link    = ((String)l_columns.get( 5)) + row_index;
				String l_name_exceptions       = ((String)l_columns.get( 6)) + row_index;
				String l_name_ship_inactive_id = "VSII_"                     + row_index;
				String l_name_profile_id       = "VPI_"                      + row_index;
				String l_name_date_range       = "VDR_"                      + row_index;
	    		row_index++;
				
				String l_value_store            = l_matrix_query.col( l_data_row, 0).getString();
				String l_value_date_from        = l_matrix_query.col( l_data_row, 1).getString();
				String l_value_date_to          = l_matrix_query.col( l_data_row, 2).getString();
				String l_value_job_number       = l_matrix_query.col( l_data_row, 3).getString();
				String l_value_profiles         = l_matrix_query.col( l_data_row, 4).getString();
			    String l_value_ship_inactive_id = l_matrix_query.col( l_data_row, 9).getString();
				String l_value_profiles_link    = l_matrix_query.col( l_data_row, 5).getString();
				String l_value_exceptions       = "";
				String l_value_profile_id       = l_matrix_query.col( l_data_row, 5).getString();
            	String l_value_date_range       = l_value_date_from + " - " + l_value_date_to;
        
          		int l_data_row_next = l_data_row + 1;
                if( l_value_profiles.equals("Y") )
                {
				    l_value_exceptions       = "<span class=\"tableContainerException\"><table ><tr><td nowrap>" + l_matrix_query.col( l_data_row, 6).getString() + "</td></tr>";
        			while( l_data_row_next < l_data_row_count && l_value_ship_inactive_id.equals( l_matrix_query.col( l_data_row_next, 9).getString() ))
                	{
                		l_value_exceptions += "<tr><td nowrap>" + l_matrix_query.col( l_data_row_next, 6).getString() + "</td></tr>";
                    	l_data_row_next++;
	                }
    	            l_value_exceptions += "</table></span>";
                }
                	
        		String l_specific_link = "<a href=\"action_custom_reinstate_shipments_specific_page.jsp?STORE="               + l_value_store      
        		                                                                                       + "&DATE_RANGE="       + l_value_date_range 
        		                                                                                       + "&JOB_NUMBER="       + l_value_job_number
        		                                                                                       + "&PARTNER_ID="       + l_partner_id
        		                                                                                       + "&SHIP_INACTIVE_ID=" + l_value_ship_inactive_id
        		                                                                                       + "\">Reinstate Specific</a>";
			
        		if( l_value_profiles.equals("Y") )
        		{
        			l_value_profiles      = "ALL";
       				l_value_profiles_link = l_specific_link;
        		}
        		else 
        		{
        			l_value_profiles      = l_matrix_query.col( l_data_row, 6).getString();
        			l_value_profiles_link = "";
        		}
                l_data_row = l_data_row_next;
			
        		if( l_value_date_range.equals(" - ") )
				 	l_value_date_range = "";
				
    			wds_element l_e_checkbox         = null;  
    			wds_element l_e_store            = null; 
				wds_element l_e_date_range       = null;
				wds_element l_e_job_number       = null;
				wds_element l_e_profiles         = null;
				wds_element l_e_profiles_link    = null;
				wds_element l_e_exceptions       = null;
				wds_element l_e_ship_inactive_id = null;
				wds_element l_e_profile_id       = null;
									
    			l_e_checkbox         = new wds_checkbox  ( l_form, false, "check"     , l_name_store_checked    , ""                       , false    ); 
    			l_e_store            = new wds_text      ( l_form, true , "Store"     , l_name_store            , l_value_store            , false, 20);
				l_e_date_range       = new wds_text      ( l_form, true , "Date Range", l_name_date_range       , l_value_date_range       , false, 20);
				l_e_job_number       = new wds_text      ( l_form, true , "Job Number", l_name_job_number       , l_value_job_number       , false, 10);
				l_e_profiles         = new wds_text      ( l_form, true , "Profiles"  , l_name_profiles         , l_value_profiles         , false, 20);
				l_e_profiles_link    = new wds_text      ( l_form, true , "Link"      , l_name_profiles_link    , l_value_profiles_link    , false, 20);
				l_e_exceptions       = new wds_text      ( l_form, true , "Exceptions", l_name_exceptions       , l_value_exceptions       , false, 20);
				l_e_ship_inactive_id = new wds_hidden    ( l_form                     , l_name_ship_inactive_id , l_value_ship_inactive_id            );
				l_e_profile_id       = new wds_hidden    ( l_form                     , l_name_profile_id       , l_value_profile_id                  );
				
				l_vector_checkbox.add        ( (Object)l_e_checkbox         );
				l_vector_store.add           ( (Object)l_e_store            );
				l_vector_date_range.add      ( (Object)l_e_date_range       );		 
				l_vector_job_number.add      ( (Object)l_e_job_number       );
				l_vector_profiles.add        ( (Object)l_e_profiles         );
			    l_vector_profiles_link.add   ( (Object)l_value_profiles_link);
				l_vector_exceptions.add      ( (Object)l_e_exceptions       );
				l_vector_ship_inactive_id.add( (Object)l_e_ship_inactive_id );
				
				l_form.add( l_e_checkbox         );	// 1
				l_form.add( l_e_store            );	// 2
				l_form.add( l_e_date_range       );	// 3
				l_form.add( l_e_job_number       );	// 4
				l_form.add( l_e_profiles         );	// 5
				l_form.add( l_e_profiles_link    );	// 6
				l_form.add( l_e_exceptions       );	// 7
				l_form.add( l_e_ship_inactive_id );	// 8
				l_form.add( l_e_profile_id       );	// 9
			}
		}
	}
    
    //=====================================================================        
    // Load the matrix of values...
    //=====================================================================        
    if( l_page.isDebug()) l_out.println( "<h4>Load the matrix of values...</h4>");    

    int l_height_max          = 525;
	int l_height_pics_per_row = 25;

	int l_height = (row_index + 3) * l_height_pics_per_row;	//
	if( l_height > l_height_max ) l_height = l_height_max;	//
	int l_height_bottom = l_height - 2 * l_height_pics_per_row;	//

    l_out.println( "<div style=\"height: " + l_height + ";\"  class=\"tableContainerFixed\" id=\"data\" >" );
    	l_out.println( "<table cellspacing=\"0\">");
    		l_out.println( "<thead>");
    		l_out.println( "<tr>");

    			l_out.println( "<td nowrap width=\" 16\" > </td>");
    			l_out.println( "<td nowrap width=\" 60\" >Store</td>");
    			l_out.println( "<td nowrap width=\"140\" >Date Range</td>");
    			l_out.println( "<td nowrap width=\" 80\" >Job Number</td>");
    			l_out.println( "<td nowrap width=\"250\" >Profiles</td>");
    			l_out.println( "<td nowrap width=\"120\" >  </td>");
    			l_out.println( "<td nowrap width=\"210\" >Exceptions</td>");
											   //  830
    		l_out.println( "</tr>");				 
    		l_out.println( "</thead>");

			l_out.println( "<tbody height=\"" + l_height_bottom + "\" >");

    		for( int l_row = 0; l_row < row_index; ++l_row)
    		{
    		    l_out.println( "<tr>");
			
    		    	l_out.println( "<td nowrap width=\"16 \" >");	((wds_element)l_vector_checkbox.get        ( l_row)).render(); l_out.println( "</td>");
    		    	l_out.println( "<td nowrap width=\"60 \" >");	((wds_element)l_vector_store.get           ( l_row)).render(); l_out.println( "</td>");
    		    	l_out.println( "<td nowrap width=\"140\" >");	((wds_element)l_vector_date_range.get      ( l_row)).render(); l_out.println( "</td>");
    		    	l_out.println( "<td nowrap width=\"80 \" >");	((wds_element)l_vector_job_number.get      ( l_row)).render(); l_out.println( "</td>");
    		    	l_out.println( "<td nowrap width=\"250\" >");	((wds_element)l_vector_profiles.get        ( l_row)).render(); l_out.println( "</td>");
    		    	l_out.println( "<td nowrap width=\"120\" >"                          + (String)l_vector_profiles_link.get( l_row) +           "</td>");
    		    	l_out.println( "<td nowrap width=\"210\" >");	((wds_element)l_vector_exceptions.get      ( l_row)).render(); l_out.println( "</td>");

    		    l_out.println( "</tr>");
    		}
    		l_out.println( "</tbody>");
    	l_out.println( "</table>");
    l_out.println( "</div>");

    //=====================================================================
    // Add the Buttons
    //=====================================================================
	if( l_page.isDebug()) l_out.println( "<h3>Add the Buttons</h3>" );

    l_form.addButton( "reinstate_all_selected", "Reinstate All Selected","", "");
    l_form.addButton( "SelectAll"             , "Select All"            ,"", "", "processSelectAll( document.main );");
    l_form.addButton( "back"                  , "Back"                  ,"", "", "history.go( -2);");
  
    l_form.form_footer();
    l_form.client_js();
    l_form.post_form();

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
