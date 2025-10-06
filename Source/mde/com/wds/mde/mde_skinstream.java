package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import com.wds.xml.*;
import javax.servlet.jsp.JspWriter;

//=============================================================================
// Main Class
//=============================================================================
public class mde_skinstream 
extends wds_sstream
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================

    //==========================================================================
    // constructors
    //==========================================================================
    /*
     * This initialized a StringWriter and PrintWriter object which is belived
     * to be the most effecient way to make a string stream.
     */
    public mde_skinstream ( JspWriter a_jspw, String a_extra_attributes, boolean a_bLogged)
    throws wds_stream_exception
    {
        init( a_jspw, a_extra_attributes, a_bLogged);
    }

    public mde_skinstream ( JspWriter a_jspw, String a_extra_attributes)
    throws wds_stream_exception
    {
        init( a_jspw, a_extra_attributes, true);
    }
    
    /*
     * This initialized a StringWriter and PrintWriter object which is belived
     * to be the most effecient way to make a string stream.
     */
    public mde_skinstream ( JspWriter a_jspw)
    throws wds_stream_exception
    {
        init( a_jspw, "", true);
    }
    
    /*
     * This initialized a StringWriter and PrintWriter object which is belived
     * to be the most effecient way to make a string stream.
     */
    public void init ( JspWriter a_jspw, String a_extra_attributes, boolean a_bLogged)
    throws wds_stream_exception
    {
        String l_iMenuID   = "0";
        String l_default_skin_dir = "wg_main";
        try
        {
            l_iMenuID          = wds_properties.GetProperties().menu_presentation_id();
            l_default_skin_dir = wds_properties.GetProperties().default_skin_dir();
        }
        catch( Exception e)
        {
        }
        super.println( "<html_doc "
                     + (a_bLogged ? " logged=\"yes\" " : "")
                     + a_extra_attributes 
                     + " menupid=\"" + l_iMenuID + "\" "
                     + ">");
        super.println( "<html_content>");
        super.println( "<![CDATA[");
        m_jspw     = a_jspw;
        m_skin_dir = l_default_skin_dir;
    }
    
    /**
     * This will set the skin directory in custom pages.  This must
     * be done before the stream is rendered.
     */
    public void setSkinDir( String a_SkinDir)
    { m_skin_dir = a_SkinDir; }
    
    /**
     * This function will add the skin and trap all of the exceptions associated
     * with doing so.  In the case of an exception, the stream so far will be
     * converted into a wds_jspstream object for display.
     */
    public void add_skin ()
    throws wds_stream_exception
    {
        add_skin( null);
    }
    
    /**
     * This function will add the skin and trap all of the exceptions associated
     * with doing so.  In the case of an exception, the stream so far will be
     * converted into a wds_jspstream object for display.
     */
    public void add_skin ( wds_xml_session a_session)
    throws wds_stream_exception
    {
        int l_iMenuID = 0;
        try
        {
            super.println( "]]>");
            super.println( "</html_content>");
            super.println( "<html_data ");
            if( a_session != null)
            {
                String l_strUserID = "0";
                String l_strUserName = " ";
                String l_strWinIE = " ";
                try
                {
                    l_strUserID   = a_session.getValue( "USER_ID");
                    l_strUserName = a_session.getValue( "USER_NAME") + " ";
                    m_skin_dir    = a_session.getValue( "SKIN_DIR");
                    l_strWinIE    = a_session.getValue( "win_ie");
                }
                catch( Exception e)
                {
                }
                super.print( "user_name=\"" + l_strUserName + l_strUserID + "\" ");
                super.print( "win_ie=\"" + l_strWinIE + "\" ");
            }
            super.println( "/>");
            super.println( "</html_doc>");
            m_bCDATA = true;
        
            //debug( "mde_action_base::execute: Creating XML doc");
            wds_xml_doc l_xml_html_doc = new wds_xml_doc( this);
            //debug( "mde_action_base::execute: transforming");
            l_xml_html_doc.transform( wds_properties.GetProperties().http_base() + "/skins/" + m_skin_dir + "/index.xlt", m_jspw);
            m_bSkinSuccessful = true;
        }
        catch( Exception e)
        {
            //try
            //{
                wds_htmlstream l_html = new wds_htmlstream();
                l_html.println( "<h1>ERROR CREATING SKIN</h1>\n\n");

                l_html.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
                l_html.println( "<pre>");
                l_html.dumpStackTrace( e);
                l_html.println( "</pre>");
                
                l_html.print( super.str());
                try
                {
                    m_jspw.print( l_html.str());
                }
                catch( Exception e3)
                {
                    // Cant do anything.  Aparently even the JSP output is not working....
                }
            //}
            //catch( Exception e2)
            //{
            //    if( wds_properties.GetProperties().show_unknown_exceptions())
            //    {
            //        m_jspw.println( "<h2>System Skin Error</h2>");
            //        m_jspw.println( "<h4>Cause: " + (e2.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
            //        m_jspw.println( "<pre>");
            //        e2.printStackTrace( m_jspw);
            //        m_jspw.println( "</pre>");
            //    }
            //    else
            //        m_jspw.println( "<H1>System Skin Error</h1>");
            //}
        }
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private boolean    m_bCDATA          = false;
    private boolean    m_bSkinSuccessful = true;
    private JspWriter  m_jspw            = null;
    private String     m_skin_dir        = null;
}
