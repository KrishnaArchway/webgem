package com.wds.html;


import com.wds.utils.*;

//=============================================================================
// ******** NOTE TO AUTHOR OF THIS CLASS: ************
//
// This note was created by David Alexander English of Comspec in an
// effort to point out some dependencides noted in the design.
//
// Email: denglish@comspec-intnl.com.
// Phone: (248) 647-8841  ext 313
//
// ** It is probably no best to use the widget object
// com.wds.html.wds_multi_text.
//
// Instead, it might be better to use com.wds.html.wds_cost_cntr widget.
// This widget is derrived from the wds_text_split widget.  Note how it
// defines the box sizes.  It also will not result in code dependencies
// as described below.
//
// The implementation of the wds_multi_text widget is not self contained
// as all of the other com.wds.html widgets were designed to be.
// Having wds_cost_cntr derrive from wds_text_split as a GENERIC
// implementation results in the box splitting desired feature to be self
// Contained.  Using this approach, it can be added to the WG_WIDGET_TYPES
// for use by the meta data screens.
//
// The issue is the JavaScript at the top of this page: the two functions
// moremainChecks and tabToNext.  The create an unnecessary dependency on
// the widget instance, and the widget instance is dependent on them.
// This is inconsistant with the design of the widget objects in the rest
// of the system.  Widgets should be designed to be self contained, and not
// have such dependecies.  This could complicate code refactoring, and
// general screen design.
//
// I copied the code utilizing the wds_multi_text widget and spent
// significant time debugging it when it did not work due to the
// dependencies.  I am writing this in an effort to save any other
// developers from having this problem.
//
// However, I do not feel that I should alter this particular code because
// of the QA that would need to be done.
//
// I would be available to offer suggestions about how to extend the system
// with widget design.  Feel free to remove this comment if you choose
// to use the wds_multi_text object if you choose to do so.
//=============================================================================

/**
 * This class was created to have multiple inline text fields
 * used as one wds form object.  It will create the text
 * fields with the same name followed by a number which
 * relates to the length of the array passed in for number
 * of text fields and sizes.
 */
public class wds_multi_text extends wds_element
{
    //=========================================================================
    //=========================================================================
    // CONSTRUCTORS
    //=========================================================================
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
     * @param a_sizes     Array of text box sizes
     * @param a_seperator Optional input for .
     *
     * @see   wds_single
     */
    public wds_multi_text( wds_form    a_form
                         , boolean     a_read_only
                         , String      a_text
                         , String      a_name
                         , String      a_val
                         , boolean     a_required
                         , int[]       a_sizes
                         , String      a_seperator)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);
        m_sizes      = a_sizes;
        m_seperator  = a_seperator;
        //m_maxlength = a_size;
    }


    public void render()
    throws wds_stream_exception
    {
        m_log.debug( "wds_multi_text::render: enter");
		
        if( read_only() == true && isNet47Compatible() )
           	form().out().print( "<span class=\"read-only-value\">" + val() + "</span>");
        else
        {
            String l_read_only = "";
         	String l_class     = "";
         	if( required() != false)
         	    l_class = "class=\"required-input\"";
                
        	if( read_only() == true )
        	{
        		l_class     = "class=\"ro-value\"";
        		l_read_only = " readonly=\"readonly\" ";
        	}       
            
            int totalFieldSize = 0;
		 	for (int x=0; x < m_sizes.length; x++) {
                totalFieldSize += m_sizes[x];
            }
            m_log.debug( "Total field size='"+ totalFieldSize +"'");
            m_log.debug( "Field value='"+ val() +"'");
            
            String val = val();
            if(val.length() < totalFieldSize) {
                for(int x = val.length(); x <= totalFieldSize; x++) {
                    val += " ";
                }
            }
            
            for (int x=0; x < m_sizes.length; x++) {
                if( x > 0)
                    form().out().print( m_seperator);
                form().out().print( "<input " + l_class + l_read_only 
                                  + " type=\""	+ m_html_type + "\""
                                  + " name=\""  + name() + x  + "\""
                                  + " value=\"" + val.substring(0,m_sizes[x]) + "\""
                                  + " size=\""  + m_sizes[x]  + "\""
                                  + " maxlength=\""  + m_sizes[x]  + "\""
                                  );
                val = val.substring(m_sizes[x]);
                if( getMoreAttrib().length() > 0) 
                    form().out().print( getMoreAttrib());
                form().out().print( " />");
            }
		}
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.STRING_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the date form element.
     * The text will enforce a fomat of MM/DD/YYYY as specified in the regular expression
     * check in the client side JavaScript <b>CheckElemDate</b> function.
     */
    public void client_js()
    throws wds_stream_exception
    { }

    public void post_form()
    throws wds_stream_exception
    {
        m_log.debug( "wds_multi_text::post_form: enter");
        super.post_form();
    }
    
    protected int[] m_sizes   = null;
    protected int m_maxlength = 0;
    protected String m_seperator = "";
    protected String m_html_type = "TEXT";
}
