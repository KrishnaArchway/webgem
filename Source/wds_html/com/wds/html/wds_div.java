package com.wds.html;


import com.wds.utils.*;


/**
 * This class embodies the single text box input form element.
 * All types of form elements that need a simple &lt;INPUT&gt;
 * tag that has a size and maxlength can use this, and then
 * extend the error checking without having to re-implement the
 * whole class.
 */
public class wds_div extends wds_element
{
	private String id;
	private String content;
	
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
     * @param a_size      The size of the input text box.
     *
     * @see   wds_single
     */
    public wds_div( wds_form    a_form
                   , boolean     a_read_only
                   , String      a_text
                   , String      a_name
                   , String      a_val
                   , boolean     a_required
                   , String 	 id)
    {
        super( a_form
             , a_read_only
             , a_text
             , a_name
             , a_val
             , a_required);
       
        this.id = id;
    }
 
    public void setContent(String content) {
    	this.content = content;
    }
    
    public void render()
    throws wds_stream_exception
    {
    	form().out().println("<div id=\"" + id + "\" ");
        m_log.debug( "wds_text::render: enter");
		
            	
        if( getMoreAttrib().length() > 0) {
        	form().out().print( getMoreAttrib());
        }
		form().out().println( ">"); 
		if(content != null) {
			form().out().println(content);
		}
		form().out().println("</div>");
    } 
}
