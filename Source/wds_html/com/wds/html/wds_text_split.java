package com.wds.html;


import com.wds.utils.*;


/**
 * This class was created to have multiple inline text fields
 * used as one wds form object.  It will create the text
 * fields with the same name followed by a number which
 * relates to the length of the array passed in for number
 * of text fields and sizes.
 */
public class wds_text_split extends wds_element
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
     * @param a_seperator The separator.
     *
     * @see   wds_single
     */
    public wds_text_split( wds_form    a_form
                         , boolean     a_read_only
                         , String      a_text
                         , String      a_name
                         , String      a_val
                         , boolean     a_required
                         , int[]       a_sizes
                         , String      a_seperator
                         , boolean     a_bForceUpper)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);
        m_sizes       = a_sizes;
        m_seperator   = a_seperator;
        m_bForceUpper = a_bForceUpper;
    }
    
    public wds_text_split( wds_form    a_form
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
        m_sizes       = a_sizes;
        m_seperator   = a_seperator;
    }
    
    public void setSizes( int[] a_sizes)
    { m_sizes = a_sizes; }

    public String onKeyUpBefore()
    { return ""; }

    public void render()
    throws wds_stream_exception
    {
        if (m_sizes == null)
            throw new wds_stream_exception ("wds_text_split::render was called without setSizes having been called.");

        m_log.debug( "wds_text_split::render: enter");
		
        int l_totalFieldSize = 0;
		for (int x=0; x < m_sizes.length; x++)
            l_totalFieldSize += m_sizes[ x];

        if(    (val().length() != l_totalFieldSize)
            && (val().length() != 0)
          )
           	form().out().print( "<span class=\"read-only-value\">** WIDGET ERROR: LENGTH MISMATCH: \"" + val() + "\" length " + val().length() + "</span>");
        else if( read_only() == true)
        {
            int l_iOffset = 0;
            if( val().length() != 0)
            {
               	form().out().print( "<span class=\"read-only-value\">");
                for (int x = 0; x < m_sizes.length; ++x)
                {
                    if( x > 0)
                        form().out().print( m_seperator);
                    form().out().print( val().substring( l_iOffset, l_iOffset + m_sizes[ x]));
                    l_iOffset += m_sizes[ x];
                }
           	    form().out().println( "</span>");
            }
        }
        else
        {
            String l_read_only = "";
         	String l_class     = "";
         	if( required() != false)
         	    l_class = " class=\"required-input\" ";
                
        	if( read_only() == true )
        	{
        		l_class     = " class=\"ro-value\" ";
        		l_read_only = " readonly=\"readonly\" ";
        	}       
            
            int l_iOffset = 0;
            for (int x = 0; x < m_sizes.length; x++)
            {
                if( x > 0)
                    form().out().print( m_seperator);
                form().out().print( "<input " + l_class + l_read_only 
                                  + " type=\""	+ m_html_type + "\""
                                  + " name=\""  + name() + x  + "\""
                                  + " value=\"" + (val().length() == 0 ? "" : val().substring( l_iOffset, l_iOffset + m_sizes[ x])) + "\""
                                  + " size=\""  + m_sizes[x]  + "\""
                                  + " maxlength=\""  + m_sizes[x]  + "\""
                                  );

                //=============================================================
                // If it is upper case.
                //=============================================================
                form().out().print( " onChange=\"this.value = this.value.toUpperCase();\" ");

                //=============================================================
                // Add The OnKeyUp Event for this box.
                //=============================================================
                form().out().print( " onKeyUp=\" " 
                                  + onKeyUpBefore() 
                                  + " textSplitOnKeyUp( this");
                if( x != m_sizes.length - 1)
                    form().out().print( ", document." + form().form_name() + "." + name() + (x+1));
                form().out().print( ");\"");
                    
                //=============================================================
                // Add The OnKeyUp Event for this box.
                //=============================================================
                form().out().print( " onFocus=\"textSplitOnFocus( this");
                if( x != m_sizes.length - 1)
                    form().out().print( ", document." + form().form_name() + "." + name() + (x+1));
                form().out().print( ");\"");
                    
                if( getMoreAttrib().length() > 0) 
                    form().out().print( getMoreAttrib());
                form().out().print( " />");
                l_iOffset += m_sizes[ x];
            }
		}
    }

    /**
     * Returns the type of this element
     * @see wds_element
     */
    public int type()
    { return wds_element.TEXT_SPLIT_TYPE; }

    /**
     * This is the client side <b>JavaScript</b> implementation for the split text input
     * validation routine.
     */
    public void client_js()
    throws wds_stream_exception
    {
        if( read_only() == false)
        {
            form().out().println( "var l_ary_" + form().form_name() + "_" + name() + " = new Array ();");
            for( int i = 0; i < m_sizes.length; ++i)
                form().out().println( "l_ary_" + form().form_name() + "_" + name() + ".push( document." + form().form_name() + "." + name() + i + ");");

            form().out().println( "l_str = CheckTextSplit( l_ary_" + form().form_name() + "_" + name() 
	    			                                  + ", document.pst" + form().form_name() + "." + name()
		    		                                  + ", \"" + text() + "\""
                                                      + ", " + (required() == true ? "true" : "false")
                                                      + ");\n"
                                + "if( l_str.length > 0)\n"
                                + "{\n"
                                + "    g_ErrorString += ('' + g_ErrorCount++)  +  ') ' + l_str + '\\n';\n"
                                + "    g_bErrorInForm = true;\n"
                                + "}\n"
                                );
        }
    }

    protected int[]     m_sizes     = null;
    protected String    m_seperator = "";
    protected String    m_html_type = "TEXT";
    private   boolean   m_bForceUpper = false;
}
