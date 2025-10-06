<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,javax.xml.parsers.DocumentBuilderFactory
,javax.xml.parsers.DocumentBuilder
,javax.xml.transform.TransformerFactory
,javax.xml.transform.Transformer
,javax.xml.transform.stream.StreamSource
,javax.xml.transform.stream.StreamResult
,java.io.*
,org.w3c.dom.*
,org.xml.sax.SAXParseException
,java.sql.*" %>
<%
wds_jspstream   l_out     = new wds_jspstream ( out);
wds_xml_session l_session = null;
wds_oracle_sp 	l_sp = null;

try
{
    boolean l_bDebug = wds_html_page.isDebug( request, session);
    if( l_bDebug) wds_html_page.printParameters( session, request, (wds_stream)l_out);
    
    String l_vars = (String)session.getAttribute( "setvars");
    if(    (l_vars == null)
        || (l_vars == ""))
        throw new wds_xml_session_exception( "Session Expired");
        
    wds_hash l_I = new wds_hash (request.getParameter( "I"));
    if( l_bDebug)
        l_I.dump( l_out);
        
    l_session = new wds_xml_session ( l_vars);
    
//    if( l_bDebug)
//    {
//        l_out.println( "<h3>Session Vars</h3><pre>");
//        l_session.dump( l_out);
//        l_out.println( "</pre>");
//    }
    
    l_session.addOrReplace( "BUSINESS_PARTNER_ID", l_I.get( "BUSINESS_PARTNER_ID"));
    session.setAttribute( "setvars", l_session.getString());
    

// This section determines whether a business partner is active or inactive so that 
// the user can be directed to the correct page for editing or viewing User Login and 
// Reporting Levels
    l_sp = new wds_oracle_sp ("wg_procs_pkg.bp_get_active_flag", 4);
    l_sp.setString( l_I.get( "BUSINESS_PARTNER_ID"));
    l_sp.setOutString();
    l_sp.setOutString();
    l_sp.setOutString();


    l_sp.execute();

    String l_bp_status		= l_sp.getOutString( 2); 
    String l_return_code	= l_sp.getOutString( 3); 
    String l_error_message   	= l_sp.getOutString( 4); 
   
    
    
    if( l_bDebug)
    {
	l_out.println( "<h3> Session Vars</h3>");
	l_session.dump( l_out);
	l_out.println( "</pre>");
    }

    if( l_bDebug) l_out.println( "<h1>Hello World</h1>");
	
    if( l_bp_status.equals( "A"))
    {
	// Business Partner is Active.  Redirect to screen with edit functions
	wds_html_page.forwardURL( session, request, response, out, "action_search_results.jsp?I=" + request.getParameter( "I") + "&PRES_ID=635&AID=1025");
    }
    else 
    {
	// Business Partner is Inactive.  Redirect to Read-only screen.
	wds_html_page.forwardURL( session, request, response, out, "action_search_results.jsp?I=" + request.getParameter( "I") + "&PRES_ID=637&AID=1033");
    }
    
}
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
}
catch( Exception e)
{
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>System Error</h2>");
        if( wds_properties.GetProperties().show_unknown_exceptions())
        {
            l_out.println( "<h2>Page Exception</h2>");
            l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
            l_out.println( "<pre>");
            l_out.dumpStackTrace( e);
            l_out.println( "</pre>");
        }
    }
    else
    {
        l_out.println( "<h2>Exceptions Exception</h2>");
        l_out.dumpStackTrace( e);
    }
}
finally
{
    if( l_sp != null)
    {
        l_sp.closeStmt();
        l_sp.close();
    }
}
%>
