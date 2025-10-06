<!--<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">-->
<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >

function sendElement( p_from
                    , p_to
                    )
{
    var l_form = opener.document.f2;
    var v_from = document.pstf2[ p_from ].value;
    var l_elem = l_form == null ? null : opener.document.f2.elements[p_to];	    
    if( (l_form != null) && (l_elem != null) )
    {
        l_elem.focus();
        l_elem.value = v_from;
        
        if( typeof(opener['elementf2Checks']) != 'undefined' ? typeof(opener['elementf2Checks']) == 'object' : false)
        {
            opener.elementf2Checks( l_elem);
        }
	}
}     

function sendValue( p_from
                  , p_to
                  )
{
    var l_form = opener.document.f2;
    var l_elem = l_form == null ? null : opener.document.f2.elements[p_to];	    
    if( (l_elem != null) )
    {
        l_elem.focus();
        l_elem.value = p_from;
	}
}     

function receiveValue( p_from
                     , p_to
                     )
{
    document.pstf2[ p_to ].value = opener.document.f2[ p_from ].value;
}                  

function selectedValue( p_suffix
                      , p_row
                      )
{
	try { sendElement( 'VFULL_OR_PARTIAL_SKU_' + p_row , 'VSKU'         + p_suffix); } catch (e){}
	try { sendElement( 'VITEM_DESCRIPTION_'    + p_row , 'VDESCRIPTION' + p_suffix); } catch (e){}
	try { sendElement( 'VU_OF_M_'              + p_row , 'VUOFM'        + p_suffix); } catch (e){}
	try { sendElement( 'VU_OF_M_QTY_'          + p_row , 'VUOFM_QTY'    + p_suffix); } catch (e){}
	try { sendElement( 'VUNIT_COST_'           + p_row , 'VUNIT_COST'   + p_suffix); } catch (e){}

    window.close();
}

function test()
{
    dalert( 'test' );
}

</script>
<%
//=================================================================================   
// WebGEM Purchase Order Maintenance Item Search Screen
//
//                                                                    Bob Lindemann
//=================================================================================
wds_xml_properties.initialize( getServletConfig());
mde_skinstream  l_out = new mde_skinstream (out, " multi_form=\"Y\" hide_branding=\"Y\" ");
mde_custom_page l_db  = null;
wds_oracle_sp   l_sp  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================	 
    wds_xml_page l_page = new wds_xml_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    //=============================================================================
    // Set input parameters
    //=============================================================================
    if( l_page.isDebug()) l_out.println( "<h3>Set Input Parameters</h3>");
    
    String l_p_fldname             = (l_page.parameterExists( "FLDNAME"             )) ? l_page.getParameterString( "FLDNAME"             ) : "" ;
    String l_p_client              = (l_page.parameterExists( "CLIENT"              )) ? l_page.getParameterString( "CLIENT"              ) : "" ;
    String l_p_item_description    = (l_page.parameterExists( "ITEM_DESCRIPTION"    )) ? l_page.getParameterString( "ITEM_DESCRIPTION"    ) : "" ;
    String l_p_full_or_partial_sku = (l_page.parameterExists( "FULL_OR_PARTIAL_SKU" )) ? l_page.getParameterString( "FULL_OR_PARTIAL_SKU" ) : "" ;
    String l_p_type                = (l_page.parameterExists( "TYPE"                )) ? l_page.getParameterString( "TYPE"                ) : "" ;
    String l_p_sku                 = (l_page.parameterExists( "SKU"                 )) ? l_page.getParameterString( "SKU"                 ) : "" ;
    String l_p_row                 = (l_page.parameterExists( "ROW"                 )) ? l_page.getParameterString( "ROW"                 ) : "" ;
    String l_p_search              = (l_page.parameterExists( "SEARCH"              )) ? l_page.getParameterString( "SEARCH"              ) : "N";

	wds_query l_matrix_query = null;
	int l_num_rows = 0;

	if( l_p_search.equals("P") )
    {
        l_sp = new wds_oracle_sp( l_db.get_base_connection()
                               , "SKU_API_PKG.GetSkuSearch"
                               , 7 
                               );
        
                         l_sp.setString    ( l_p_client              ); // 1           
                         l_sp.setString    ( l_p_sku                 ); // 2           
                         l_sp.setString    ( ""                      ); // 3           
                         l_sp.setString    ( ""                      ); // 4           
                         l_sp.setOutCursor();                           // 5
        int l_iIdxCode = l_sp.setOutInt();                              // 6
        int l_iIdxMsg  = l_sp.setOutString();                           // 7
                                                                if( l_page.isDebug()) l_sp.dump( l_out);
        l_sp.execute();                                      // if( l_page.isDebug()) l_sp.dump( l_out);
        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                          
        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg );     if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
        l_matrix_query    = l_sp.getQuery();                    if( l_page.isDebug()) l_out.println( "<h3>num rows = " + l_matrix_query.num_rows() + "</h3>");
        l_num_rows        = l_matrix_query.num_rows();       // if( l_page.isDebug()) l_matrix_query.dump( l_out );
        l_sp.closeStmt();

      //l_out.println( "<html>" );
      //l_out.println( "<head>" );
      //l_out.println( "</head>" );
      //l_out.println( "<body>" );
      //l_out.println( "<script language=\"JavaScript\">" );
      //l_out.println( "test();" );
      //l_out.println( "sendValue('" + l_matrix_query.col( 0,0).getString() + "', 'VSKU_"         + l_p_row + "');" );
      //l_out.println( "sendValue('" + l_matrix_query.col( 0,1).getString() + "', 'VDESCRIPTION_" + l_p_row + "');" );
      //l_out.println( "sendValue('" + l_matrix_query.col( 0,2).getString() + "', 'VUOFM_"        + l_p_row + "');" );
      //l_out.println( "sendValue('" + l_matrix_query.col( 0,3).getString() + "', 'VUOFM_QTY_"    + l_p_row + "');" );
      //l_out.println( "sendValue('" + l_matrix_query.col( 0,4).getString() + "', 'VUNIT_COST_"   + l_p_row + "');" );
      //l_out.println( "window.close();" );
      //l_out.println( "</script>" );
      //l_out.println( "</body>" );
      //l_out.println( "</html>" );

        l_out.println( "<script language=\"JavaScript\">" );
        l_out.println( "function onPageLoad()" );
        l_out.println( "{" );
        l_out.println( "test();" );
        l_out.println( "sendValue('" + l_matrix_query.col( 0,0).getString() + "', 'VSKU_"         + l_p_row + "');" );
        l_out.println( "sendValue('" + l_matrix_query.col( 0,1).getString() + "', 'VDESCRIPTION_" + l_p_row + "');" );
        l_out.println( "sendValue('" + l_matrix_query.col( 0,2).getString() + "', 'VUOFM_"        + l_p_row + "');" );
        l_out.println( "sendValue('" + l_matrix_query.col( 0,3).getString() + "', 'VUOFM_QTY_"    + l_p_row + "');" );
        l_out.println( "sendValue('" + l_matrix_query.col( 0,4).getString() + "', 'VUNIT_COST_"   + l_p_row + "');" );
        l_out.println( "window.close();" );
        l_out.println( "}" );
        l_out.println( "</script>" );
	    l_page.bottom();
	    l_out.add_skin( l_page.session());
	}
    else
    {
	    if( l_page.isDebug()) l_out.println( "<h3>(1) l_p_client  = " + l_p_client  + "</h3>"); 
	    if( l_page.isDebug()) l_out.println( "<h3>(1) l_p_search  = " + l_p_search  + "</h3>"); 
	    if( l_page.isDebug()) l_out.println( "<h3>(1) l_p_fldname = " + l_p_fldname + "</h3>"); 
	    
	    l_p_fldname = l_p_fldname.substring(l_p_fldname.indexOf('_'),l_p_fldname.length());
	    if( l_page.isDebug()) l_out.println( "<h3>(1) l_p_fldname = " + l_p_fldname + "</h3>"); 
	
	    //=============================================================================
	    // Screen Title
	    //=============================================================================
	    if( l_page.isDebug()) l_out.println( "<h3>Screen Title</h3>");
	
	    String l_screen_title = "Purchase Order / Purchase Items Maintenance Screen Item Search";
																									 
	    l_out.println( "<div class=\"screen-description\">" + l_screen_title + "</div>");
	    
	    //============================================================================= 
	    // Initialize the vectors
	    //=============================================================================
	    if( l_page.isDebug()) l_out.println( "<h3>Initialize the vectors</h3>");
	    
	    Vector l_client_lov = wds_oracle_sp.get_dd_0( l_db.get_base_connection(), "wg_common_lov_pkg.client_lov" ); // if( l_page.isDebug()) l_page.dump( l_out, "Clients"   , l_client_lov );
	
	    Vector l_type_lov = new Vector();
	    l_type_lov.add( new wds_ro_pair ( "C" , "COMPONENT" ));
	    l_type_lov.add( new wds_ro_pair ( "A" , "ASSEMBLY"  ));
	
	    //=====================================================================
	    // Create the form
	    //=====================================================================
	    if( l_page.isDebug()) l_out.println( "<h3>Create the form</h3>");           
	                     
	    wds_multi_form l_multi_form = new wds_multi_form ( l_out, "main", "action_custom_purchase_order_maintenance_page_item_search.jsp");
	    wds_form       l_main_form  = l_multi_form.main_form();
	    wds_form       l_form       = l_multi_form.push_form( "f1" );

	    l_main_form .setNet47Compatible( false );
    	l_form      .setNet47Compatible( false );
	    
	    wds_element l_e_fldname             = null; l_multi_form.add( l_e_fldname             = new wds_hidden    ( l_form,                                 "FLDNAME"             , l_p_fldname                                   )); 
	    wds_element l_e_search              = null; l_multi_form.add( l_e_search              = new wds_hidden    ( l_form,                                 "SEARCH"              , "Y"                                           )); 
	    wds_element l_e_client              = null; l_multi_form.add( l_e_client              = new wds_sel_query ( l_form, false , "Client"              , "CLIENT"              , l_p_client              , true , l_client_lov )); 
	    wds_element l_e_item_description    = null; l_multi_form.add( l_e_item_description    = new wds_text      ( l_form, false , "Item Description"    , "ITEM_DESCRIPTION"    , l_p_item_description    , false, 40           )); 
	    wds_element l_e_full_or_partial_sku = null; l_multi_form.add( l_e_full_or_partial_sku = new wds_text      ( l_form, false , "Full or Partial SKU" , "FULL_OR_PARTIAL_SKU" , l_p_full_or_partial_sku , false, 30           )); 
	    wds_element l_e_type                = null; l_multi_form.add( l_e_type                = new wds_sel_query ( l_form, false , "Type"                , "TYPE"                , l_p_type                , false, l_type_lov   )); 
	
	    if( l_page.parameterExists( "self"))
	        l_form.load_request( request);
	        
	    l_multi_form.render_all();
	
	    //=====================================================================         
	    // Load the matrix of values...
	    //=====================================================================        
	    if( l_page.isDebug()) l_out.println( "<h4>Load the matrix of values...</h4>");    
	
	   	if( l_page.isDebug()) l_out.println( "<h3>CLIENT_SEARCH = " + l_page.session().getValue( "CLIENT_SEARCH" ) + "</h3>"); 
	
	    wds_form l_form2 = l_multi_form.push_form( "f2");
    	l_form2.setNet47Compatible( false );
	
	    if( l_p_search.equals("Y") )
	    {    
	        if( l_p_type.equals(wds_form.f_null_option) ) l_p_type = "";
	    
	        l_sp = new wds_oracle_sp( l_db.get_base_connection()
	                               , "SKU_API_PKG.GetSkuSearch"
	                               , 7 
	                               );
	        
	                         l_sp.setString    ( l_p_client              ); // 1           
	                         l_sp.setString    ( l_p_full_or_partial_sku ); // 2           
	                         l_sp.setString    ( l_p_item_description    ); // 3           
	                         l_sp.setString    ( l_p_type                ); // 4           
	                         l_sp.setOutCursor();                           // 5
	        int l_iIdxCode = l_sp.setOutInt();                              // 6
	        int l_iIdxMsg  = l_sp.setOutString();                           // 7
	                                                                if( l_page.isDebug()) l_sp.dump( l_out);
	        l_sp.execute();                                      // if( l_page.isDebug()) l_sp.dump( l_out);
	        int    l_iSQLCode = l_sp.getOutInt   ( l_iIdxCode);                                          
	        String l_SQLMsg   = l_sp.getOutString( l_iIdxMsg );     if( l_page.isDebug()) l_out.println( "<h3>SQL Returns: (" + l_iSQLCode + ":" + l_SQLMsg + ")</h3>");
	        l_matrix_query    = l_sp.getQuery();                    if( l_page.isDebug()) l_out.println( "<h3>num rows = " + l_matrix_query.num_rows() + "</h3>");
	        l_num_rows        = l_matrix_query.num_rows();       // if( l_page.isDebug()) l_matrix_query.dump( l_out );
	        l_sp.closeStmt();
        
	        l_out.println("<form action=\"none\" name=\"f2\" method=\"POST\" >");
	        
			
	    	/*l_out.println( "<div class=\"fixedHeaderTableOuter\" >" );
	    	l_out.println( "<div class=\"fixedHeaderTableContainer\" >" );
	    	l_out.println( "<div class=\"fixedHeaderInnerframe\">" );
	        
	        l_out.println( "<table cellspacing=\"0\">");
	        l_out.println( "<thead>");
	            l_out.println( "<tr>");
	                l_out.println( "<td class=\"fixedHeaderTitle\">Select</td>"); // 1
	                l_out.println( "<td class=\"fixedHeaderTitle\">Full or Partial SKU</td>"); // 2
	                l_out.println( "<td class=\"fixedHeaderTitle\">Item Description</td>"); // 3
	                l_out.println( "<td class=\"fixedHeaderTitle\">U of M</td>"); // 4
	                l_out.println( "<td class=\"fixedHeaderTitle\">U of M Qty</td>"); // 5
	                l_out.println( "<td class=\"fixedHeaderTitle\">Unit Cost</td>"); // 6
	                                  
	            l_out.println( "</tr>");                 
	        l_out.println( "</thead>");
			*/
			l_out.println("<div class=\"fixedHeaderTableOuterMainPage\" style=\"width:750px\">");
			l_out.println("<table cellspacing=\"0\" cellpadding=\"0\" border=\"0\" width=\"100%\">");
			  l_out.println("<tr>");
				l_out.println("<td>");
					l_out.println( "<table cellspacing=\"0\">");
						l_out.println( "<tr>");
								l_out.println( "<td width=\"55px\" class=\"fixedHeaderTitle\">Select</td>"); // 1
								l_out.println( "<td width=\"195px\" class=\"fixedHeaderTitle\">Full or Partial SKU</td>"); // 2
								l_out.println( "<td width=\"240px\" class=\"fixedHeaderTitle\">Item Description</td>"); // 3
								l_out.println( "<td width=\"73\" class=\"fixedHeaderTitle\">U of M</td>"); // 4
								l_out.println( "<td width=\"78\" class=\"fixedHeaderTitle\">U of M Qty</td>"); // 5
								l_out.println( "<td width=\"\" class=\"fixedHeaderTitle\">Unit Cost</td>"); // 6
							l_out.println( "</tr>");    
					l_out.println( "</table>");
				l_out.println( "</td>");
			l_out.println( "</tr>");
			
			l_out.println("<tr>");
			l_out.println("		<td><br></td>");
			l_out.println("</tr>	");
			
			l_out.println( "<tr>");
			l_out.println( "	<td>");
			l_out.println( "	   <div class=\"fixedHeaderInnerframe\">");
			l_out.println( "		 <table cellspacing=\"0\" cellpadding=\"1\" border=\"0\" >");
			
	
	        for( int l_row = 0; l_row < l_num_rows; ++l_row)
	        {
	            String l_link     = "";
	            
	            String l_full_or_partial_sku    = l_matrix_query.col( l_row,0).getString(); 
	            String l_item_description       = l_matrix_query.col( l_row,1).getString(); 
	            String l_u_of_m                 = l_matrix_query.col( l_row,2).getString(); 
	            String l_u_of_m_qty             = l_matrix_query.col( l_row,3).getString(); 
	            String l_unit_cost              = l_matrix_query.col( l_row,4).getString(); 
	        																 
	            //                 wds_element     form      read only      internal name                           value                  required  size
	            //                 --------------  -------   --------- ---  ------------------------------------    --------------------   --------  ----
	            wds_element l_1  = new wds_hidden( l_form2 ,                "VSELECT"              + "_" + l_row , ""                                   );                              
	            wds_element l_2  = new wds_text  ( l_form2 , true    , "" , "VFULL_OR_PARTIAL_SKU" + "_" + l_row , l_full_or_partial_sku , false   , 30 );
	            wds_element l_3  = new wds_text  ( l_form2 , true    , "" , "VITEM_DESCRIPTION"    + "_" + l_row , l_item_description    , false   , 40 );
	            wds_element l_4  = new wds_text  ( l_form2 , true    , "" , "VU_OF_M"              + "_" + l_row , l_u_of_m              , false   , 6  ); 
	            wds_element l_5  = new wds_text  ( l_form2 , true    , "" , "VU_OF_M_QTY"          + "_" + l_row , l_u_of_m_qty          , false   , 6  ); 
	            wds_element l_6  = new wds_text  ( l_form2 , true    , "" , "VUNIT_COST"           + "_" + l_row , l_unit_cost           , false   , 6  ); 

	            l_multi_form.add( l_1 );
	            l_multi_form.add( l_2 );
	            l_multi_form.add( l_3 );
	            l_multi_form.add( l_4 );
	            l_multi_form.add( l_5 );
	            l_multi_form.add( l_6 );
	            
				String l_Link = "<a width=\"10\" href=\"#\" onClick=\"selectedValue( '" + l_p_fldname + "'" + // 1
	            													  ",'" + l_row       + "'" + // 2
	                                                                     ");\">Select</a>";	    
	            
	            l_out.println( "<tr>");
	                l_out.println( "<td  width=\"50px\" >"       );                l_out.println(l_Link); l_out.println( "</td>");	// 1
	                l_out.println( "<td width=\"195px\" nowrap >"); l_2 .render();                        l_out.println( "</td>");	// 2
	                l_out.println( "<td width=\"240px\">"       ); l_3 .render();                        l_out.println( "</td>");	// 3
	                l_out.println( "<td width=\"70px\">"       ); l_4 .render();                        l_out.println( "</td>");	// 4
	                l_out.println( "<td width=\"75px\">"       ); l_5 .render();                        l_out.println( "</td>");	// 5
	                l_out.println( "<td >"       ); l_6 .render();                        l_out.println( "</td>");	// 6
	            l_out.println( "</tr>");
	        }
        
	        l_out.println( "<tr>");
	            l_out.println( "<td >"); l_out.println( "</td>"); // 1
	            l_out.println( "<td >"); l_out.println( "</td>"); // 2
	            l_out.println( "<td >"); l_out.println( "</td>"); // 3
	            l_out.println( "<td >"); l_out.println( "</td>"); // 4
	            l_out.println( "<td >"); l_out.println( "</td>"); // 5
	            l_out.println( "<td >"); l_out.println( "</td>"); // 6
	        l_out.println( "</tr>");
	                
	        l_out.println( "</table>");
	        l_out.println( "</div>");
	        l_out.println( "</td>");
	        l_out.println( "</tr>");
	        l_out.println( "</table>");

	        l_out.println( "</div>");
	       /* l_out.println( "</div>");
	        l_out.println( "</div>");
	        l_out.println( "</div>");
	        */
	        l_out.println( "</form>");
	    }
    
    	l_form2.client_js();
    	l_form2.post_form();
    
	    //=====================================================================
	    // Add the Buttons
	    //=====================================================================
	    if( l_page.isDebug()) l_out.println( "<h3>Add the Buttons</h3>" );
	                     
	    String l_link_close  = "";
	    String l_link_search = "processmain(this); location.href = 'action_custom_purchase_order_maintenance_page_item_search.jsp?self=Y&SEARCH=Y'";                 
	    
	    String l_onChange = "document.pstmain.action = "
	                      + "'action_custom_purchase_order_maintenance_page_item_search.jsp?self=Y&SEARCH=Y'; "
	                      + "processmain(this.form, false);' \""
	                      ;
	                     
	    l_main_form.addButton( "search"  , "Search"  ,"", "", l_link_close  );
    
	    //=========================================================================
	    // Close the page up
	    //=========================================================================
	    if( l_page.isDebug()) l_out.println( "<h3>Close the page up</h3>" );
	    
	    l_multi_form.setExtraJS();
	    l_main_form.form_buttons();
	    l_main_form.client_js();
	    l_main_form.post_form();
	
	    l_page.bottom();
	    l_out.add_skin( l_page.session());
	}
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
