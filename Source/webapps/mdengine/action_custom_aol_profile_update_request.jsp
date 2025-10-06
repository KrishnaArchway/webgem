<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<script  src="csjs/new_profile.js"><b></b></script>
<script >
<!--
function moremainChecks( p_form, p_force)
{
    return newProfileVerify( p_form, p_force);
}
-->
</script>
<%
class mde_action_aol_profile_update_request
extends mde_action_update_back2_request // mde_action_update_request
{
    public mde_action_aol_profile_update_request( HttpSession          a_session
                                                , HttpServletRequest   a_request
                                                , HttpServletResponse  a_response
                                                , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    /**
     * This will call the super class.
     */
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        m_log.debug( "mde_action_update_request::mde_action_aol_profile_update_request: enter");
        try
        {
            if( m_page.isDebug()) m_out.println( "<h1>mde_action_aol_profile_update_request::beforeRenderingForm</h1>");
            if( m_page.isDebug()) m_out.print( a_form.htmlDump( "mde_action_aol_profile_update_request::beforeRenderingForm"));
            //if( m_page.isDebug()) m_out.println( "<h1>After mde_action_aol_profile_update_request::beforeRenderingForm</h1>");

            a_form.get_element( "K_0_PROFILE").set_read_only();
            a_form.get_element( "K_0_ABBREVIATION").set_read_only();
            a_form.get_element( "K_0_PROFILE_TYPE").set_read_only();
            a_form.get_element( "K_0_SHIP_UOFM").set_read_only();
            a_form.get_element( "K_0_ROM_PER_BOX").set_read_only();
            a_form.get_element( "K_0_ROM_PER_DISPLAY").set_read_only();
            a_form.get_element( "K_0_REFILLABLE_FLAG").set_read_only();
            a_form.get_element( "K_0_VALID_FLAG").set_read_only();
            a_form.get_element( "K_0_ROMS_INCLUDED_FLAG").set_read_only();
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }
        super.beforeRenderingForm( a_form);
    }

}

wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_aol_profile_update_request (session, request, response, out);
l_main.execute();
%>
