package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;

/**
 * This class will manage a particular screen in a presentation.  It is used
 * as a base object of the wds_presentation class.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_error_handling extends wds_logging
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
    public mde_error_handling()
    {
        super( "com.wds.mde.mde_error_handling");
        m_output_error_text = m_default_message;
        m_email_flag        ="Y";
    }
    
    /**
     * Default constructor.
     *
     * @param       a_output_error_text - the message that will be output.
     * @param       a_email_flag        - Weather or not the message is to be emailed.
     */
    public mde_error_handling( String a_output_error_text
                             , String a_email_flag)
    {
        super( "com.wds.mde.mde_error_handling");
        m_output_error_text = a_output_error_text;
        m_email_flag        = a_email_flag;
    }
    
    public String output_error_text()
    { return m_output_error_text; }
    
    public String email_flag()
    { return m_email_flag; }
    
    private String m_output_error_text = "";
    private String m_email_flag        = "";
    
    private static final String m_default_message = "CONTACT YOUR SYSTEM ADMINISTRATORS";
}
