<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,java.util.Vector
,java.io.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
out.println( "<h1>Testing Properties</h1>");
wds_properties_interface l_properties = null;
if( !wds_logging.isPropertiesSet())
{
    out.println( "<h4>Static Variable Not Set</h4>");
    l_properties = new wds_xml_properties( session);
    wds_logging.set_properties( l_properties);
}
else
{
    out.println( "<h2>Retriving Properties</h4>");
    l_properties = wds_logging.properties();
}

out.println( "<h2>Property Dump</h4>");
wds_jspstream l_out = new wds_jspstream( out);
l_properties.dump( l_out);

//if( wds_html_page.isDebug( request, session))
//    l_out.println( "<h1>Debug On</h1>");
//
//try
//{
//    wds_html_page.pageHeader( l_out, "WEB GEM Login Page");
//
//    l_out.println( "<center>");
//    l_out.println( "<br/><br/><br/>");
//    l_out.println( "<h4>Application Login</h4>");
//    l_out.println( "<p>WELCOME to the Global Enterprise Management system, known as GEM</p>");
//    //=========================================================================
//    // Create the logon form...
//    //=========================================================================
//    wds_form l_form = new wds_form( l_out, "f1", "logon_p.jsp");
//
//    //wds_oracle_sql l_db = new wds_oracle_sql ();
//    //Vector l_vals = l_db.selectVector( "select client, description from client order by description");
//    //l_form.add( new wds_sel_query( l_form, false, "Client ID", "client", "195", true, l_vals));
//
//    l_form.add( new wds_text (l_form, false, "User ID",     "logon_name",     "", true, 30, 50));
//    l_form.add( new wds_pass (l_form, false, "Password", "logon_password", "", true, 30, 50));
//
//    l_form.render_all();
//    l_out.println( "</center>");
//}
//catch( Exception e)
//{
//    l_out.println( "<h2>Exception</h2>");
//    l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
//    l_out.println( "<pre>");
//    l_out.dumpStackTrace( e);
//    l_out.println( "</pre>");
//}
//
l_out.print( l_out.str());

//wds_html_page.pageFooter( l_out);
%>
