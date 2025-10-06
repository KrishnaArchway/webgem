package com.wds.html;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import java.io.*;

import com.wds.utils.wds_stream_exception;


public class wds_srch_text_disp extends wds_srch_text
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
    public wds_srch_text_disp( wds_form    a_form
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
    	     , a_size
    	     , a_PRES_ID
             , a_AID
             , a_prefix
             , a_dep_control
             );
    }

    public void setInitialDisplay( String a_display)
    { m_intial_display = a_display; }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.SRCH_TEXT_DISP_TYPE; }

    /**
     * Provide the search popup mechanism.
     */
    protected String buttonOnClick()
    {
        m_log.debug( "wds_srch_text_disp::buttonOnClick");

        String l_onClick = "if( " + elemNameVal() + ".length == 0) "
                         + "{ "
                             //+ "dalert( 'zx1'); "
                             + "openSrch( 'action_find_request.jsp?" + url_args_left() + url_args_right() + "); "
                             //+ "dalert( 'zx2'); "
                         + "} "
                         + "else "
                         + "{ "
                             //+ "dalert( 'zx3'); "
                             + "openSrch( 'action_find_request.jsp?" + url_args_left() + "&" + m_fForceSubmitQueryVar + "=Y" + url_args_right() + "); "
                             //+ "dalert( 'zx4'); "
                         + "} "
                         ;
        return l_onClick;
    }

    /**
     * Returns nothing.
     */
    protected String buttonOnBlur()
    {
        m_log.debug( "wds_srch_base::buttonOnBlur");

        if( m_bRepressValidation)
            return "";
                        
        return " onBlur=\""
             //+ "alert( 'cp0'); "
             //+ "alert( 'cp0a ' + (" + elemNameVal() + ".length > 0)); "
             //+ "alert( 'cp0b ' + (" + elemName() + "_DISP != null)); "
             //+ "alert( 'cp0c ' + (" + elemName() + "_DISP.value.length == 0)); "
               + "if (    (" + elemNameVal() + ".length > 0) "
               + "     && (" + elemName()    + "_DISP != null) "
               + "     && (" + elemNameVal() + " != " + elemName() + "_LAST.value) "
             //+ "     && (" + elemName()    + "_DISP.value.length == 0) "
               + "   ) "
               + "{ "
               + buttonOnClick()
               + "    " + elemName()    + "_LAST.value = ''; "
               + "} "
               + "\" "
               ;
    }

    /**
     * This will render the controls HTML
     */
    public void render()
    throws wds_stream_exception
    {
		if( read_only() != true)
        {
            String l_moreAttr     = getMoreAttrib();
            boolean l_bAddOnBlur  = true;
            
            //=================================================================
            // If this control already had it's onblur set, it is becuase
            // this control is a dependent control of some other control.
            // In that case, changing this should do a page refresh before
            // it automatically pops up the search widget.
            //
            // In other words, the dependency is the dominant behavior
            //=================================================================
            if( l_moreAttr.toUpperCase().indexOf( "ONBLUR") != -1)
                l_bAddOnBlur = false;

            if( l_bAddOnBlur)
                setMoreAttrib ( buttonOnBlur());
			form().out().print( "<table cellspacing=\"0\" class=\"form-display-table\"><tr><td class=\"form-display-cell\" valign=\"center\">");
            super.render();
			//form().out().print( "&nbsp;&nbsp;");
			form().out().print( "</td><td style=\"vertical-align: top; padding-left: 8px;\">");    //&nbsp;&nbsp;");
            //=================================================================
            // DAE: 8/22/05: Behavior changed from input box to textarea for
            // concern ARCHGM:474
            //=================================================================
	        //form().out().print( "<input "
            //                  + "class=\"form-display-value\" "
            //                  + "type=\"text\" "
            //                  + "value=\"" + m_intial_display + "\" "
            //                  + "name=\"" + name() + "_DISP\" "
            //                  + "tabindex=\"-1\" "
            //                  + "size=\"70\" "
            //                  + "onFocus=\"this.blur();\" "
            //                  + "/>");
			form().out().print( "<textarea "
                              + "style=\"overflow:hidden\" "       // hide the scroll bars
                              + "class=\"form-display-value\" "
                              + "name=\"" + name() + "_DISP\" "
                              + "tabindex=\"-1\" "
                              + "cols=\"" + m_iCols + "\" "
                              + "rows=\"" + m_iRows + "\" "
                              + "onFocus=\"this.blur();\" "
                              + "wrap=\"Soft\" "
                              + "/>"
                              + m_intial_display
                              + "</textarea>"
                              );
			form().out().print( "<input "
                              + "type=\"hidden\" "
                              + "name=\"" + name() + "_LAST\" "
                              + "value=\"" + m_intial_display + "\" "
                              + "/>");
			form().out().print( "</td></tr></table>");
        }
        else
            super.render();
    }
    
    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { client_js_csjs( "CheckElemText"); }

    /**
     * This will repress the onBlur event that forces validation of this control
     */
    public void RepressValidation()
    { m_bRepressValidation = true; }

    public String setVal( String s)
    { return super.setVal( s); }

    private    String   m_intial_display     = "";
    protected  boolean  m_bRepressValidation = false;
  //private    boolean  m_bUseTextarea       = true;
    private    int      m_iCols              = 70;
    protected  int      m_iRows              = 2;  // set by Bob L. as reasonable default for now
}
