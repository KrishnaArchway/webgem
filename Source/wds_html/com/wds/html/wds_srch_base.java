package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_srch_base extends wds_text
{
    //=========================================================================
    // Constructor
    //=========================================================================

    /**
     * Constructor
     *
     * @param a_form      The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text      The text label for the HTML input form element
     * @param a_name      The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val       If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required  If <b>true</b> then the user must enter a value in this field to submit the form.
     */
    public wds_srch_base( wds_form    a_form
                        , boolean     a_read_only
                        , String      a_text
                        , String      a_name
                        , String      a_val
                        , boolean     a_required
                        , int         a_size
                        , String      a_PRES_ID
                        , String      a_AID
                        , String      a_prefix
                        , String      a_dep_control)
    {
    	super( a_form
    	     , a_read_only
    	     , a_text
    	     , a_name
    	     , a_val
    	     , a_required
    	     , a_size);
        m_PRES_ID           = a_PRES_ID;
        m_AID               = a_AID;
        m_dependent_control = a_dep_control;
        m_prefix            = a_prefix;
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return 0; }
    
    protected String url_args_left()
    {
        String l_url_args_left = "I="
                               + wds_utils.encrypt( "WG_PRESENTATION_ID=" + m_PRES_ID)
                               + "&AID="
                               + m_AID
                               + "&FLDNAME="
                               + name()
                               + "&FRMNAME="
                               + m_form.form_name()
                               ;
        return l_url_args_left;
    }
    
    protected String url_args_right()
    {
        String l_url_args_right = "'"
                              //+ ", this.form"
                                + ", document." + m_form.form_name()
                                + ", document.pst" + m_form.form_name()
                                + ", '" + m_prefix + "'"
                                + ", '" + m_dependent_control + "'"
                                ;
        return l_url_args_right;
    }

    public void setMainMoreAttrib( String s)
    { m_mainMoreAttrib = s; }

    /**
     * Provide the search popup mechanism.
     */
    protected String buttonOnClick()
    {
        m_log.debug( "wds_srch_base::buttonOnClick");

        String l_onClick = "openSrch( 'action_find_request.jsp?" + url_args_left() + url_args_right() + "); "
                         ;
        return l_onClick;
    }

    /**
     * Returns nothing.
     */
    protected String buttonOnBlur()
    {
        m_log.debug( "wds_srch_base::buttonOnBlur");
        return "";
    }

    public void ForceUpper()
    { m_bForceUpper = true; }

    /**
     * This will render the controls HTML
     */
    public void render()
    throws wds_stream_exception
    {
		if( read_only() == true)
            form().out().print( "<span class=\"read-only-value\">" + val() + "</span>");
		else
		{
        	String l_class = "";
        	if( required() != false)
        	    l_class = "class=\"required-input\"";

			//form().out().print( "<table class=\"zero-size-table\" cellspacing=\"0\"><tr><td class=\"no-wrap\">");
			form().out().print( "<input " + l_class + " type=\""
                              + m_html_type
                              + "\" name=\""
                              + name()
                              + "\" value=\""
                              + val()
                              + "\" size=\""
                              + m_size);
			if( m_maxlength != 0)
			    form().out().print( "\" maxlength=\""
                                  + m_maxlength);
			if( m_tabIndex != 0)
			    form().out().print( "\" tabindex=\""
                                  + m_tabIndex);
			form().out().print( "\" ");
            //=================================================================
            // New Way: To support upper casing of search widgets.
            //=================================================================
            if( m_bForceUpper)
            {
                String l_mainMoreAttrib = "";
                if( m_mainMoreAttrib.length() > 0)
                {
                    String l_srch_txt = "ONCHANGE=\"";
                    if( m_mainMoreAttrib.toUpperCase().indexOf( l_srch_txt) != -1)
                    {
                        int l_iPosition = m_mainMoreAttrib.toUpperCase().indexOf( l_srch_txt);
                        String l_lh = m_mainMoreAttrib.substring( 0, l_iPosition);
                        String l_rh = m_mainMoreAttrib.substring( l_iPosition + l_srch_txt.length()
                                                                , m_mainMoreAttrib.length());
                        l_mainMoreAttrib = l_lh + "onChange=\"this.value = this.value.toUpperCase();" + l_rh;
                    }
                    else
                        l_mainMoreAttrib = " onChange=\"this.value = this.value.toUpperCase();\" ";
                }
                else
                    l_mainMoreAttrib = " onChange=\"this.value = this.value.toUpperCase();\" ";
			    form().out().print( l_mainMoreAttrib);
            }
            else if( m_mainMoreAttrib.length() > 0)
			    form().out().print( m_mainMoreAttrib);

            //=================================================================
            // Old Way
            //=================================================================
            //if( m_mainMoreAttrib.length() > 0)
			//    form().out().print( m_mainMoreAttrib);
            //=================================================================
            if( getMoreAttrib().length() > 0)
			    form().out().print( getMoreAttrib());
			form().out().println( " />");
		//}
        //if( read_only() == false)
        //{
            String l_moreAttr     = getMoreAttrib();
            boolean l_bAddOnClick = true;
            boolean l_bAddOnBlur  = true;
            if( l_moreAttr.toUpperCase().indexOf( "ONCLICK=") != -1)
                l_bAddOnClick = false;
            if( l_moreAttr.toUpperCase().indexOf( "ONBLUR=") != -1)
                l_bAddOnBlur = false;
            
            m_log.debug( "wds_srch_base::render: adding button");
            if( m_form.bIsWebGem())
            {
                form().out().println( "<input "
                                           + "class=\"search-button-style\" "
                                           + "value=\"" + m_srch_button_text + "\" "
                                           + "type=\"button\" "
                                           + "name=\"" + name() + "_btn\" "
                                           + ( l_bAddOnClick
                                             ? ( buttonOnClick().length() > 0 
                                               ? "onClick=\"" + buttonOnClick() + "\" " 
                                               : "")
                                             : "")
                                           + ( l_bAddOnBlur
                                             ? ( buttonOnBlur().length() > 0  
                                               ? "onBlur=\"" + buttonOnBlur() + "\" " 
                                               : "")
                                             : "")
                                           + " " + l_moreAttr + " "
                                    + ">");
            }
            else
            {
                form().out().println( "&nbsp;"
                                    + "<span class=\"magnifying-blass-icon-border\">"
                                    + "<a href=\"\" "
                                       + ( l_bAddOnClick
                                         ? ( buttonOnClick().length() > 0 
                                           ? "onClick=\"" + buttonOnClick() + " return false;\" " 
                                           : "")
                                         : "")
                                       + ( l_bAddOnBlur
                                         ? ( buttonOnBlur().length() > 0  
                                           ? "onBlur=\"" + buttonOnBlur() + " return false;\" " 
                                           : "")
                                         : "")
                                       + " " + l_moreAttr + " "
                                    + ">"
                                    + "<img "
                                       + "src=\"images/magnifying_glass.jpg\" "
                                       + "border=\"0\" "
                                       + "alt=\"Press this button to present search and choose list\" "
                                       + ">"
                                    + "</a>"
                                    + "</span>"
                                    );
            }
            //form().out().print( "</td></tr></table>");
        }
    }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemText"); }

    public String setVal( String s)
    { return super.setVal( s); }
    
    private String m_PRES_ID           = "";
    private String m_AID               = "";
    private String m_dependent_control = "";
    private String m_prefix            = "";
    private String m_mainMoreAttrib    = "";
    private boolean m_bForceUpper      = false;
    private final String m_srch_button_text = "?";
    public static final String m_fForceSubmitQueryVar = "FORCE_SUBMIT";
}
