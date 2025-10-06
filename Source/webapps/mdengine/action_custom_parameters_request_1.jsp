<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_parameters_request (session, request, response, out);
l_main.execute();

wds_xml_session l_wds_xml_session = new wds_xml_session ((String)session.getAttribute( "setvars"));

String l_cached_deltas  = "AOL_NOMEN_SKU_DELTA";
//wds_xml_query l_delta_xml_query = l_wds_xml_session.removeCachedQuery( l_cached_deltas);
l_wds_xml_session.removeCachedQuery( l_cached_deltas);
session.setAttribute( "setvars", l_wds_xml_session.getString());
%>
