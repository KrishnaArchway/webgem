package com.wds.html;


/**
 * This is a class that wraps all of the information needed to specify an
 * added <b>button</b> to this form.  The method <b>addButton</b> is called
 * directly, and the users may never need to know about this class.
 */
public class wds_frm_button extends Object
{
    /**
     * Constructor to set 3 of the 5 memeber variables.
     *
     * @param a_name The name of the button in the <b>HTML &lt;INPUT&gt;</b> tags.
     * @param a_pic  The image used as the button.
     * @param a_page This is the URL that the form will submit to when pressed.  You may use the
     *               <b>wds_form.action()</b> to preserve the forms intial action during construction.
     */
    public wds_frm_button( String a_name
                    , String a_pic
                    , String a_page)
    {
        m_name    = a_name;
        m_pic     = a_pic;
        m_page    = a_page;
        m_alt     = "";
        m_onClick = "";
    }

    /**
     * Constructor to set 4 of the 5 memeber variables.
     *
     * @param a_name The name of the button in the <b>HTML &lt;INPUT&gt;</b> tags.
     * @param a_pic  The image used as the button.
     * @param a_page This is the URL that the form will submit to when pressed.  You may use the
     *               <b>wds_form.action()</b> to preserve the forms intial action during construction.
     * @param a_alt  Text to put in the <b>alt</b> attribute of the <b>HTML &lt;image&gt;</b> used to render the button.
     */
    public wds_frm_button( String a_name
                    , String a_pic
                    , String a_page
                    , String a_alt)
    {
        m_name    = a_name;
        m_pic     = a_pic;
        m_page    = a_page;
        m_alt     = a_alt;
        m_onClick = "";
    }

    /**
     * Constructor to set 4 of the 5 memeber variables.
     *
     * @param a_name    ** Ignored if a_onClick is not a blank string
     * @param a_pic     The image used as the button.
     * @param a_page    ** Ignored if a_onClick is not a blank string
     * @param a_alt     Text to put in the <b>alt</b> attribute of the <b>HTML &lt;image&gt;</b> used to render the button.
     * @param a_onClick <b>JavaScript</b> to execute if this button is pressed.
     */
    public wds_frm_button( String a_name // Ignored if a_onClick is not a blank string
                    , String a_pic
                    , String a_page // Ignored if a_onClick is not a blank string
                    , String a_alt
                    , String a_onClick)
    {
        m_name    = a_name;
        m_pic     = a_pic;
        m_page    = a_name;
        m_alt     = a_alt;
        m_onClick = a_onClick;
    }

    /**
     * Accessor to the form buttons name
     */
    public String name()
    { return m_name; }

    /**
     * Accessor to the form buttons image
     */
    public String pic()
    { return m_pic; }

    /**
     * Accessor to the form buttons action URL
     */
    public String page()
    { return m_page; }

    /**
     * Accessor to the form buttons alt attribute text
     */
    public String alt()
    { return m_alt; }

    /**
     * Accessor to the form buttons onClick <b>JavaScript</b>
     */
    public String onClick()
    { return m_onClick; }

    private String m_name;
    private String m_pic;
    private String m_page;
    private String m_alt;
    private String m_onClick;
}
