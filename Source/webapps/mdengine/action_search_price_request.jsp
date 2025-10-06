<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
//=============================================================================
// That page is identicle to action_search_request except that it rountes
// to action_search_price_response rather then action_search_response
//=============================================================================
mde_action_base l_main = new mde_action_search_request (session, request, response, out
                                                       , "action_search_price_results.jsp");
l_main.execute();
%>
