<%@ page import="com.wds.html.*
,com.wds.mde_aol.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_action_custom_base l_main = new mde_action_aol_sku_pkg_profiles_results (session, request, response, out);
l_main.execute();
%>
