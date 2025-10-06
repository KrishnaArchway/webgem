<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.utils.*
,com.wds.xml.*
,java.sql.*" %>
<%
class mde_action_update_bp_request
extends mde_action_update_request
// implements mde_action_interface
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /**
     * Default constructor.
     */
    public mde_action_update_bp_request( HttpSession          a_session
                                       , HttpServletRequest   a_request
                                       , HttpServletResponse  a_response
                                       , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
        m_next_page = "action_update_bp_response.jsp";
    }

    /**
     * This will call the super class.
     */ 
    protected void beforeRenderingForm( wds_form a_form)
    throws mde_form_exception
    {
        try
        {
            wds_hash l_pks = new wds_hash ( m_page.getParameterString( "I"));

            boolean l_bMakeReadOnly = false;
            String l_is_acs = m_pres.db().selectValueString( "select frmASNMainPage.is_acs( '" + m_page.session().getValue( "USER_ID") + "') "
                                                           + "from dual");
            if( l_is_acs.equals( "Y"))                           
                l_bMakeReadOnly = true;
            else
            {
                int l_iCount = m_pres.db().selectValueInt( "select count(*) "
                                                         + "from business_partner "
                                                         + "where business_partner_id = " + l_pks.get( "BUSINESS_PARTNER_ID") + " "
                                                         + "and business_partner not like 'MA-%'");
                if( l_iCount == 1)
                    l_bMakeReadOnly = true;
            }

            if( l_bMakeReadOnly)
            {
                if( m_page.isDebug()) m_out.println( "<h4>THIS PAGE IS READ ONLY</h4>");
                //a_form.setSubmitButtonText( "");
                a_form.set_read_only();
            }
            m_log.debug( "mde_action_update_request::beforeRenderingForm: enter");
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }

        super.beforeRenderingForm( a_form);
        try
        {
   			a_form.removeExtraResetButton();
        }
        catch( Exception e)
        { throw new mde_form_exception (m_scrn, e.getMessage()); }
    }
}


wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_update_bp_request (session, request, response, out);
l_main.execute();
%>
