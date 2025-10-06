<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<%


class mde_action_add_gm_push_addr_request
extends mde_action_add_request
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
    public mde_action_add_gm_push_addr_request( HttpSession          a_session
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
        //=====================================================================
        // We want to add some javascript before rendering
        //=====================================================================
        wds_stream l_js = new wds_sstream();
        wds_hash l_fks = m_pres.get_fks();
        try
        {
            //=====================================================================
            // Get the foreign key...
            //=====================================================================
            if(    (l_fks != null)
                && (m_page.isDebug()))
                l_fks.dump( m_out);
            
            if(    (m_page.parameterExists( "K_0_IM_PUSH_REQUEST_ID"))
                || (    (l_fks != null)
                     && (l_fks.exists( "IM_PUSH_REQUEST_ID"))))
            {
                String l_im_push_request_id = m_page.parameterExists( "K_0_IM_PUSH_REQUEST_ID")
                                            ? m_page.getParameterString( "K_0_IM_PUSH_REQUEST_ID")
                                            : l_fks.get( "IM_PUSH_REQUEST_ID")
                                            ;

                //=====================================================================
                // Retrieve the job_name
                //=====================================================================
                String l_push_description = m_pres.db().selectValueString( "select push_description "
                                                                         + "from im_push_requests "
                                                                         + "where im_push_request_id = " + l_im_push_request_id);
                m_out.println( "<h4>" + l_push_description + "</h4>");
                a_form.list().addFirst( new wds_text( a_form, true, "Push Name", "push_description", l_push_description, false, 80));
                
                // create dynamic custom javascript check logic here
                m_log.debug ("Before add data to stream");
                l_js.print ("/* custom checks for gm push addresses */\n");
                l_js.print ("if ((p_force != null) || (g_bErrorInForm == false)) \n");
                l_js.print ("{ \n");
                l_js.print ("\t if (document.pstmain.K_0_COUNTRY.value.toUpperCase() == 'USA' || \n");
                l_js.print ("\t   document.pstmain.K_0_COUNTRY.value.toUpperCase() == 'CANADA') \n");
                l_js.print ("\t { \n");
                l_js.print ("\t\t if (document.main.K_0_ZIP_CODE.value.length == 0 || document.main.K_0_ZIP_CODE.value == '-null-') \n");
                l_js.print ("\t\t { \n");
                l_js.print ("\t\t\t g_ErrorString += (g_ErrorCount++) + ') If country is USA or Canada, postal code must be entered\\n'; \n");
                l_js.print ("\t\t\t g_bErrorInForm = true; \n");
                l_js.print ("\t\t }  /* end missing postal */ \n");
                l_js.print ("\t\t if (document.pstmain.K_0_STATE.value.length == 0 || document.pstmain.K_0_STATE.value == '-null-') \n");
                l_js.print ("\t\t { \n");
                l_js.print ("\t\t\t g_ErrorString += (g_ErrorCount++) + ') If country is USA or Canada, state/province must be entered\\n'; \n");
                l_js.print ("\t\t\t g_bErrorInForm = true; \n");
                l_js.print ("\t\t } /* end missing state  */ \n");
                l_js.print ("\t } /* end check country usa or canada */ \n");
                l_js.print ("} /* end no error in form */ \n");
                l_js.print ("/* end custom checks for gm push addresses */\n");
                m_log.debug ("After add data to stream, before populate m_extra_js");
                a_form.m_extra_js = l_js.str();
                m_log.debug ("After populate m_extra_js");
            }
            else if( m_page.isDebug())
                m_out.println( "<h4>** UNEXPECTED: mde_action_add_gm_push_addr_request: IM_PUSH_REQUEST_ID is not a foreign Key</h4>");
        }
        catch( Exception e)
        {
            m_log.debug ("before 1st exception e throw");
            throw new mde_form_exception (m_scrn, e.getMessage());
        }
        try
        {
            m_log.debug ("before print Overloading");
            m_pres.sdebug( "<h1>Overloading beforeRenderingForm</h1>");
        }
        catch( Exception e) 
        { 
            m_log.debug ("before 2nd exception e throw");
            throw new mde_form_exception (m_scrn, e.getMessage()); 
        }
        m_log.debug ("Before super.beforeRenderingForm");
        super.beforeRenderingForm( a_form);
        m_log.debug ("After super.beforeRenderingForm");
    }
}


wds_xml_properties.initialize( getServletConfig());
mde_action_base l_main = new mde_action_add_gm_push_addr_request (session, request, response, out);
l_main.execute();
%>
