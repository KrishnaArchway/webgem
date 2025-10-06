package com.wds.html;


import org.apache.log4j.Logger;
import com.wds.utils.*;
import org.apache.log4j.Logger;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;

import java.io.*;
import java.util.*;

/**
 * This class encapsulates all of the information needed to fully
 * generate an <b>HTML form</b>.  Primarily, it has a Vector of form
 * elements that are know to derrive from wds_element.  That way we
 * can polymorphically create the forms by allowing each element to
 * specify what Java Script and <b>HTML &lt;INPUT&gt;</b> elements make
 * up the form element.
 */
public class wds_form extends wds_logging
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
     * Constructor
     *
     * @param a_out        The wds_stream that is used as the page rendering stream for a JSP page processing a request.
     * @param a_form_name  The name of the form HTML attribute.
     * @param a_action     The name of the processing URL for the form
     * @see   wds_stream
     */
    public wds_form ( wds_stream   a_out
                    , String      a_form_name
                    , String      a_action)
    {
        super( "com.wds.html.wds_form");
        m_out                = a_out;
        m_wds_instr          = new wds_instr( m_out);
        m_form_name          = a_form_name;
        m_action             = a_action;
        m_list               = new LinkedList();
        m_buttons            = new LinkedList();
        try
        {
            m_bIsWebGem = !properties().default_skin_dir().equals( "gm_main");
        }
        catch( wds_properties_exception e)
        { }
    }

    public int numberOfElementsInForm()
    { return m_list.size(); }

    public void create_from_request( javax.servlet.http.HttpServletRequest a_request)
    {
        m_log.debug( "wds_form::crate_from_request");
        Enumeration l_enum = a_request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name  = (String)l_enum.nextElement();
            String l_arg_value = a_request.getParameter( l_arg_name);
            add( new wds_hidden( this, l_arg_name, l_arg_value));
        }
    }

    public void load_request( wds_hash a_hash)
    {
        m_log.debug( "wds_form::load_request( wds_hash l_hash)");
        for( int i = 0; i < m_list.size(); i++)
        {
            wds_element l_elem = (wds_element)m_list.get( i);
            if( l_elem.type() != wds_element.TRANSPARENT_TYPE)
            {
                m_log.debug( "wds_form::load_request: check: " + l_elem.name());
                if( a_hash.exists( l_elem.name()))
                {
                    m_log.debug( "wds_form::load_request: loading: " + a_hash.get( l_elem.name()));
                    l_elem.setVal( a_hash.get( l_elem.name()));
                }
            }
        }
    }

    public void load_request( javax.servlet.http.HttpServletRequest a_request)
    {
        m_log.debug( "wds_form::load_request");
        for( int i = 0; i < m_list.size(); i++)
        {
            wds_element l_elem = (wds_element)m_list.get( i);
            if( l_elem.type() != wds_element.TRANSPARENT_TYPE)
            {
                m_log.debug( "wds_form::load_request: check: " + l_elem.name());
                if( a_request.getParameter( l_elem.name()) != null)
                {
                    m_log.debug( "wds_form::load_request: loading: " + a_request.getParameter( l_elem.name()));
                    l_elem.setVal( a_request.getParameter( l_elem.name()));
                }
            }
        }
    }

    public void load_request( javax.servlet.http.HttpServletRequest a_request
                            , wds_query                             a_matrix_old
                            )
    throws wds_form_exception
    {
        m_log.debug( "wds_form::load_request");
        ListIterator l_listItr = m_list.listIterator();
        int          l_iColIdx = 0;
        int          l_row     = 0;
        while(l_listItr.hasNext())
        {
            wds_element l_elem = (wds_element)l_listItr.next();
            if( l_elem.isTag())
            {
                m_log.debug( "wds_form::load_request: check: " + l_elem.name());
                if( a_request.getParameter( l_elem.name()) == null)
                    throw new wds_form_exception( "** UNEXPECTED: wds_form::load_request: "
                                                + l_elem.name()
                                                + " is not a form element in this form");
                String l_val = a_request.getParameter( l_elem.name());
                if( l_val.equals( wds_form.f_null_option))
                    l_val = "";
                l_elem.setVal( l_val);
                m_log.debug( "wds_form::load_request: Comparing: "
                           + l_val
                           + " and "
                           + a_matrix_old.col( l_row, l_iColIdx).getNullableString()
                           );
                if( !l_val.equals( a_matrix_old.col( l_row, l_iColIdx).getNullableString()))
                {
                    m_log.debug( "wds_form::load_request: decodeValue( " + a_matrix_old.col( l_row, l_iColIdx).getString() + ")");
                    l_elem.setChangeMsg( l_elem.decodeValue( a_matrix_old.col( l_row, l_iColIdx).getString()));
                }
                l_iColIdx++;
            }
            if( l_iColIdx >= a_matrix_old.num_cols())
            {
                ++l_row;
                l_iColIdx = 0;
            }
        }
    }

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
    // Members
    //=========================================================================
    /**
     * This is a public member variable where extra js can be attached to the
     * form and will be put at the end of all of the form element specific
     * generated java script.  It may compare values in the <b>pst</b> form
     * becuase they would have already been processed by the form element
     * specific client side java script, and are guaranteed to be safe if
     * g_ErrorCount is zero in the generated java script form processing function.
     */
    public  String       m_extra_js           = "";

    //=========================================================================
    // Accessors
    //=========================================================================

    public void dump( wds_stream a_out, String s)
    throws wds_stream_exception
    {
        a_out.print( htmlDump( s));

        //String l_form_name = "FORM :" + form_name();
        //a_out.println( l_form_name);
        //a_out.println( "m_form_name:          " + m_form_name);
        //a_out.println( "m_action:             " + m_action);
        //a_out.println( "m_bStackButtons:      " + m_bStackButtons);
        //a_out.println( "m_required_symbol:    " + m_required_symbol);
        //a_out.println( "m_adjacent:           " + m_adjacent);
        //a_out.println( "m_submit_button_text: " + m_submit_button_text);
        //a_out.println( "m_border:             " + m_border);
        //for( int i = 0; i < m_list.size(); ++i)
        //{
        //    wds_element l_elem = (wds_element)m_list.get( i);
        //    l_elem.dump( a_out, l_form_name + " (" + i + ")");
        //}
    }

    public String htmlDump( String s)
    throws wds_stream_exception
    {
        wds_stream l_out = new wds_sstream ();
        String l_form_name = "FORM :" + form_name();

        l_out.println( "<h3>" + l_form_name + "</h3>");
        l_out.println( "<span class=\"table-dump\">");
        l_out.println( "<table cellspacing=\"0\">");
        l_out.println( "<tr><th>m_form_name</th><td>"          + m_form_name          + "</td></tr>");
        l_out.println( "<tr><th>m_action</th><td>"             + m_action             + "</td></tr>");
        l_out.println( "<tr><th>m_bStackButtons</th><td>"      + m_bStackButtons      + "</td></tr>");
        l_out.println( "<tr><th>m_required_symbol</th><td>"    + m_required_symbol    + "</td></tr>");
        l_out.println( "<tr><th>m_adjacent</th><td>"           + m_adjacent           + "</td></tr>");
        l_out.println( "<tr><th>m_submit_button_text</th><td>" + m_submit_button_text + "</td></tr>");
        l_out.println( "<tr><th>m_border</th><td>"             + m_border             + "</td></tr>");
        l_out.println( "</table>");
        l_out.println( "</span>");

        l_out.println( "<br/>");

        l_out.println( "<span class=\"table-dump\">");
        l_out.println( "<table cellspacing=\"0\">");
        l_out.println( "<tr>");
        l_out.println( "<th>Order</th>");
        l_out.println( "<th>Name</th>");
        l_out.println( "<th>Value</th>");
        l_out.println( "<th>Type</th>");
        l_out.println( "<th>R/O</th>");
        l_out.println( "<th>Required</th>");
        l_out.println( "<th>Change Msg</th>");
        l_out.println( "</tr>");
        for( int i = 0; i < m_list.size(); ++i)
        {
            l_out.println( "<tr>");
            wds_element l_elem = (wds_element)m_list.get( i);
            l_out.println( "<td>" + i + "</td>");
            l_out.println( "<td>" + l_elem.name() + "</td>");
            l_out.println( "<td>" + l_elem.val() + "</td>");
            l_out.println( "<td>" + l_elem.type() + "</td>");
            l_out.println( "<td>" + l_elem.read_only() + "</td>");
            l_out.println( "<td>" + l_elem.required() + "</td>");
            l_out.println( "<td>" + l_elem.getChangeMsg() + "</td>");
            l_out.println( "</tr>");
        }
        l_out.println( "</table>");
        l_out.println( "</span>");

        return l_out.str();
    }

    /**
     * The returns the linked list for form elements that have been added
     * to this form via the <b>add</b> method of this object.
     */
    public  LinkedList list()
    { return m_list; }

    /**
     * This sets the attribute <b>StackButtons</B>.
     * @param b <b>true</b> if the buttons are to be laid out vertically (stacked)
     * or <b>false</b> if they are to be laid out horizontally.
     */
    public void setStackButtons(     boolean b) { m_bStackButtons      = b; }

    /**
     * This will prepend all of the form element lables with the string
     * specified in the argument if the element being rendered is required.
     * <p>
     * This is in addition to the different classes specified for required
     * vs. optional form elements.
     *
     * @param s The string that will be prepended to the form element lable (text).
     *          and example of this might be &lt;span class="required-symbol"&gt;X&lt;span&gt;
     */
    public void setRequiredSymbol(   String  s) { m_required_symbol    = s; }

    /**
     * This spcified is the attribute is to use a one column or two column
     * approach to rendering the form.
     *
     * @param b <b>true</b> means that two columns will be used for each
     * from element in the form.  The left cell will have the form <b>text</b>
     * and the right cell will have the form <b>HTML &lt;INPUT&gt;</b> tags
     * used to render the form element.  <b>false</b> will divid the cells
     * into two seperate rows: The first will contain the label (text) and the
     * second will have the form <b>HTML &lt;INPUT&gt;</b> tags used to render
     * the form element.
     */
    public void setAdjacent(         boolean b) { m_adjacent           = b; }

    /*
     * If the default form submit is used (as oppesed by overriding the default
     * button via the <b>addButton</b> method) then the text used on the button
     * will be the text passed in here.
     *
     * @param s The submit button text.
     */
    public void setSubmitButtonText( String  s) { m_submit_button_text = s; }

    /**
     * This will set the border of the table surronding the form.  This should
     * only be used for debugging, as styles should define any border attributes
     * for the form generated in cases other then debug.
     */
    public void setBorder(           int     i) { m_border             = i; }

    /**
     * This returns the <b>action</b> URL specified as the processing URL
     * for the form when submit is pressed.  Please note that when <b>addButton</b>
     * is used as an alternative, that the URL specified for the added button
     * will override the action specified in the <b>wds_form</b> construtor.
     *
     * @return The <b>action</b> associated with the rendered form.  This may be
     * overriden by using the <b>addButton</b> object method.
     */
    public String action()
    { return m_action; }

    /**
     * This ill add a form element to the m_list linked list that contains
     * all of the wds_element (form elements) added to this form.
     *
     * @param a_elem a <b>wds_element</b> derrived class that is a form element of
     *              this form.
     */
    public void add( wds_element a_elem)
    {
        if( !a_elem.isSeparator())
            m_num_displyed++;
        m_list.add( m_list.size(), a_elem);
        //return a_elem;
    }

    public int num_displyed()
    { return m_num_displyed; }

    /**
     * This ill add a form element to the m_list linked list that contains
     * all of the wds_element (form elements) added to this form.
     *
     * @param a_elem a <b>wds_element</b> derrived class that is a form element of
     *              this form.
     */
    //public void add( String a_prefix, wds_element a_elem)
    //{
    //    a_elem.prefixName( a_prefix);
    //    m_list.add( m_list.size(), a_elem);
    //}

    public wds_element get_element( int a_idx)
    {
        wds_element l_elem = (wds_element)m_list.get( a_idx);
        return l_elem;
    }

    /**
     * This will load a grid with values from the wds_query object.
     * There has to be the same number of columns as there is number
     * of form elements in the form.
     */
    public void load_grid_values( wds_query a_query)
    throws wds_form_exception
    {
        if( m_list.size() != a_query.num_rows() * a_query.num_cols())
            throw new wds_form_exception( "wds_form::load_grid_values: NUMBER OF FORM ELEMENTS ("
                                        + m_list.size()
                                        + ") DOES NOT MATCH COLUMNS IN MATRIX ("
                                        + a_query.num_rows()
                                        + " x "
                                        + a_query.num_cols()
                                        );

        int l_iCount = 0;
        for( int l_row = 0; l_row < a_query.num_rows(); ++l_row)
        {
            for( int l_col = 0; l_col < a_query.num_cols(); ++l_col)
            {
                wds_element l_elem = get_element( l_iCount++);   
                m_log.debug("Element Value : " + a_query.col( l_row, l_col).getString());
                l_elem.setVal( a_query.col( l_row, l_col).getString());
            }
        }
    }

    /**
     * This will load a grid with values from the wds_query object.
     * There has to be the same number of columns as there is number
     * of form elements in the form.
     */
    public void load_grid_values( wds_query a_new_matrix, wds_query a_old_matrix)
    throws wds_form_exception
    {
        if( m_list.size() != a_new_matrix.num_rows() * a_new_matrix.num_cols())
            throw new wds_form_exception( "wds_form::load_grid_values2: NUMBER OF FORM ELEMENTS ("
                                        + m_list.size()
                                        + ") DOES NOT MATCH COLUMNS IN MATRIX ("
                                        + a_new_matrix.num_rows()
                                        + " x "
                                        + a_new_matrix.num_cols()
                                        );

        int l_iCount = 0;
        for( int l_row = 0; l_row < a_new_matrix.num_rows(); ++l_row)
        {
            for( int l_col = 0; l_col < a_new_matrix.num_cols(); ++l_col)
            {
                wds_element l_elem = get_element( l_iCount++);
                l_elem.setVal( a_new_matrix.col( l_row, l_col).getString());

                if( !a_new_matrix.col( l_row, l_col).getNullableString().equals( a_old_matrix.col( l_row, l_col).getNullableString()))
                {
                    m_log.debug( "wds_form::load_grid_values2: decodeValue( " + a_old_matrix.col( l_row, l_col).getString() + ")");
                    l_elem.setChangeMsg( l_elem.decodeValue( a_old_matrix.col( l_row, l_col).getString()));
                }
            }
        }
    }

    public void load_values_by_column( wds_query a_query)
    throws wds_form_exception
    {
        load_values_by_column( a_query, 0, 0);
    }

    public void load_values_by_column( wds_query a_query, int a_row)
    throws wds_form_exception
    {
        load_values_by_column( a_query, a_row, 0);
    }

    public void load_values_by_column( wds_query a_query, int a_row, int a_list_offset)
    throws wds_form_exception
    {
        for( int i = a_list_offset; i < m_list.size(); ++i)
        {
            wds_element l_elem = get_element( i);

            if( l_elem.isTag())
            {
                if( !a_query.col_exists( l_elem.name()))
                    throw new wds_form_exception ("** UNEXPECTED: wds_query object does not contain column " + l_elem.name());

                l_elem.setVal( a_query.col( a_row, l_elem.name()).isNull()
                             ? ""
                             : a_query.col( a_row, l_elem.name()).getString());
            }
        }
    }

    public void load_values( wds_query a_query)
    {
        load_values( a_query, 0, 0);
    }

    public void load_values( wds_query a_query, int a_row)
    {
        load_values( a_query, a_row, 0);
    }

    public void load_values( wds_query a_query, int a_row, int a_list_offset)
    {
        int l_iCount = 0;
        for( int i = a_list_offset; i < m_list.size(); ++i)
        {
            wds_element l_elem = get_element( i);
            if( l_elem.isTag())
            {
                l_elem.setVal( a_query.col( a_row, l_iCount).isNull()
                             ? ""
                             : a_query.col( a_row, l_iCount).getString());
                l_iCount++;
                //l_elem.setLoadedValue( a_query.col( a_row, l_iCount++).getString());
            }
        }
    }

    /**
     * This function is used to load a row of a query into the forms elements.
     * Each form element will have to have it's element name as one of the
     * available columns in the query.
     */
    public void load_values_by_name( wds_query a_query, int a_row)
    throws wds_form_exception
    {
        ListIterator l_listItr = m_list.listIterator();
        while(l_listItr.hasNext())
        {
            wds_element l_elem = (wds_element)l_listItr.next();
            if( l_elem.isTag())
            {
                m_log.debug( "wds_form::load_values_by_name: checking: " + l_elem.name());
                m_log.debug( "wds_form::load_values_by_name: l_val: " + a_query.col( a_row, l_elem.name()).getString());
                if( !a_query.col_exists( l_elem.name()))
                    throw new wds_form_exception ("** UNEXPECTED: load_values_by_name: wds_query object does not contain column " + l_elem.name());
                l_elem.setVal( a_query.col( a_row, l_elem.name()).isNull()
                             ? ""
                             : a_query.col( a_row, l_elem.name()).getString());
                //l_elem.setLoadedValue( a_query.col( a_row, l_iCount++).getString());
            }
        }
    }


    /**
     * This function is used to load a row of a query into the forms elements.
     * Each form element will have to have it's element name as one of the
     * available columns in the query.
     */
    public void load_new_old_vector( wds_sstream  a_dbg
                                   , wds_query    a_matrix_new
                                   , wds_query    a_matrix_old)
    throws wds_form_exception
    {
        int l_row = 0;
        ListIterator l_listItr = m_list.listIterator();
        int l_iColIdx = 0;
        while(l_listItr.hasNext())
        {
            wds_element l_elem = (wds_element)l_listItr.next();
            m_log.debug( "wds_form::load_new_old_vector: looking at " + l_elem.name() + ")");
            if( l_elem.isTag())
            {
                m_log.debug( "wds_form::load_new_old_vector: checking: " + l_elem.name());
                m_log.debug( "wds_form::load_new_old_vector: a_matrix_new: " + a_matrix_new.col( l_row, l_iColIdx).getString());
                l_elem.setVal( a_matrix_new.col( l_row, l_iColIdx).isNull()
                             ? ""
                             : a_matrix_new.col( l_row, l_iColIdx).getString())
                             ;
                if( !a_matrix_new.col( l_row, l_iColIdx).getNullableString().equals( a_matrix_old.col( l_row, l_iColIdx).getNullableString()))
                {
                    m_log.debug( "wds_form::load_new_old_vector: decodeValue( " + a_matrix_old.col( l_row, l_iColIdx).getString() + ")");
                    l_elem.setChangeMsg( l_elem.decodeValue( a_matrix_old.col( l_row, l_iColIdx).getString()));
                }
                l_iColIdx++;
            }
        }
    }

    /**
     * This function is used to load a row of a query into the forms elements.
     * Each form element will have to have it's element name as one of the
     * available columns in the query.
     */
    public void load_new_old_matrix( wds_sstream  a_dbg
                                   , wds_query    a_matrix_new
                                   , wds_query    a_matrix_old
                                   )
    throws wds_form_exception
    {
        int l_row = 0;
        ListIterator l_listItr = m_list.listIterator();
        int l_iColIdx = 0;
        while(l_listItr.hasNext())
        {
            wds_element l_elem = (wds_element)l_listItr.next();
            m_log.debug( "wds_form::load_new_old_matrix: looking at " + l_elem.name() + ")");
            if( l_elem.isTag())
            {
                m_log.debug( "wds_form::load_new_old_matrix: checking: " + l_elem.name());
                m_log.debug( "wds_form::load_new_old_matrix: a_matrix_new: " + a_matrix_new.col( l_row, l_iColIdx).getString());
                l_elem.setVal( a_matrix_new.col( l_row, l_iColIdx).isNull()
                             ? ""
                             : a_matrix_new.col( l_row, l_iColIdx).getString())
                             ;
                if( !a_matrix_new.col( l_row, l_iColIdx).getNullableString().equals( a_matrix_old.col( l_row, l_iColIdx).getNullableString()))
                {
                    m_log.debug( "wds_form::load_new_old_matrix: decodeValue( " + a_matrix_old.col( l_row, l_iColIdx).getString() + ")");
                    l_elem.setChangeMsg( l_elem.decodeValue( a_matrix_old.col( l_row, l_iColIdx).getString()));
                }
                l_iColIdx++;
            }
            if( l_iColIdx >= a_matrix_new.num_cols())
            {
                ++l_row;
                l_iColIdx = 0;
            }
        }
    }

    /**
     * The name of this form.  It is also the second argument of the
     * constructor as specified by the user of this class.
     *
     * @return This form name
     */
    public String form_name()
    {
        return m_form_name;
    }

    /**
     * The wds_stream passed into the constructor of this object.
     *
     * @return The wds_stream associated with this form object.
     */
    public wds_stream out()
    {
        return m_out;
    }

    public wds_element get_element( String a_name)
    throws wds_form_exception
    , wds_stream_exception
    {
        String l_name = a_name.toUpperCase();
        for( int i = 0; i < m_list.size(); i++)
        {
            //m_out.println( "dalert( '* Hello " + i + "');");
            wds_element l_element = (wds_element)m_list.get( i);
            m_log.debug( "wds_form::get_element: comparing: " + l_element.name() + " and " + l_name);
            if( l_element.name().toUpperCase().equals( l_name))
                return l_element;
        }
        //throw new wds_form_exception( "Element " + a_name + " is not in form " + form_name());
        m_log.debug( "wds_form::get_element: ** CANNOT FIND ELEMENT " + l_name + " in form.  Returning null");
        return null;
    }

    //=========================================================================
    // Methods
    //=========================================================================
    /**
     * This will render the form <b>Java Script</b>.  It basically provides
     * a JavaScript function <em>shell</em> from which all of the form element
     * specific client side <b>JavaScript</b> functions can be rendered.  This
     * method treats all of the form elements polymorphically by calling the
     * wds_element.client_js which will get the outermost derrived implementation
     * to insure the proper client <b>JavaScript</b> gets generated for each form
     * element.
     *
     * @see wds_element
     */
    public void client_js()
    throws wds_stream_exception
    {
        int l_iCount = 0;
        int l_eCount = 0;

        m_out.println( "\n<script language=\"JavaScript\">");
        //=====================================================================
        // The Comment in the Script is messing up on XML translations that are
        // Stripping whitespaces from the CDATA section in the final skin rendering
        // of the HTML page.
        //=====================================================================
        //m_out.println( "<!--");
        m_out.println( "");
        m_out.println( "function process" + form_name() + " ( p_form, p_force, p_justValidate)\n{");
        m_out.println( "dalert( '* ENTERING FORM PROCESSING FUNCTION FOR: " + form_name() + "');");
        m_out.println( "var g_bErrorInForm = false;");
        m_out.println( "var g_ErrorString = \"\";");
        m_out.println( "var g_ErrorCount = 1;");
        m_out.println( "var l_str = \"\";");

        int i = 0;
        boolean l_bUsePostForm = true;
        for( i = 0; i < m_list.size(); i++)  // create all of the field checks
        {
            //m_out.println( "xalert( '* Form " + form_name() + " Element Number " + i + "');");   // Bob L. did this
            wds_element l_element = (wds_element)m_list.get( i);
            if( !l_element.isMadeHidden())
                l_element.client_js();
            if( l_element.type() == wds_element.FILE_TYPE)
                l_bUsePostForm = false;
        }
        m_out.print( "\n");
        // check if field checks worked, if not don't bother checking for validation groups
        m_out.print ("/* check for multiple field validation if each and every field checked out */");
        m_out.print( "\n");
        if (m_group_query != null)
        {
            m_log.debug("wds_form::client_js:m_group_query not null");
            /* m_group_query cols
               0 = wg_mand_group_id from wg_mandatory_group
               1 = wg_action_id from wg_mandatory_group
               2 = group_description from wg_mandatory_group
               3 = WG_MAND_GROUP_FIELD_ID from wg_mandatory_group_field
               4 = wg_screen_field_id from wg_mandatory_group_field
               5 = element_name from wg_screen_fields
               6 = field_label from wg_screen_fields
               7 = action_method from wg_actions
               8 = widget type code from wg_screen_fields
            */
            // will loop through m_group_query object to create if statement for script proc
            m_out.print ("if ((p_force != null) || (g_bErrorInForm == false))\n{\n");
            int v_num_rows = m_group_query.num_rows();
            m_log.debug("wds_form::client_js:v_num_rows = " + v_num_rows + ".");
            // if no rows do none of the below processing, just print an empty body of the if in the java script
            if (v_num_rows == 0)
            {
               m_log.debug("wds_form::client_js:m_group_query returned 0 rows");
               m_out.print ("   ; /* no validation groups for this form */\n}\n");  // print end of above if statement with empty body
            }
            else  // do the processing and create the checks for item groups
            {

               m_log.debug("wds_form::client_js:m_group_query returned 1 or more rows");
               String strIfStmt = "";
               String strError = "";
               String strErrorPrefix = "    g_ErrorString += (g_ErrorCount++) + ') "; // start of error text
               String strEither = "Either ";
               String strErrorSuffix = " must be entered\\n';\n";
               int intAddedElements = 0;
               int v_grp_idx = 0;
               int v_field_idx = 0;
               int v_curr_field = 0;
               boolean v_new_group = false;
               boolean v_first_group = true;
               int temp_group_num = 0 ;
               int intNumGroups = 0;
               m_log.debug("wds_form::client_js:end variable declaration");
               // find number of groups
               for ( v_field_idx = 0; v_field_idx < v_num_rows; ++v_field_idx)
               {
                  m_log.debug("wds_form::client_js:in find # groups loop with index: " + v_field_idx);
                  // check if new group
                  if (temp_group_num != m_group_query.col(v_field_idx, 0).getInt())
                  {
                      temp_group_num = m_group_query.col(v_field_idx, 0).getInt();
                      intNumGroups++; // increment number of groups
                  }
               } // end find number of groups
               m_log.debug("wds_form::client_js:finished find # of groups loop.  intNumGroups: "+ intNumGroups);
               int [] intGrpStartIdx = new int [intNumGroups]; // holds the start row of group in m_group_query
               int [] intGrpEndIdx   = new int [intNumGroups]; // holds the end row of group in m_group_query
               // find ranges of groups
               v_grp_idx = -1; // reset counters
               temp_group_num = 0;
               v_first_group = true;
               m_log.debug("wds_form::client_js:before range loop v_grp_idx: " + v_grp_idx);
               for ( v_field_idx = 0; v_field_idx < v_num_rows; ++v_field_idx)
               {
                  m_log.debug("wds_form::client_js:top of group ranges with index: " + v_field_idx);
                  // check if new group
                  if (temp_group_num != m_group_query.col(v_field_idx, 0).getInt())
                  {

                      m_log.debug("wds_form::client_js:start of new group");
                      // first set end of last group, only do if not first group
                      if (!v_first_group)
                      { // here set end of last group
                          m_log.debug("wds_form::client_js:not first group");
                          intGrpEndIdx [v_grp_idx] = v_field_idx - 1;
                          m_log.debug("wds_form::client_js:group end field #: " + intGrpEndIdx [v_grp_idx]);
                      }  // end of first group false
                      else
                      {
                          m_log.debug("wds_form::client_js:it is first group");
                          v_first_group = false;
                      }
                      temp_group_num = m_group_query.col(v_field_idx, 0).getInt();
                      v_grp_idx++;  // increment group number
                      m_log.debug("wds_form::client_js:new group #: " + v_grp_idx);
                      intGrpStartIdx [v_grp_idx] = v_field_idx; // set begining of next group
                      m_log.debug("wds_form::client_js:begining of group " + v_grp_idx + " is " + intGrpStartIdx[v_grp_idx]);
                  }
               } // end of find ranges of groups loops
               intGrpEndIdx[v_grp_idx] = v_num_rows - 1; // last group ends on last element
               m_log.debug("wds_form::client_js:end of last group: " + intGrpEndIdx[v_grp_idx]);
               // now that we have groups, go through each group and create statement
               for (v_grp_idx = 0; v_grp_idx < intNumGroups; ++v_grp_idx)
               {
                   m_log.debug("wds_form::client_js:begin of create group output for group: " + v_grp_idx);
                   intAddedElements = 0 ; // reset counter
                   strIfStmt = "  if (1 == 1 ";  // start of if statment, need 1==1 in case no fields are on the form
                   strError = ""; // reset error text
                   // loop through fields in group and add fields to if statement and error statement
                   for (v_field_idx = intGrpStartIdx [v_grp_idx]; v_field_idx <= intGrpEndIdx [v_grp_idx]; ++v_field_idx)
                   {
                     m_log.debug("wds_form::client_js:begin of group field with index: " + v_field_idx);
                     // need to loop through elements on form to see if this element should be included,
                     // only if it is on form should element be so included
                     int j = 0;
                     boolean blnOnFrm = false;
                     for( j = 0; j < m_list.size(); j++) // create all of the field checks
                     {
                         wds_element l_element = (wds_element)m_list.get( j);
                         String strDbName = m_prefix + m_group_query.col(v_field_idx, 5).getString();
                         String strElemName = l_element.name();
                         //m_log.debug("wds_form::client_js:check element on form, element.name: " + strElemName);
                         //m_log.debug("wds_form::client_js:check element on form, database.name: " + strDbName);
                         if (strDbName.equals(strElemName))
                         {
                           blnOnFrm = true;
                           // found, check if it requires a string which indicates the user made no choice
                           // or if zero length indicates no choice

                         }
                     } // end of check element loop
                     // only add element to check jscript if on form
                     if (blnOnFrm)
                     {
                         // see if need to add or, for all but first item
                         if (v_field_idx != intGrpStartIdx [v_grp_idx])
                         {
                             strError = strError + "\\r\\n or ";
                         } // end add &&
                         // add the field (including prefix) to if statment
                         strIfStmt = strIfStmt
                                   + " && ((document.pst"
                                   + form_name()
                                   + "." + m_prefix
                                   + m_group_query.col(v_field_idx, 5).getString()
                                   + ".value.length == 0)"

                                   + " || (document.pst"
                                   + form_name()
                                   + "." + m_prefix
                                   + m_group_query.col(v_field_idx, 5).getString()
                                   + ".value == '" + wds_form.f_null_option + "'))\n"

                                   ;
                         intAddedElements++; // increment added elements
                         m_log.debug("wds_form::client_js:if statment after add: " + strIfStmt);
                         strError = strError + m_group_query.col(v_field_idx, 6).getString();
                         m_log.debug("wds_form::client_js:error statment after add " + strError);
                     } // of element is on the form
                   } // end of loop through fields of group
                   if   (intAddedElements <= 0 ) // 0 or 1 elements added, set a false condition so that g_bErrorInForm is not set
                                               // if 1 element, it is not a group so will not do the test
                                               // removed this for 1 element, want it to be done for one per DEnglish 3/21/05
                   {
                       strIfStmt = strIfStmt + " && 1 == 2 ";
                   }
                   strIfStmt = strIfStmt + ")\n"; // end of if statment
                   // build error text
                   if (intAddedElements == 1) // do not put either in strError
                   {
                     strError = strErrorPrefix + strError + strErrorSuffix;
                   }
                   else // do put either in strError
                   {
                     strError = strErrorPrefix + strEither + strError + strErrorSuffix;
                   }
                   m_log.debug("wds_form::client_js:final error statment: " + strError);
                   m_log.debug("wds_form::client_js:final if statment: " + strIfStmt);
                   // now output to the html page
                   m_out.print( strIfStmt);
                   m_out.print ("  {\n");
                   m_out.print (strError);
                   m_out.print ("    g_bErrorInForm = true;\n");
                   m_out.print ("  }\n");
                   m_log.debug("wds_form::client_js:after output of if and error statments");
               }  // end of output group loop
               m_out.print ("}// end check for multi field validation\n");
         } // end of rows returned in group query
        } //end of m_group_query exists
        m_log.debug("wds_form::client_js:end of fcs code for multi field validation");
		if( m_extra_js != "")
			m_out.println( m_extra_js);

        ////m_out.println( "alert( '** " + (i++) + "');");
        //m_out.println( "if ((p_force == null) && (g_bErrorInForm == true))");
        ////m_out.println( "{");
        ////m_out.println( "    alert( '** " + (i++) + "');");
        //
        //
        ////commented by amar on Wednesday, March 31, 2004
        ////m_out.println( "    alert( g_ErrorString + '\\n\\nThere were errors in the " + form_name() + " form.  Please correct then resubmit.');");
        //m_out.println( "    alert( g_ErrorString + '\\n\\n Please correct then resubmit.');");
        //
        //
        ////m_out.println( "}");
        //if( m_multiform)
        //m_out.println( "else if (p_submit_if_null == null)");
        ////m_out.println( "{");
        ////m_out.println( "    alert( '** " + (i++) + "');");
        //m_out.println( "    document.pst" + form_name() + ".submit();");
        ////m_out.println( "}");
        //m_out.println( "else if (p_submit_if_null != null)");
        //m_out.println( "    return true;");

        //m_out.println( "if (" + (m_multiform ? "" : "(p_force == null) && ") + "(g_bErrorInForm == true))");
        m_out.println( "if ((p_force == null) && (g_bErrorInForm == true))");
        m_out.println( "    alert( g_ErrorString + '\\n\\n Please correct then resubmit.');");

        //=====================================================================
        //=====================================================================
        // This is general support for an arbitray extension to the process
        // function.
        //=====================================================================
        //=====================================================================
        m_out.println( "else if( typeof(this['more" + form_name() + "Checks']) != 'undefined' "
                            + "? typeof(this['more" + form_name() + "Checks']) == 'function' "
                            + ": false)");
        m_out.println( "{");
        m_out.println( "    dalert( 'process" + form_name() + ": Executing more" + form_name() + "Checks');");
        m_out.println( "    var l_moreErrors = more" + form_name() + "Checks( p_form, p_force)");
        m_out.println( "    dalert( 'type: ' + typeof( l_moreErrors));");
        m_out.println( "    if( typeof( l_moreErrors) != 'string')");
        m_out.println( "    {");
        m_out.println( "        alert( 'JAVASCRIPT PROGRAMMING ERROR: more" + form_name() + "Checks NEEDS TO RETURN A STRING OF ERROR MESSAGES');");
        m_out.println( "        return false;");
        m_out.println( "    }");
        m_out.println( "    if( l_moreErrors != '')");
        m_out.println( "    {");
        m_out.println( "        alert( l_moreErrors + '\\n\\n Please correct then resubmit.');");
        m_out.println( "        return false;");
        m_out.println( "    }");
        if( l_bUsePostForm)
        {
            m_out.println( "    " + ( m_multiform
                                    ? "return true;"
                                    : "{ if( p_justValidate == null) document." + "pst" + form_name() + ".submit(); else return true; }"
                                    )
                         );
        }
        else
        {
            m_out.println( "{");
            m_out.println( "    document.main.action = '" + m_action + "';");
            m_out.println( "    " + ( m_multiform
                                    ? "return true;"
                                    : "{ if( p_justValidate == null) document." + form_name() + ".submit(); else return true; }"
                                    )
                         );
            m_out.println( "}");
        }
        m_out.println( "}");
        //=====================================================================
        //=====================================================================
        // End JavaScript Extension function
        //=====================================================================
        //=====================================================================

        m_out.println( "else");
        if( l_bUsePostForm)
        {
            m_out.println( "    " + ( m_multiform
                                    ? "return true;"
                                    : "{ if( p_justValidate == null) document." + "pst" + form_name() + ".submit(); else return true; }"
                                    )
                         );
        }
        else
        {
            m_out.println( "{");
            m_out.println( "    document.main.action = '" + m_action + "';");
            m_out.println( "    " + ( m_multiform
                                    ? "return true;"
                                    : "{ if( p_justValidate == null) document." + form_name() + ".submit(); else return true; }"
                                    )
                         );
            m_out.println( "}");
        }
        //m_out.println( "dalert( '* LEAVING FORM PROCESSING FUNCTION FOR: " + form_name() + "');");
        m_out.println( "\nreturn false;");
        m_out.println( "}");

        //=====================================================================
        // The Comment in the Script is messing up on XML translations that are
        // Stripping whitespaces from the CDATA section in the final skin rendering
        // of the HTML page.
        //=====================================================================
        //m_out.println( "-->");
        m_out.println( "</script>");
    }

    /**
     * This is an enhancement specific to supporting the wds_checkbox_single
     * class in a particular form implementation.  The idea is to generated a
     * client side javascript function that will enforce that only one item
     * is selected from all of the check boxes in the form.
     */
    public void select_cb()
    throws wds_stream_exception
    {
        int l_iCount = 0;
        int l_eCount = 0;

        m_out.println( "\n<script language=\"JavaScript\">");
        m_out.println( "<!--");
        m_out.println( "function selectCB( a_bAll)\n{");

        int i = 0;
        for( i = 0; i < m_list.size(); i++)
        {
            //m_out.println( "alert( '* " + i + "');");
            wds_element l_element = (wds_element)m_list.get( i);
            if( l_element.type() == wds_element.CHECK_BOX_TYPE)
                m_out.println( "document." + form_name() + "." + l_element.name() + ".checked = a_bAll;");
        }
        m_out.println( "   return false;");
        m_out.println( "} // end of selectCB");
        m_out.println( "-->");
        m_out.println( "</script>");
    }

    /**
     * Used to add a new button to this form.
     *
     * @param a_name The name of the button in the <b>HTML &lt;INPUT&gt;</b> tags.
     * @param a_pic  The image used as the button.
     * @param a_page This is the URL that the form will submit to when pressed.  You may use the
     *               <b>wds_form.action()</b> to preserve the forms intial action during construction.
     * @param a_alt  Text to put in the <b>alt</b> attribute of the <b>HTML &lt;image&gt;</b> used to render the button.
     */
    public void addButton( String a_name
                         , String a_pic
                         , String a_page
                         , String a_alt)
    {
        wds_frm_button l_wds_frm_button = new wds_frm_button( a_name, a_pic, a_page, a_alt);
        m_buttons.add( m_buttons.size(), (Object)l_wds_frm_button);
    }

    /**
     * Used to add a new button to this form.
     *
     * @param a_name    The name of the button in the <b>HTML &lt;INPUT&gt;</b> tags.
     * @param a_pic     The image used as the button.
     * @param a_page    This is the URL that the form will submit to when pressed.  You may use the
     *                  <b>wds_form.action()</b> to preserve the forms intial action during construction.
     * @param a_alt     Text to put in the <b>alt</b> attribute of the <b>HTML &lt;image&gt;</b> used to render the button.
     * @param a_onClick <b>JavaScript</b> to execute if this button is pressed.
     */
    public void addButton( String a_name
                         , String a_pic
                         , String a_page
                         , String a_alt
                         , String a_onClick)
    {
        wds_frm_button l_wds_frm_button = new wds_frm_button( a_name, a_pic, a_page, a_alt, a_onClick);
        m_buttons.add( m_buttons.size(), (Object)l_wds_frm_button);
    }

    /**
     * This will add a La-Z-Boy type style instruction at the top of the form as it is
     * rendered.
     *
     * @param a_int     The instruction text.  May include (very basic) HTML markup, but will be rendered as a child of <b>SPAN</b> tags.
     * @see   wds_instr
     */
    public void addInstruction( String a_inst)
    {
        m_wds_instr.addInstruction( a_inst);
    }

    /**
     * This is called to explicity render the instructions.  This is when there an
     * inline version of the form used, and the <b>render</b> method will not be
     * called.
     *
     * @see   wds_instr
     */
    public void render_instr()
    throws wds_stream_exception
    {
        m_log.debug( "wds_form::render_instr: enter");
        m_wds_instr.render();
    }

    /**
     * This will render the <b>HTML &lt;INPUT&gt;</b> form into the wds_stream
     * stream specified in the constructor.  This method treats all of the form
     * elements polymorphically by calling the wds_element.client_js which will
     * get the outermost derrived implementation to insure the proper client
     * <b>JavaScript</b> gets generated for each form.
     * <p>
     * Please note that two forms and the forms JavaScript need to be rendered
     * for a fully functioning form.  Most often, the <b>render_all</b> method
     * will be called to render all three.  When an inline version of the form
     * is used, the <b>client_js</b> and <b>post_form</b> must be specifically
     * called.
     *
     * @see   wds_element
     */
    public void render()
    throws wds_stream_exception
    {
        m_log.debug( "wds_form::render: enter");

    	form_header();
        render_table();
    	form_footer();
    }

    public void render_table()
    throws wds_stream_exception
    {
        m_log.debug( "wds_form::render_table: enter");
    	boolean l_bRequired          = false;
    	boolean l_bAllFieldsRequired = true;
        int     i                    = 0;

        if( m_list.size() > 0)
            render_instr();

        m_out.println( "<div class=\"" + m_table_class + "\">");
        m_out.print( "<table border=\"");
        m_out.print( m_border);
    /*Added by Shrinivas to set width of form*/
    //   m_out.println( "\">");
        if(getM_form_width().equals(""))
        	 m_out.println( "\">");
        else
        	m_out.println( "\" width=\""+getM_form_width()+"\">");
        	
   /*Ended by Shrinivas to set width of form*/        
        
        int l_iCount = 0;
    	boolean l_bAllReadOnly = true;

        m_log.debug( "wds_form::render_table: list size: " + m_list.size());
        for( i = 0; i < m_list.size(); i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            //m_log.debug( "-------------ELEMENT DATA (" + i + ")------------------------");
            m_log.debug( "wds_form::render_table: l_elem( " + i + "): " + l_element.name());
            //m_log.debug( "wds_form::render_table: type: " + l_element.type() + ".");
            //m_log.debug( "wds_form::render_table: read_only: " + l_element.read_only() + ".");
            //m_log.debug( "wds_form::render_table: val: " + l_element.val() + ".");
            //m_log.debug( "wds_form::render_table: text: " + l_element.text() + ".");
            //m_log.debug( "wds_form::render_table: required: " + l_element.required() + ".");
    		if( l_element.read_only() == false)
    			l_bAllReadOnly = false;

    		if( l_element.required() == true)
    			l_bRequired = true;
    		else
    			l_bAllFieldsRequired = false;

            if( l_element.type() == wds_element.FRM_TEXT_TYPE)
            {
                m_out.println( "<tr>");
                m_out.println( "    <td class=\"" + l_element.getStyle() + "\" "
                             + (m_adjacent ? "colspan=\"2\"" : "")
                             + ">");
                    m_out.println( "        " + l_element.text());
                m_out.println( "    </td>");
                m_out.println( "</tr>\n");
            }
            else if( l_element.type() == wds_element.FRM_SEPARATOR)
            {
                m_out.println( "<tr>");
                m_out.println( "    <td class=\"" + l_element.getStyle() + "\" "
                             + (m_adjacent ? "colspan=\"2\"" : "")
                             + ">");
                    m_out.println( "<hr/>");
                m_out.println( "    </td>");
                m_out.println( "</tr>\n");
            }
            else if(    (l_element.type() != wds_element.HIDDEN_TYPE)
                     && (l_element.type() != wds_element.TRANSPARENT_TYPE)
                     && (!l_element.isMadeHidden())
                   )
            {
                m_out.println( "<tr>");
                if(l_element.isAllCols())
                {
          		    m_out.print("<td colspan=\"2\" class=\"no-wrap\">");
          	    }
                else
                {
                    m_out.print(   "<td class=\"");
                    if( m_adjacent == true)
                        m_out.print( "adjacent-");
                    if( l_element.required() == true)
                        m_out.print( "required-");
                    m_out.print( "form-label-cell\">");
                	if( l_element.required() == true)
                        m_out.print( m_required_symbol);
                	if( l_element.text().trim().length() > 0)
                        m_out.print( l_element.text() + ":");
                	else
                        m_out.print( "&nbsp;");
                    m_out.println( "</td>"
                                 + (m_adjacent ? "" : "</tr><tr>")
                                 + "<td class=\"no-wrap\">");
                }

			    m_out.print( "<table class=\"zero-size-table\" cellspacing=\"0\"><tr><td style=\"white-space: no-wrap\">");

                l_element.render();

                wds_element l_current_element = l_element;
                //===========================================================//
                // This section of code implements APPEND_FLAG in form.      //
                //===========================================================//
                while(    (i < m_list.size() - 1)                            //
                       && (((wds_element)m_list.get( i + 1)).isAppended()))  //
                {                                                            //
                    ++i;                                                     //
                    l_current_element = (wds_element)m_list.get( i);         //
                    String lstrLabel = "";
                    if(l_current_element.text() != null && l_current_element.text().trim().length() > 0)
                    	lstrLabel = l_current_element.text()+":";
                    m_out.println( "<span class=\"append-mid-text"           //
                                 + (l_current_element.required() ? "-required" : "") //
                                 + "\">"                                     //
                                 + lstrLabel                                 //
                                 + "</span>");                               //
                    l_current_element.render();                              //
                }                                                            //
                //===========================================================//
                // end section of code implements APPEND_FLAG in form.       //
                //===========================================================//

                if(    (l_element.getWidgetText().length() > 0)
                    && (l_current_element == l_element)
                    && (l_current_element.read_only() == false)
                  )
                {
                        m_out.println( "<span class=\"input-widget-text\">"
                                     + l_element.getWidgetText()
                                     + ( l_element.getHelpText().length() > 0
                                       ? " - "
                                       : "")
                                     + "</span>");
                }

                if(    (l_element.getPopupHelpText().length() > 0)
                    && (l_current_element == l_element)
                    && (l_current_element.read_only() == false)
                  )
                {
                       /* Added by Shrinivas for Heat ticket # 1171310*/    
                	/*m_out.println( "<img src=\"images/help.gif\" border=\"0\" alt=\""
                					+ l_element.getPopupHelpText()
                                     + "\">");
                	*/
                	 
                	m_out.println("<script type=\"text/javascript\" src=\"csjs/wz_tooltip.js\"></script>");
                	m_out.println("<SPAN onmouseover=\"Tip('"
                				+"<div style=&quot;width:400px&quot;>"
                				+l_element.getPopupHelpText().replaceAll("\n","<br>").replaceAll("'","~")
                				+"</div>')\" onmouseout=\"UnTip()\">"
                				+"<img border=\"0\" src=\"images/help.gif\"> </SPAN>");                	
                    /*Ended by Shrinivas  for Heat ticket # 1171310*/    
                }

                if( l_current_element.getHelpText().length() > 0)
                    m_out.println( "<span class=\"input-help-text\">" + l_current_element.getHelpText() + "</span>");

                l_current_element.renderChangeMsg();

                l_element = l_current_element;

			    m_out.print( "</td></tr></table>");

                m_out.println( "</td>");
                m_out.println( "</tr>\n");
            }
        }
        m_log.debug( "wds_form::render_table: end of loop");

		//if( l_bAllReadOnly == false)
		//{
        //    m_out.println( "<tr><td colspan=\"2\" align=\"CENTER\">");
		//	if( l_bAllFieldsRequired == true)
        //        m_out.println( "<p class=\"required-form-label-cell\">" + m_required_symbol + " All fields are required</p></td></tr><tr><td align=\"CENTER\">");
		//	else if( l_bRequired == true)
        //        m_out.println( "<p class=\"required-form-label-cell\">" + m_required_symbol + " Marks required fields</p></td></tr><tr><td align=\"CENTER\">");
        //    m_out.println( "</td></tr>\n");
		//}
        m_out.println( "</table>\n");
        m_out.println( "</div>");
    }

    /**
     * Sets all form elements to be read_only and only give a "Back" button
     */
    public void set_for_view()
    {
        set_read_only();
        m_go_back = true;
    }
    /**
     * Sets all form elements to be read_only
     */
    public void set_read_only()
    {
        m_log.debug( "wds_form::set_read_only: list size: " + m_list.size());
        for( int i = 0; i < m_list.size(); i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            l_element.set_read_only();
        }
        m_log.debug( "wds_form::set_read_only: end of loop");
        m_bSetReadOnly = true;
    }
    /**
     * This will render the <b>HTML &lt;INPUT&gt;</b> form into the wds_stream
     * stream specified in the constructor.  This method treats all of the form
     * elements polymorphically by calling the wds_element.client_js which will
     * get the outermost derrived implementation to insure the proper client
     * <b>JavaScript</b> gets generated for each form.
     * <p>
     * Please note that two forms and the forms JavaScript need to be rendered
     * for a fully functioning form.  Most often, the <b>render_all</b> method
     * will be called to render all three.  When an inline version of the form
     * is used, the <b>client_js</b> and <b>post_form</b> must be specifically
     * called.
     *
     * @see   wds_element
     */
    public void render_row( int a_offset, int a_num)
    throws wds_stream_exception
    {
        m_out.println( "<tr>");
        for( int i = a_offset; i < a_offset + a_num; i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            m_log.debug( "wds_form::render_row: l_elem: " + l_element.name());
            m_log.debug( "wds_form::render_row: type: " + l_element.type() + ".");
            if(    (l_element.type() != wds_element.HIDDEN_TYPE)
                && (l_element.type() != wds_element.TRANSPARENT_TYPE)
                && (l_element.type() != wds_element.FRM_TEXT_TYPE)
                && (l_element.type() != wds_element.FRM_SEPARATOR)
              )
            {
                m_out.print(   "<td class=\"no-wrap\">");
                    //m_out.println( "<b>type: " + l_element.type() + "</b>");
                    l_element.render();
                    l_element.renderChangeMsg();
                m_out.println( "</td>");
            }
        }
        m_out.println( "</tr>");
    }

    public void render_titles( int a_num)
    throws wds_stream_exception
    {
        m_out.println( "<tr>");
        for( int i = 0; i < a_num; i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            if( l_element.isTagNoHidden())
            {
                m_out.print(   "<th>");
                    m_out.print( l_element.text());
                m_out.println( "</th>");
            }
        }
        m_out.println( "</tr>");
    }

    public void setMoreAttrib( String s)
    { m_moreAttrib = s; }

    public void setMoreMainAttrib( String s)
    { m_moreMainAttrib = s; }

    public String getMoreAttrib()
    { return m_moreAttrib; }

    public String getMoreMainAttrib()
    { return m_moreMainAttrib; }

    /**
     * The renders the <b>Post Form</b> for this form.  It is the same name as
     * the form is given in the constructor, except that <b>pst</b> is prepended
     * to the name.
     * <p>
     * The actual page submit is done on this (hidden) form.  This strategy
     * reduces the processing complexity for complex controls.
     */
    public void post_form()
    throws wds_stream_exception
    {
        m_out.println( "\n<form action=\""
                     + m_action
                     + "\" name=\"pst"
                     + form_name()
                     + "\" method=\"POST\" "
                     + " " + getEncType() + " "
                     + " " + getMoreAttrib() + " "
                     + ">");

        for( int i = 0; i < m_list.size(); i++)
        {
            wds_element l_element = (wds_element)m_list.get( i);
            l_element.post_form();
            m_out.println( "");
        }

        m_out.println( "</form>\n");
    }


    /**
     * The renders the <b>HTML</b> header for this form.  It was separated in
     * case it was used to give inline forms the same consistancy of the fully
     * rendered ones.
     */
    public void form_header()
    throws wds_stream_exception
    {
        m_log.debug( "wds_form::form_header: enter");
        m_out.println( "<table><tr><td align=\"CENTER\">");

        m_out.println( "<form name=\""
                     + form_name()
                     + "\" method=\"POST\" onsubmit=\"return process"
                     + form_name()
                     + "( this);\" "
                     + getMoreMainAttrib()
                     + ">");
    }

    /**
     * This will print the buttons out for this form.
     */
    public void form_buttons()
    throws wds_stream_exception
    {
        if( m_submit_button_text.length() == 0)
            return;

        m_out.println( "<br/>");

        m_out.println( "<div class=\"submit-links\">");
        if( m_extra_close_button)
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Close\" onClick=\"window.close();\">&nbsp;&nbsp;");
        if( m_extra_reset_button)
        {
            if( m_reset_url.length() > 0)
                m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Reset\" onClick=\""
                             + "location.href = '" + m_reset_url + "'"
                             + ";\"/>&nbsp;&nbsp;");
            else
                m_out.println( "<input class=\"form-button\" type=\"reset\" value=\"Reset\">&nbsp;&nbsp;");
        }
        if( m_extra_back_url.length() > 0)
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"location.href = '" + m_extra_back_url + "';\"/>&nbsp;&nbsp;");
        else if( m_extra_back_button)
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1);\"/>&nbsp;&nbsp;");
        if( m_go_back == true)
            m_out.println( "<input class=\"form-button\" type=\"button\" value=\"Back\" onClick=\"javascript:history.go( -1)\"/>");
        else if((m_buttons.size() == 0) && (m_bSetReadOnly == false))
            m_out.println( "<input class=\"form-button\" type=\"submit\" value=\"" + m_submit_button_text + "\" />");
        else
        {
            for( int i = 0; i < m_buttons.size(); i++)
            {
                wds_frm_button l_wds_frm_button = (wds_frm_button)m_buttons.get( i);

                if( m_bUseLinks == true)
                {
                    //m_out.println( "<span class=\"submit-link\">");
                    m_out.println( "<a href=\"\" "
                                 + "onClick=\"dalert( 'cp1'); if( document.pst" + form_name() + "." + f_button_field + " != null) { dalert( 'cp2'); document.pst" + form_name() + "." + f_button_field + ".value = '" + l_wds_frm_button.name() + "';} "
                                            + "dalert( 'cp3'); document.pst" + form_name() + ".action = '" + l_wds_frm_button.page() + "'; "
                                            + "dalert( 'cp4'); return process" + form_name() + "( document." + form_name() + "); "
                                            + "\""
                                 + "onClick=\"dalert( 'cp1'); if( document.pst" + form_name() + "." + f_button_field + " != null) { dalert( 'cp2'); document.pst" + form_name() + "." + f_button_field + ".value = '" + l_wds_frm_button.name() + "';} "
                                            + "dalert( 'cp3'); document.pst" + form_name() + ".action = '" + l_wds_frm_button.page() + "'; "
                                            + "dalert( 'cp4'); return process" + form_name() + "( document." + form_name() + "); "
                                            + "\""
                                 + ">"
                                 + l_wds_frm_button.pic()
                                 + "</a>"
                                 );
                    //m_out.println( "</span>");
                }
                else
                {
                	if(m_show_button)
                	{
	                    m_out.print( "<input class=\"form-button\" type=\"button\" "
	                                 + "name=\"" + l_wds_frm_button.name() + "\" "
	                                 + "value=\"" + l_wds_frm_button.pic() + "\" "
	                                 );
	                    m_out.print( "onClick=\" ");
	                    if( l_wds_frm_button.onClick().length() > 0)
	                        m_out.print( l_wds_frm_button.onClick() + " ");
	                    else
	                        m_out.print( "if( setButtonPresses( '" + form_name() + "', '" + f_button_field + "', '" + l_wds_frm_button.name() + "')) process" + form_name() + "( this.form); ");
	                    m_out.println( " \" "
	                                 + ">"
	                                 );
                	}
                }
                if( m_bStackButtons == true)
                    m_out.println( "<br/>");
            }
        }
        m_out.println( "</div>");
    }

    /**
     * The renders the <b>HTML</b> footer for this form.  It was separated in
     * case it was used to give inline forms the same consistancy of the fully
     * rendered ones.
     */
    public void form_footer()
    throws wds_stream_exception
    {
        form_buttons();
        m_out.println( "</form>");
        m_out.println( "</td></tr></table>");
    }

    /**
     * This calls the three methods <b>client_js</b>, <b>render</b> and
     * <b>post_form</b> in one call.  That is the most often used case
     * when rendering a <b>wds_form</b> object.
     */
    public void render_all()
    throws wds_stream_exception
    {
        client_js();
        render();
        post_form();
        render_init_js();
    }

    /**
     * This calls the three methods <b>client_js</b>, <b>render</b> and
     * <b>post_form</b> in one call.  That is the most often used case
     * when rendering a <b>wds_form</b> object.
     */
    public void render_all( wds_query l_load_query, int l_NumPerRow)
    throws wds_stream_exception
    {
        render_all( l_load_query, l_NumPerRow, false, false);
    }

    /**
     * This calls the three methods <b>client_js</b>, <b>render</b> and
     * <b>post_form</b> in one call.  That is the most often used case
     * when rendering a <b>wds_form</b> object.
     */
    public void render_all( wds_query l_load_query, int l_NumPerRow, boolean l_bForceVertical)
    throws wds_stream_exception
    {
        render_all( l_load_query, l_NumPerRow, l_bForceVertical, false);
    }

    /**
     * This calls the three methods <b>client_js</b>, <b>render</b> and
     * <b>post_form</b> in one call.  That is the most often used case
     * when rendering a <b>wds_form</b> object.
     */
    public void render_all( wds_query l_load_query, int l_NumPerRow, boolean l_bForceVertical, boolean l_bForceHorizontal)
    throws wds_stream_exception
    {
        if(    (l_bForceVertical == true)
            || (    (l_load_query.num_rows() == 1)
                 && (l_bForceHorizontal = false)))
        {
            client_js();
            render();
            post_form();
        }
        else
        {
            client_js();
            m_out.println( "<form name=\""
                         + form_name()
                         + "\" method=\"POST\" onsubmit=\"return process"
                         + form_name()
                         + "( this);\">");
            m_out.println( "<span class=\"form-matrix\">");
            m_out.println( "<table cellspacing=\"0\">");
            render_titles( l_NumPerRow);
            for( int k = 0; k < l_load_query.num_rows(); ++k)
                render_row( k * l_NumPerRow, l_NumPerRow);
            m_out.println( "<tr><td colspan=\"" + l_NumPerRow + "\">");
            m_out.println( "</td></tr>");
            m_out.println( "</table>");
            m_out.println( "</span>");
          //m_out.println( "<br/>");
            form_buttons();
            m_out.println( "</form>");
            post_form();
        }
        render_init_js();
    }

    public void setGroupQuery (wds_query a_group)
    {
        m_log.debug( "wds_form::setGroupQuery: enter");
        m_group_query = a_group;

    } // end of setGroupQuery
    public void setPrefix (String strPre)
    {
        m_log.debug( "wds_form::setPrefix: enter");
        m_prefix = strPre;
        if (m_prefix.length() > 0 )
        {
           m_prefix = m_prefix + "_";
        }
    }

    public void setMultiform()
    { m_multiform = true; }

    public void addExtraButtons()
    {
        m_extra_reset_button = true;
        m_extra_back_button = true;
    }

    public void addExtraResetButton()
    { m_extra_reset_button = true; }
    public void removeExtraResetButton()
    { m_extra_reset_button = false; }

    public void addExtraBackURL( String s)
    { m_extra_back_url = s; }
    public void addExtraBackButton()
    { m_extra_back_button = true; }
    public void removeExtraBackButton()
    { m_extra_back_button = false; }

    public void addExtraCloseButton()
    { m_extra_close_button = true; }

    public void resetURL( String a_url)
    { m_reset_url = a_url; }

    public void useLinks()
    { m_bUseLinks = true; }

    public  boolean bIsWebGem()
    { return m_bIsWebGem; }

    public boolean bShowChanges()
    { return m_bShowChanges; }

    public void ShowChanges( boolean b)
    { m_bShowChanges = b; }
    
    public void add_init_js( String s)
    throws wds_stream_exception
    { m_initJS.println( s); }
    
    public void render_init_js()
    throws wds_stream_exception
    {
        m_out.println( "<script language=\"JavaScript\">");
        m_out.print( m_initJS.str());
        m_out.println( "</script>");
    }

    //=========================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTEC
    //=========================================================================
    protected  wds_stream           m_initJS = new wds_sstream();
    protected  wds_stream           m_out;
    protected  String               m_required_symbol    = "";
    protected  LinkedList           m_list;
    protected  int                  m_border             = 0;


    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================

    private String getEncType()
    {
        String l_encType = "";
        for( int i = 0; i < m_list.size(); i++)
            if( ((wds_element)m_list.get( i)).type() == wds_element.FILE_TYPE)
            {
                l_encType = " enctype=\"multipart/form-data\" ";
                break;
            }
        return l_encType;
    }

    private boolean       m_extra_reset_button = false;
    private boolean       m_extra_back_button  = false;
    private String        m_extra_back_url     = "";
    private boolean       m_extra_close_button = false;

    private String       m_form_name;
    private String       m_action;

    private LinkedList   m_buttons;
    private wds_instr    m_wds_instr;

    private boolean      m_bSetReadOnly       = false;

    private boolean      m_bStackButtons      = false;
    private boolean      m_adjacent           = true;
    private String       m_submit_button_text = "Submit";
    private boolean      m_go_back            = false;
    private boolean      m_multiform          = false;
    private boolean      m_bUseLinks          = false;
    private wds_query    m_group_query        = null;
    private String       m_reset_url          = ""; // prefix of the elements which is attached to the element_name
    private String       m_prefix             = ""; // prefix of the elements which is attached to the element_name
                                                    // field in wg_screen_fields, which combines to make the name
                                                    // of the field on the html page.
    private String       m_bouding_class      = "";
    private String       m_moreAttrib         = "";
    private String       m_moreMainAttrib         = "";

    public  String       m_table_class        = "form-table";

    public  final static String  f_null_option   = "-null-";
    public  final static String  f_null_text     = "";             // "------";
    public  final static String  f_button_field  = "BTN_PRESSED";  // "------";

    private boolean      m_bIsWebGem        = false;
    private boolean      m_bNet47Compatible = true; // true if we want to worry about old browser versions
    private boolean      m_bShowChanges     = false;
    private int          m_num_displyed     = 0;

    static public final String     m_save_msg_parm_name = "_SAVE_MESSAGE_";
    
    /* Added by shrinivas */
    public String       m_form_width		=	"";
    public boolean      m_show_button		= 	true;
	
	/**
	 * @return Returns the m_form_width.
	 */
	public String getM_form_width ()
	{
		return m_form_width;
	}

	
	/**
	 * @param m_form_width The m_form_width to set.
	 */
	public void setM_form_width ( String m_form_width )
	{
		this.m_form_width = m_form_width;
	}
    
    
    /*Ended by Shrinivas */
    
    
    
}

