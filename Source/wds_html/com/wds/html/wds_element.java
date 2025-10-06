package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;
import org.apache.log4j.Logger;


/**
 * This is a bass class from which all other defined form elements
 * must be derrived.  It provides data memeber for the common data
 * and data methods for common operations.
 * <p>
 * Any features which are common to all text elements should be implemented
 * here.  Any abstract method interfaces (which may be overridden)
 * should be implemented here to provide a genric attribte to all
 * form elements.
 */
public class wds_element extends wds_logging
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================
    //=========================================================================
    // Constructors
    //=========================================================================
    /**
     * This initializes the base class.  It has six required input parameters
     * that are common to all form elements:
     *
     * @param a_form      The <b>wds_form</b> object that this form element was added to.
     * @param a_read_only Specifies weather this is a <b>Read Only</b> form element.  If it is, then the elements must only be <em>shown</em> and not provide an <b>INPUT</b> tag.
     * @param a_text      The text label for the HTML input form element
     * @param a_name      The name attribute for the generated input form element(s) used in rendering this form.  If multiple elements are used, then the names will have appendages at the end making each form element unique internally.
     * @param a_val       If read only, then the key of the value or the value that is to be displayed.  If not read only, then the value attribue(s) for tye defined HTML INPUT element(s).
     * @param a_required  If <b>true</b> then the user must enter a value in this field to submit the form.
     */
	public wds_element( wds_form    a_form
	                  , boolean     a_read_only
	                  , String      a_text
	                  , String      a_name
	                  , String      a_val
	                  , boolean     a_required)
	{
        super( "com.wds.html.wds_element");
        
        setNet47Compatible( a_form.isNet47Compatible() );
		m_form      = a_form;
		m_read_only = a_read_only;
		m_text      = a_text;
		m_name      = a_name.toUpperCase();
		setVal( a_val );
		m_required  = a_required;
        m_moreAttrib = "";
	}

    //=========================================================================
    // Methods
    //=========================================================================
    /**
	 * @return Returns the allCols.
	 */
	public boolean isAllCols() {
		return m_allCols;
	}

	/** 
	 * @param allCols The allCols to set.
	 */
	public void setAllCols(boolean a_allCols) {
		m_allCols = a_allCols;
	}

    public void renderChangeMsg()
    throws wds_stream_exception
    {
        if(    (m_form.bShowChanges())
            && (m_changeMsg.length() > 0))
            m_form.out().println( "<span class=\"old-changed-values-text\">" + m_changeMsg + "</span>");
    }
    
    public String  getChangeMsg()
    { return m_changeMsg; }

    public void    setChangeMsg( String s)
    { m_changeMsg = s; }
    
    //public String getChangeMsg()
    //{ return m_changeMsg; }
    
    public String decodeValue( String a_code)
    {
        m_log.debug( "wds_element::decodeValue( '" + a_code + "')");
        if(   (a_code == null)
           || (a_code.equals( "")))
            return m_blankChangedValue;
            
        return a_code;
    }
    
    public boolean isTagNoHidden()
    {
        if(    (type() == wds_element.FRM_TEXT_TYPE)
            || (type() == wds_element.FRM_SEPARATOR)
            || (type() == wds_element.TRANSPARENT_TYPE)
            || (type() == wds_element.HIDDEN_TYPE)
          )
            return false;

        return true;
    }
    
    public boolean isTag()
    {
        if(    (type() == wds_element.FRM_TEXT_TYPE)
            || (type() == wds_element.FRM_SEPARATOR)
            || (type() == wds_element.TRANSPARENT_TYPE)
          )
            return false;

        return true;
    }
    
    public void setLoadedValue( String s)
    { 
        m_log.debug( "wds_element::setLoadedValue( '" + s + "')");
        m_loadedValue = wds_utils.regex_replace( s, "\"", "&quot;");
        m_bLoadedValue = true;
    }

    public void setAppend()
    { m_bAppend = true; }

    public boolean isAppended()
    { return m_bAppend; }
    
    /**
     * Set the compatible flag to indicate if we should worry about 
     * being compatible with older browser versions
     */
    public void setNet47Compatible( boolean b)
    { m_bNet47Compatible = b; }
    
    /**
     * Returns true if the Compatible flag is true indicating that we want to stay compatible
     * with older browser versions.
     */
    public boolean isNet47Compatible()
    { return m_bNet47Compatible; }

    //=========================================================================
    // Accessors
    //=========================================================================
    /**
     * Accessor to get the <b>val</b> specified for this form element.
     * @return The <b>val</b> of this form element.
     */
    public     String      val()
    { return m_val; }

    public void dump( wds_stream a_out, String s)
    throws wds_stream_exception
    {
        a_out.println( "---------------------------------------------");
        a_out.println( "wds_element:       " + s);
        a_out.println( "m_read_only:       " + m_read_only);
        a_out.println( "m_text:            " + m_text);
        a_out.println( "m_name:            " + m_name);
        a_out.println( "m_val:             " + m_val);
        a_out.println( "m_required:        " + m_required);
        a_out.println( "m_moreAttrib:      " + m_moreAttrib);
        a_out.println( "m_style:           " + m_style);
    }

    /**
     * Accessor to get the help text specified for this form element's wigit
     * How the help text is actually displayed is determined by the <b>wds_form</b> object that this element is being added to.
     * @return The help tesxt of this form element.
     */
    public String getWidgetText()
    { return m_widgetText; }

    /**
     * Data Accessor to set the help_text for this form element's wigit

    */
    public void setWidgetText( String s)
    { m_widgetText = s; }

    /**
     * Accessor to get the help text specified for this form element.
     * How the help text is actually displayed is determined by the <b>wds_form</b> object that this element is being added to.
     * @return The help text of this form field.
     */
    public String getHelpText()
    { return m_helpText; }

    /**
     * Data Accessor to set the help_text for this form element

    */
    public void setHelpText( String s)
    { m_helpText = s; }

    /**
     * Data Accessor to set the TabIndex information specific to this object.
     */
    public void setTabIndex( int i)
    { m_tabIndex = i; }

    /**
     * Data Accessor to set the MoreAttrib information specific to this object.
     */
    public void setMoreAttrib( String s)
    { m_moreAttrib = s; }

    /**
     * Data Accessor to get the MoreAttrib information specific to this object.
     * @return MoreAttrib value.
     */
    public String getMoreAttrib()
    //protected String getMoreAttrib()
    { return m_moreAttrib; }

    /**
     * Data Accessor to set the Style information specific to this object.
     */
    public void setStyle( String s)
    { m_style = s; }

    /**
     * Data Accessor to get the Style information specific to this object.
     * @return Style value.
     */
    protected String getStyle()
    { return m_style; }

    /**
     * This is a function that all derriving classes can overload if they want
     * to render any client side java script for the defined element.  By default
     * behavior is no java script generated.
     * <p>
     * Any output will be written to the m_form.out() strem specified in the
     * wds_form object construction
     *
     * @see wds_form
     */
    public void client_js()
    throws wds_stream_exception
    { }

    /**
     * This is a function that all derriving classes can overload if they want
     * to render any <b>HTML</b> elements to implement the defined form element.
     * By default behavior is nothing added to the output stream.
     * <p>
     * Any output in derriving classes will be written to the m_form.out() stream
     * specified in the wds_form object construction.
     *
     * @see wds_form
     */
    public void render()
    throws wds_stream_exception
    { }

    /**
     * This is a function that all derriving classes can overload if they want
     * to render any <b>HTML HIDDEN &lt;INPUT&gt;</b> elements to implement the
     * post version of the form element.
     * <p>
     * Any output in derriving classes will be written to the m_form.out() stream
     * specified in the wds_form object construction.
     *
     * @see wds_form
     */
    public void post_form()
    throws wds_stream_exception
    {
        m_log.debug( "wds_element::post_form: enter");
        if( m_bLoadedValue)
	    m_form.out().print( "<input type=\"hidden\" name=\"I_"
		                  + m_name
		                  + "\" value=\""
                          + m_loadedValue
                          + "\" />");
	    m_form.out().print( "<input type=\"hidden\" name=\""
		                  + m_name
		                  + "\" value=\""
                          + m_val
                          + "\" />");
    }

    /**
     * Specifies weather this form element is <b>Read Only</b>.  When a form
     * element is a <b>Read Only</b> state, the form will only display the value
     * either directly or indirectly in the case of a code-description based
     * control such as a drop down list implementations such as wds_sel_query.
     * @return <b>true</b> if the element is <b>Read Only</b>, else <b>false</b>.
     */
    public boolean read_only()
    { return m_read_only; }

    public void set_read_only()
    { m_read_only = true; }

    /**
     * Specifies weather this form element is <b>Required</b>.  When a form
     * element is a <b>Required</b> state, the form will not allow submission
     * until the element has had some data input that passed the validation for
     * the particular type of control.  For example, a valid date formate in the
     * <b>wds_date</b> class.
     * @return <b>true</b> if the element is <b>Required</b>, else <b>false</b>.
     */
    public boolean required()
    { return m_required; }

    /**
     * This is the <b>Label</b> for the form element.  When we use the
     * <b>wds_form</b> object to render the form, each <b>HTML</b> input
     * element will be labled with this text.
     * @return The form element label text.
     */
    public String  text()
    { return m_text; }

    /**
     * This <b>HTML name</b> attribute for whatever <b>HTML &lt;INPUT&gt;</b>
     * tags are used.  Note that it may be a <b>HTML &lt;SELECT&gt;</b> or
     * a <b>HTML &lt;TEXTAREA&gt;</b> tag: all of those need a <b>NAME</b>
     * attribute for easy <b>JavaScript</b> referencing of the object in the
     * document object model on the client side.
     * @return The form element name.
     */
    public String  name()
    { return m_name; }

    /**
     * Call this method to force the element to be hidden.
     */
    public void MakeHidden()
    { m_bMakeHidden = true; }

    /**
     * Call this method to see if the element was made hidden.
     */
    public boolean isMadeHidden()
    { return m_bMakeHidden; }

    public void prefixName( String a_prefix)
    {
        m_name = a_prefix + "_" + m_name;
    }
    /**
     * This is an integer that specifies what type of control this is.
     * This will be overloaded by all derriving classes.  Each class will need
     * to provide a number uniqe to it.  This is currently co-ordinated via
     * defined constants in the <b>wds_element</b> form element base class.
     * @return The form element name.
     * @see wds_element
     */
    public int type()
    { return -1; }

    /**
     * The complete DOM reference code to the post form element object as specified by
     * the forms name and the elements name.
     * @return The DOM reference object for this form element.
     * @see wds_form
     * @see wds_element
     */
    public String pstElemName()
    { return "document.pst" + m_form.form_name() + "." + m_name; }

    /**
     * The complete DOM reference code to the post form element's value as specified by
     * the forms name and the elements name.
     * @return The DOM reference object for this form element's value.
     * @see wds_form
     * @see wds_element
     */
    public String pstElemNameVal()
    { return "document.pst" + m_form.form_name() + "." + m_name + ".value"; }

    /**
     * The complete DOM reference code to the form element object as specified by
     * the forms name and the elements name.
     * @return The DOM reference object for this form element.
     * @see wds_form
     * @see wds_element
     */
    public String elemName()
    { return "document." + m_form.form_name() + "." + m_name; }

    /**
     * The complete DOM reference code to the form element's value as specified by
     * the forms name and the elements name.
     * @return The DOM reference object for this form element's value.
     * @see wds_form
     * @see wds_element
     */
    public String elemNameVal()
    { return "document." + m_form.form_name() + "." + m_name + ".value"; }

    public final static int STRING_TYPE         = 0;
    public final static int DIGITS_TYPE         = 1;
    public final static int FLOATS_TYPE         = 2;
    public final static int OPTIONS_TYPE        = 3;
    public final static int YES_NO_TYPE         = 4;
    public final static int LIKE_TYPE           = 5;
    public final static int HIDDEN_TYPE         = 6;
    public final static int DATE_TYPE           = 7;
    public final static int CHECK_BOX_TYPE      = 9;
    public final static int PASSWORD_TYPE       = 10;
    public final static int SELECTION_TYPE      = 11;
    public final static int TEXTAREA_TYPE       = 12;
    public final static int QUERY_SET_TYPE      = 13;
    public final static int PHONE_NUM_TYPE      = 14;
    public final static int EMAIL_ADDR_TYPE     = 15;
    public final static int FRM_TEXT_TYPE       = 16;
    public final static int RADIO_TYPE          = 17;
    public final static int CHECK_BOX_SIN_TYPE  = 20;
    public final static int TRANSPARENT_TYPE    = 21;
    public final static int CB_VALUES           = 22;
    public final static int TRI_STATE           = 23;
    public final static int SQL_LIKE            = 24;
    public final static int UC_STRING_TYPE      = 25;
    public final static int MONEY_TYPE          = 26;
    public final static int U_CONTAINS_LIKE     = 27;
    public final static int SRCH_ALPHNUM_TYPE   = 28;
    public final static int SRCH_INT_TYPE       = 29;
    public final static int PERCENT_TYPE        = 30;
    public final static int SRCH_TEXT_TYPE      = 31;
    public final static int SRCH_TEXT_DISP_TYPE = 32;
    public final static int SQL_UCONT_LIKE      = 33;
    public final static int FILE_TYPE           = 34;
    public final static int FRM_SEPARATOR       = 35;
    public final static int STRING_UCASE_TYPE   = 36;
    public final static int RCHECK_BOX_TYPE     = 37;
    public final static int CB_VALUES_ALL       = 38;
    public final static int COST_CENTER         = 39;
    public final static int TEXT_SPLIT_TYPE     = 40;

    /**
     * Use this method to set the Value for the element .... should use setValSafe
     * 
     */
    public  String  setVal( String s)
    {
        m_val = s.replaceAll( "\"", "&quot;" );
        //m_val = s;
        return m_val;
    }

    /**
     * This is a rarely use member function in case we want to render the client
     * side java into a string instead of the wds_stream object used most of the time
     *
     * @param l_js_func The name of a <b>Client Side JavaScript</b> function that
     *        will validate the input elements submission against the form element type.
     */
    public String client_js_csjs_str( String l_js_func)
    {
//Added by Shrinivas on 25-06-2008    	
    	String m_text_hidden="";
    	if(m_text==null || m_text.equals(""))
    		m_text_hidden = getM_text_hidden();
    	else
    		m_text_hidden = m_text;
//Ended by Shrinivas on 25-06-2008    	
        if( read_only() == false)
        {
            String l_str = "l_str = " + l_js_func + "( document."
				         + m_form.form_name()
				         + "."
				         + m_name
				         + ", document.pst"
				         + m_form.form_name()
				         + "."
				         + m_name
				         + ", "
				         + "\"" + m_text_hidden + "\", "   //m_text is replaced by m_hidden_text
                         + m_required
                         + ");\n"
                         + "if( l_str.length > 0)\n"
                         + "{\n"
                         + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                         + "    g_bErrorInForm = true;\n"
                         + "}\n"
                         ;

            return l_str;
        }

        return "";
    }

    public void setPopupHelpText( String s)
    { m_popupHelpText = s; }

    public String getPopupHelpText()
    { return m_popupHelpText; }
    
    /**
     * Returns true if this is a not a data elements but is
     * an element that is used for form display.  By default
     * it is not.
     */
    public boolean isSeparator()
    { return false; }

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================

    /**
     * This allows us to provide a common way to extend the <b>wds_text</b> object by
     * specifiying a custom <b>Client Side JavaScript</b> validation fuction.
     *
     * @param l_js_func The name of a <b>Client Side JavaScript</b> function that
     *        will validate the input elements submission against the form element type.
     */
    protected void client_js_csjs( String l_js_func)
    throws wds_stream_exception
    {
        m_form.out().print( client_js_csjs_str( l_js_func));
    }

    /**
     * Ocasionally we might want to change a form elements value at a time other
     * the construction.  This is not ordinarily done, however.
     *
     * @param s The new value: Please note that it is not validated.
     */
    protected  wds_form    m_form       = null;
    protected  int         m_tabIndex   = 0;
    protected  String      m_widgetText   = "";
    protected  String      m_helpText   = "";

    /**
     * This will return the form object that was passed into the constrcutor
     * object of the derriving form element implementation.
     */
    protected  wds_form    form()            { return m_form; }

    protected  static final String  m_blankChangedValue     = "&nbsp;&nbsp;&nbsp;&nbsp;";
  //protected  static final String  m_blankChangedValue     = "[NULL]";
    protected  static final String  m_dependentChangedValue = "Changed";
    
    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
	// if allCols is true, the element will be in two table cells. 
	// that is colspan="2" without showing element name.
	private    boolean     m_allCols    = false;
	
    private    boolean     m_read_only  = false;
    private    String      m_text       = "";
    private    String      m_name       = "";
    private    String      m_val        = "";
    private    boolean     m_required   = false;

    private    boolean     m_bAppend    = false;

    private    String      m_moreAttrib = "";
    private    String      m_style      = "";
    
    private    boolean     m_bLoadedValue = false;
    private    String      m_loadedValue = "";
    
    private    boolean     m_bMakeHidden = false;
    
    private    String      m_popupHelpText = "";
    
    private    String      m_changeMsg = "";
    
    private    boolean     m_bNet47Compatible = true; // set by constructor from wds_form
    
//  Added by Shrinivas while New Item Setup
	private   String	   m_text_hidden="";
	
	/**
	 * @return Returns the m_text_hidden.
	 */
	public String getM_text_hidden ()
	{
		return m_text_hidden;
	}

	
	/**
	 * @param m_text_hidden The m_text_hidden to set.
	 */
	public void setM_text_hidden ( String m_text_hidden )
	{
		this.m_text_hidden = m_text_hidden;
	}
//	Ended by Shrinivas
	
}
