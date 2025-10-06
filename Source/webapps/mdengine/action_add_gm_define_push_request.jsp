<%@ page import="com.wds.html.*
,com.wds.mde.*
,com.wds.xml.*
,com.wds.utils.*
,java.sql.*" %>
<%


class mde_action_add_gm_define_push_request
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
    public mde_action_add_gm_define_push_request( HttpSession          a_session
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
        // We want to add some javascript before rendering
        wds_stream l_js = new wds_sstream();
        try
        {
            // create dynamic custom javascript check logic here
            m_log.debug ("Before add data to stream");
            l_js.print ("/* custom checks for gm define push order */\n");
            l_js.print ("if ((p_force != null) || (g_bErrorInForm == false)) \n");
            l_js.print ("{ \n");
            l_js.print ("\t /* check for Consolidated with requested dates entered */ \n");
//l_js.print ("alert (document.pstmain.K_0_CONSOLIDATE.value);\n");
            l_js.print ("\t if ((document.pstmain.K_0_CONSOLIDATE.value == 'Y') && \n");
            l_js.print ("\t  (document.pstmain.K_0_EARLIEST_ARRIVE_DATE.value.length > 0 || \n");
            l_js.print ("\t   document.pstmain.K_0_LATEST_ARRIVE_DATE.value.length > 0 )) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') If shipped in a consolidated box, earliest and latest arrival dates may not be entered!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end consolidated dates */ \n");
            l_js.print ("\t /* check for only one requested date entered */ \n");
            l_js.print ("\t if ((document.pstmain.K_0_EARLIEST_ARRIVE_DATE.value.length > 0 && document.pstmain.K_0_LATEST_ARRIVE_DATE.value.length == 0 ) || \n");
            l_js.print ("\t  (document.pstmain.K_0_EARLIEST_ARRIVE_DATE.value.length == 0 && document.pstmain.K_0_LATEST_ARRIVE_DATE.value.length > 0 )) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') If earliest or latest arrival date has been entered, the other must be entered!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end one date */ \n");
            l_js.print ("\t /* check for only one of year or week entered */ \n");
//l_js.print ("alert ('week year length: ' + document.pstmain.K_0_WEEK_YEAR.value.length);\n");
//l_js.print ("alert ('week number length: ' + document.pstmain.K_0_WEEK_NUMBER.value.length);\n");
            l_js.print ("\t if((document.pstmain.K_0_WEEK_YEAR.value != '-null-' && document.pstmain.K_0_WEEK_NUMBER.value == '-null-' ) || \n");
            l_js.print ("\t  (document.pstmain.K_0_WEEK_YEAR.value == '-null-' && document.pstmain.K_0_WEEK_NUMBER.value != '-null-' )) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') If one box year or one box week has been entered, the other must be entered!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end one of year and week */ \n");
            l_js.print ("\t /* check that either request dates or one box year/week entered not both */ \n");
            l_js.print ("\t if ((document.pstmain.K_0_EARLIEST_ARRIVE_DATE.value.length > 0 || document.pstmain.K_0_LATEST_ARRIVE_DATE.value.length > 0 ) && \n");
            l_js.print ("\t  (document.pstmain.K_0_WEEK_YEAR.value != '-null-' || document.pstmain.K_0_WEEK_NUMBER.value != '-null-' )) \n");
            l_js.print ("\t { \n");
            l_js.print ("\t\t g_ErrorString += (g_ErrorCount++) + ') EITHER requested dates OR one box year/week may be entered, NOT both!\\n'; \n");
            l_js.print ("\t\t g_bErrorInForm = true; \n");
            l_js.print ("\t }  /* end both dates and one box year/week */ \n");
            l_js.print ("} /* end no error in form */ \n");
            l_js.print ("/* end custom checks for gm define push  */\n");
            m_log.debug ("After add data to stream, before populate m_extra_js");
            a_form.m_extra_js = l_js.str();
            m_log.debug ("After populate m_extra_js");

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
mde_action_base l_main = new mde_action_add_gm_define_push_request (session, request, response, out);
l_main.execute();
%>
