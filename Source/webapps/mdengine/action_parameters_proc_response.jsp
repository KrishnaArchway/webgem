<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,java.sql.*" %>
<%
wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_parameters_proc_response (session, request, response, out);
l_main.execute();
%>
