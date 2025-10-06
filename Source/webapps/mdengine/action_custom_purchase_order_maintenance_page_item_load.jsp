<!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<script >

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
mde_skinstream  l_out  = new mde_skinstream (out);
mde_custom_page l_db  = null;
wds_oracle_sp   l_sp  = null;

try
{
    //=============================================================================
    // Page Header
    //=============================================================================	 
    wds_xml_page l_page = new wds_xml_vect_page (session, request, l_out, "Show Data");
    l_page.isDebug();
    if( l_page.isDebug()) l_page.dump( l_out);
    l_db = new mde_custom_page (l_page, l_out);
    
    l_out.println( "<h3>Please wait a moment while forwarding to	the results page....</h3>");
    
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
        
        if( l_num_rows == 0 )
        {
        	l_out.println( "<h3>SKU was not found!</h3>");
        	
    	    l_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"window.close();\"/>&nbsp;");
        
	    	l_page.bottom();
	    	l_out.add_skin( l_page.session());
        }
        else
        {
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
