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

import java.util.Vector;
import java.util.Hashtable;
import java.util.Enumeration;

import java.sql.SQLException;

import org.apache.log4j.Logger;

import javax.servlet.http.HttpServletRequest;

/**
 * This class will manage a particular screen in a presentation.  It is used
 * as a base object of the wds_presentation class.
 *
 * @see com.wds.mde.mde_presentation
 */
public class mde_screen extends wds_logging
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
     *
     * @param       a_mde_presentation - the presentation that this is a screen of.
     * @param       a_begin_idx - The index of the beginning of this screens fields.
     * @param       a_end_idx = The index AFTER the last screen field element that is a part of this screen.
     */
    public mde_screen( mde_presentation a_mde_presentation
                     , int a_begin_idx
                     , int a_end_idx
                     , int a_wg_screen_id)
    throws SQLException
    , wds_stream_exception
    {
        super( "com.wds.mde.mde_screen");
        m_presentation = a_mde_presentation;
        m_begin_idx    = a_begin_idx;
        m_end_idx      = a_end_idx;
        m_wg_screen_id = a_wg_screen_id;

        m_log.debug( "mde_sscreen::mde_screen: error: " + m_presentation.db().db_error());
        m_data = m_presentation.db().select( m_obj_sql + a_wg_screen_id);
        m_row_actions  = new mde_actions( m_presentation, m_wg_screen_id, true);
        m_page_actions = new mde_actions( m_presentation, m_wg_screen_id, false);
        m_group = new mde_validation_group(m_wg_screen_id);
    }

    String getSessionString( String a_name)
    throws wds_stream_exception
    {
        m_log.debug( "mde_screen::getSessionString: a_name: " + a_name);
        return m_presentation.getSessionString( a_name);
    }

    int getSessionInt( String a_name)
    throws wds_stream_exception
    {
        m_log.debug( "mde_screen::getSessionInt: a_name: " + a_name);
        return m_presentation.getSessionInt( a_name);
    }
    
    public void header( wds_stream a_out)
    throws wds_stream_exception
    , wds_properties_exception
    {
        a_out.println( "<div class=\"screen-description\">" + description() + "</div>");
        if( properties().show_page_screen_id()) a_out.println( stats());
        if( instr_text().length() > 0)
            a_out.println( "<div class=\"screen-instruction\">" + instr_text() + "</div>");
    }
    
    public String stats()
    throws wds_stream_exception
    {
        wds_stream l_oss = new wds_sstream ();

        //l_oss.print( "<b>wg_presentation_id</b>: ");
        l_oss.print( m_presentation.wg_presentation_id());
        //l_oss.print( " <b>wg_screen_id</b>: ");
        l_oss.print( wg_screen_id());
        //l_oss.print( " <b>m_begin_idx</b>: ");
        l_oss.print( m_begin_idx);
        //l_oss.print( " <b>m_end_idx</b>: ");
        l_oss.print( m_end_idx);
        //l_oss.print( " <b>num</b>: ");
        l_oss.print( (m_end_idx - m_begin_idx));
        if( !m_presentation.getPageParameter( "AID").equals( ""))
        {
            //l_oss.print( " <b>AID</b>: ");
            l_oss.print( m_presentation.getPageParameter( "AID"));
        }
        //l_oss.println( "<br/>");

        return l_oss.str();
    }
    
    public String set_session_vars()
    { return m_data.col( 0, mde_fields.m_scr_set_session_vars).getString(); }

    public String alternate_grid_proc()
    { return m_data.col( 0, mde_fields.m_scr_alternate_grid_proc).getString(); }

    public String grid_filter()
    { return m_data.col( 0, mde_fields.m_scr_grid_filter).getString(); }

    public String alternate_grid_xlt()
    { return m_data.col( 0, mde_fields.m_scr_alternate_grid_xlt).getString(); }

    public int alternate_grid_num_parms()
    { return m_data.col( 0, mde_fields.m_scr_alternate_grid_num_parms).getInt(); }

    public int wg_presentation_id()
    { return m_presentation == null
            ? 0
            : m_presentation.wg_presentation_id();
    }

    public int wg_screen_id()
    { return m_data.col( 0, mde_fields.m_scr_wg_screen_id).getInt(); }

    public String client()
    { return m_data.col( 0, mde_fields.m_scr_client).getString(); }

    public String generic_screen_id()
    { return m_data.col( 0, mde_fields.m_scr_generic_screen_id).getString(); }

    public String description()
    { return m_data.col( 0, mde_fields.m_scr_description).getString(); }

    public String cmnt_text()
    { return m_data.col( 0, mde_fields.m_scr_cmnt_text).getString(); }

    public String instr_text()
    { return m_data.col( 0, mde_fields.m_scr_instr_text).getString(); }

    public String alternate_file()
    { return m_data.col( 0, mde_fields.m_scr_alternate_file).getString(); }

    public String alternate_p_file()
    { return m_data.col( 0, mde_fields.m_scr_alternate_p_file).getString(); }

    public String update_only_flag()
    { return m_data.col( 0, mde_fields.m_scr_update_only_flag).getString(); }

    public String multi_row_block_flag()
    { return m_data.col( 0, mde_fields.m_scr_multi_row_block_flag).getString(); }

    public String validation_procedure()
    { return m_data.col( 0, mde_fields.m_scr_validation_procedure).getString(); }

    public String maintenance_procedure()
    { return m_data.col( 0, mde_fields.m_scr_maintenance_procedure).getString(); }

    public String multi_row_order_by()
    { return m_data.col( 0, mde_fields.m_scr_multi_row_order_by).getString(); }

    public String active_flag()
    { return m_data.col( 0, mde_fields.m_scr_active_flag).getString(); }

    public String created_by()
    { return m_data.col( 0, mde_fields.m_scr_created_by).getString(); }

    public String creation_date()
    { return m_data.col( 0, mde_fields.m_scr_creation_date).getString(); }

    public String last_updated_by()
    { return m_data.col( 0, mde_fields.m_scr_last_updated_by).getString(); }

    public String last_updated_date()
    { return m_data.col( 0, mde_fields.m_scr_last_updated_date).getString(); }

    public String action_procedure()
    { return m_data.col( 0, mde_fields.m_scr_action_procedure).getString(); }

    public String action_num_parms()
    { return m_data.col( 0, mde_fields.m_scr_action_num_parms).getString(); }

    public String multi_row_num_rows()
    { return m_data.col( 0, mde_fields.m_scr_multi_row_num_rows).getString(); }

    public int get_max_grid_size()
    throws wds_properties_exception
    {
        if( m_data.col( 0, mde_fields.m_scr_multi_row_num_rows).isNull())
            return m_presentation.properties().max_rows_per_page();
        return m_data.col( 0, mde_fields.m_scr_multi_row_num_rows).getInt();
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    , SQLException
    {
        a_out.println( "<h2>mde_screen Dump</h2>");
        m_data.dump( a_out);
        a_out.println( "<h4>Page Actions</h4>");
        m_page_actions.dump( a_out);
        a_out.println( "<h4>Row Actions</h4>");
        m_row_actions.dump( a_out);

        // Make sure we have loaded the groups.
        a_out.println( "<h4>Screen Element Groups</h4>");
        get_wds_group_query();
        m_wds_group_query.dump( a_out);
    }

    //=========================================================================
    // COLUMN CONSTANTS
    //=========================================================================
    //private static String m_col_a_wg_widget_type_code = "A_WG_WIDGET_TYPE_CODE";
    //private static String m_col_a_show_flag           = "A_SHOW_FLAG";
    //private static String m_col_a_field_label         = "A_FIELD_LABEL";
    //private static String m_col_a_required_flag       = "A_REQUIRED_FLAG";
    //private static String m_col_a_data_length         = "A_DATA_LENGTH";
    //private static String m_col_a_element_name        = "A_ELEMENT_NAME";
    //private static String m_col_a_update_allowed_flag = "A_UPDATE_ALLOWED_FLAG";
    //private static String m_col_b_table_name          = "B_TABLE_NAME";
    //private static String m_primary_key_seq           = "A_PRIMARY_KEY_SEQ";

    protected String add_alias( String a_alias, String a_code)
    throws wds_formating_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    {
        return add_alias( a_alias, a_code, null, null, 0, null, "");
    }

    protected String add_alias( String a_alias, String a_code, wds_xml_session a_session)
    throws wds_formating_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    {
        return add_alias( a_alias, a_code, a_session, null, 0, null, "");
    }

    protected String add_alias( String                                a_alias
                              , String                                a_code
                              , wds_xml_session                       a_session
                              , wds_query                             a_query
                              , int                                   a_row
                              , wds_hash                              a_request
                              , String                                a_prefix
                              )
    throws wds_formating_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    {
        m_log.debug( "mde_screen::add_alias: a_code: " + a_code);
        m_log.debug( "mde_screen::add_alias: a_query passed: " + (a_query != null ? "true" : "false"));
        m_log.debug( "mde_screen::add_alias: a_request passed: " + (a_request != null ? "true" : "false"));
        if( a_code.indexOf( '~') == -1)
            throw new wds_formating_exception ( a_alias + ":" + a_code + ": SQL Fragment needs a tilda in place of aliases: " + a_code + " ex: ~.first_name||', '||~.last_name");
        String l_str = wds_utils.regex_replace( a_code, "~", a_alias);

        if( a_session != null)
        {
            l_str = a_session.set_session_variables( l_str);
            m_log.debug( "mde_screen::add_alias: a_session load: " + l_str);
        }
        if( a_request != null)
        {
            l_str = set_form_variables( l_str, a_query, a_row, a_request, a_prefix);
            m_log.debug( "mde_screen::add_alias: a_request load: " + l_str);
        }
        else if( a_query != null)
        {
            l_str = set_form_variables( l_str, a_query, a_row, null, "");
            m_log.debug( "mde_screen::add_alias: a_query load: " + l_str);
        }
        else if( a_code.indexOf( '@') != -1)
        {
            m_log.debug( "mde_screen::add_alias: dependency redirect");
            Vector l_fragments = wds_utils.split( l_str, "@");
            for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
            {
                String l_frag = (String)l_fragments.get( a_frag_idx);
                //String l_dep_element_name = a_prefix.toUpperCase()
                //                          + (a_prefix.length() > 0 ? "_" : "")
                //                          + l_frag.toUpperCase();
                String l_dep_element_name = l_frag.toUpperCase();
                m_log.debug( "mde_screen::add_alias dep redirect to: " + l_dep_element_name);
                int l_iDepFormIndex = get_element_index( l_dep_element_name);
                if( m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_scr_default_sql).isNotNull())
                {
                    m_log.debug( "mde_screen::load_form where clause dependency default SQL: " + m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_scr_default_sql).getString());
                    String l_sql   = m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_scr_default_sql).getString();
                    l_sql          = a_session.set_session_variables( l_sql);
                  //l_sql          = set_form_variables( l_sql, a_query, a_row, a_request, a_prefix);
                    wds_query l_rs = m_presentation.db().select( l_sql);
                    if( l_rs.num_rows() != 1)
                        throw new mde_form_exception ( this,"Default SQL for dependent control " + l_dep_element_name + " returns " + l_rs.num_rows() + " rows");
                    l_fragments.set( a_frag_idx, l_rs.col( 0, 0).getString());
                }
                else if( m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_scr_default_value).isNotNull())
                {
                    l_str = a_session.set_session_variables( m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_scr_default_value).getString());
                    l_fragments.set( a_frag_idx, l_str);
                }
                else
                    throw new wds_formating_exception ( "inital pass at dependency does has no defult for control dependent on: " + l_dep_element_name + " code: " + a_code);
            }
            l_str = wds_utils.join( l_fragments);
            m_log.debug( "mde_screen::add_alias: dependency redirect" + l_str);
        }
        return l_str;
    }

    private int get_element_index( String l_form_element_name)
    throws wds_form_exception
    {
        int l_iDepFormIndex = -1;
        for( int k = m_begin_idx; k < m_end_idx; ++k)
        {
            m_log.debug( "mde_screen::get_element_index: cmp: "
                 + m_presentation.m_wds_query.col( k, mde_fields.m_scr_element_name).getString().toUpperCase()
                 + " and "
                 + l_form_element_name);
            if( m_presentation.m_wds_query.col( k, mde_fields.m_scr_element_name).getString().toUpperCase().equals( l_form_element_name))
            {
                l_iDepFormIndex = k;
                break;
            }
        }
        if( l_iDepFormIndex == -1)
            throw new wds_form_exception( "Dependent Key " + l_form_element_name + " is not a form element in this screen");
        return l_iDepFormIndex;
    }

    public int get_proc_grid_search_filled( wds_hash                              a_request
                                          , wds_oracle_sp                         a_sp
                                          , String                                a_prepend
                                          , String                                a_ob
                                          )
    throws wds_form_exception
    , SQLException
    , wds_pairs_exception
    {
        m_log.debug( "mde_screen::get_proc_grid_search_filled: enter");
        get_proc_filled( a_request, a_sp, a_prepend, mde_fields.m_scr_search_screen_seq);
        m_log.debug( "mde_screen::get_proc_grid_search_filled: ob: " + (a_ob == null ? "[NULL]" : a_ob));
        if( a_ob == null)
            a_sp.setStringNull();
        else
            a_sp.setString( a_ob);
        int l_return_val = a_sp.setOutInt();
                           a_sp.setOutString();
                           a_sp.setOutCursor();
        m_log.debug( "mde_screen::get_proc_grid_search_filled: returns: " + l_return_val);
        return l_return_val;
    }
    
    
    public int get_proc_cur_filled( wds_hash                              a_request
                                  , wds_oracle_sp                         a_sp
                                  , String                                a_prepend
                                  )
    throws wds_form_exception
    , SQLException
    , wds_pairs_exception
    {
        return get_proc_cur_filled( a_request, a_sp, a_prepend, mde_fields.m_scr_validation_proc_input_seq);
    }
    
    
    public int get_proc_cur_filled( wds_hash                              a_request
                                  , wds_oracle_sp                         a_sp
                                  , String                                a_prepend
                                  , String                                a_sequence
                                  )
    throws wds_form_exception
    , SQLException
    , wds_pairs_exception
    {
        get_proc_filled( a_request, a_sp, a_prepend, mde_fields.m_scr_validation_proc_input_seq);
        int l_return_val = a_sp.setOutInt();
                           a_sp.setOutString();
                           a_sp.setOutCursor();
        return l_return_val;
    }
    
    
    public void get_proc_filled( wds_hash                              a_request
                               , wds_oracle_sp                         a_sp
                               , String                                a_prepend
                               , String                                a_sequence
                               )
    throws wds_form_exception
    , SQLException
    , wds_pairs_exception
    {
        m_log.debug( "mde_screen::get_proc_filled enter");
        m_log.debug( "mde_screen::get_proc_filled a_sequence: " + a_sequence);
        Vector l_sidx = sort_all_seq( a_sequence);
        for( int z = m_begin_idx; z < m_end_idx; ++z)
        {
            int i = ((Integer)l_sidx.get( z - m_begin_idx)).intValue();
            if( m_presentation.m_wds_query.col( i, a_sequence).isNotNull())
            {
                m_log.debug( "mde_screen::get_proc_filled: iter: " + i);
                String l_type = m_presentation.m_wds_query.col( i, mde_fields.m_scr_data_type).getString();
                m_log.debug( "mde_screen::get_proc_filled: type: " + l_type);

                String l_name = ( a_prepend.length() > 0
                                ? a_prepend + "_"
                                : "")
                              + m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                m_log.debug( "mde_screen::get_proc_filled: l_name: " + l_name);

                String l_value = "";
                if( a_request.getParameter( l_name.toUpperCase()) == null)
                {
                    if( a_request.getParameter( "filter") == null)
                    {
                        String l_msg = "Argment to procedure " + l_name.toUpperCase() + " is not in form elements submitted";
                        m_log.debug( "mde_screen::get_proc_filled: " + l_msg);
                        throw new mde_form_exception ( this,l_msg);
                    }
                    else
                    {
                        wds_hash l_filter_hash = new wds_hash( a_request.getParameter( "filter"));
                        l_value = l_filter_hash.get( l_name.toUpperCase());
                        // In the case of a filter,
                        if( l_value == null)
                            l_value = "";
                    }
                }
                else
                    l_value = a_request.getParameter( l_name.toUpperCase());

                if( l_value == null)
                    throw new mde_form_exception ( this,"Could not load argument to procedure: " + l_name.toUpperCase());
                    
                m_log.debug( "mde_screen::get_proc_filled: l_value: " + l_value);

                if( l_type.equals( "VARCHAR2"))
                {
                    m_log.debug( "mde_screen::get_proc_filled: l_type: VARCHAR2");
                    if(    (l_value.equals( ""))
                        || (l_value.equals( wds_form.f_null_option)))
                        a_sp.setStringNull();
                    else
                        a_sp.setString( l_value);
                }
                else if( l_type.equals( "NUMBER"))
                {
                    m_log.debug( "mde_screen::get_proc_filled: l_type: NUMBER");
                    if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_orig_widget_type_code).getString().equals( "FLOAT"))
                        || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_orig_widget_type_code).getString().equals( "CURRENCY")))
                    {
                        m_log.debug( "mde_screen::get_proc_filled: l_type: NUMBER: FLOAT");
                        if(    (l_value.equals( ""))
                            || (l_value.equals( wds_form.f_null_option)))
                            a_sp.setFloatNull();
                        else
                            a_sp.setFloat( Float.parseFloat( l_value));
                    }
                    else
                    {
                        m_log.debug( "mde_screen::get_proc_filled: l_type: NUMBER: INT");
                        if(    (l_value.equals( ""))
                            || (l_value.equals( wds_form.f_null_option)))
                            a_sp.setIntNull();
                        else
                            a_sp.setInt( Integer.parseInt( l_value));
                    }
                }
                else if( l_type.equals( "DATE"))
                {
                    m_log.debug( "mde_screen::get_proc_filled: l_type: DATE");
                    if( l_value.equals( ""))
                        a_sp.setDateNull();
                    else
                        a_sp.setDate( new wds_dateobj( l_value));
                }
                else
                {
                    String l_err_msg = l_type + " NOT SUPPORTED AS PROCEDURE INPUT TYPE";
                    m_log.debug( "mde_screen::get_proc_filled: l_type: " + l_err_msg);
                    throw new wds_form_exception( l_err_msg);
                }
            }
        }
    }

    public wds_hash get_search_hash( HttpServletRequest  a_request)
    {
        m_log.debug( "mde_screen::get_search_hash");
        wds_hash l_hash = new wds_hash ();
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_screen_seq).isNotNull())
            {
                m_log.debug( "mde_screen::get_search_hash: idx: " + i);
                String  l_element_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                m_log.debug( "mde_screen::get_search_hash: found: " + l_element_name);
                if( a_request.getParameter( l_element_name) != null)
                {
                    String l_val = a_request.getParameter( l_element_name);
                    l_val = l_val.trim();
                    m_log.debug( "mde_screen::get_search_hash: val: " + l_val);
                    if(    (l_val.length() > 0)
                        && (!l_val.equals( wds_form.f_null_option)))
                        l_hash.add( l_element_name, l_val);
                }
            }
        }
        m_log.debug( "mde_screen::get_search_hash: return");
        return l_hash;
    }

    //public String grid_select( wds_xml_session a_session)
    //throws mde_select_exception
    //, wds_stream_exception
    //, wds_formating_exception
    //, wds_form_exception
    //{
    //    return grid_select( a_session, null);
    //}

    public String grid_select( wds_xml_session a_session, wds_hash a_filter, String a_ob)
    throws mde_select_exception
    , wds_stream_exception
    , wds_formating_exception
    , wds_form_exception
    , SQLException
    { // SUB OPTIMAL: Packing of found alias's
        m_log.debug( "mde_screen::grid_select");
        wds_sstream l_wos           = new wds_sstream ();
        wds_sstream l_where_clause  = new wds_sstream();
        //Hashtable   l_pk_sql        = new Hashtable();
        String      l_delim         = "select ";
        Hashtable   l_tables        = new Hashtable ();
        Hashtable   l_views         = new Hashtable ();
        Hashtable   l_fk_tables     = new Hashtable ();
        String      l_table_name    = "";
        String      l_alternate_view= "";

        if( m_presentation.m_wds_query.col( m_begin_idx, mde_fields.m_tbl_distinct_table_cols_flag).getString().equals( "Y"))
            l_delim = l_delim + "distinct ";

        //=====================================================================
        // Get the Foreign Key Information...
        //
        // Make the primary key SQL...
        //=====================================================================
        m_log.debug( "mde_screen::grid_select: sort_all_seq");
        Vector l_sidx = sort_all_seq( mde_fields.m_scr_show_on_grid_seq);
        m_log.debug( "mde_screen::grid_select: l_sidx size: " + l_sidx.size());

        for( int z = m_begin_idx; z < m_end_idx; ++z)
        {
            int i = ((Integer)l_sidx.get( z - m_begin_idx)).intValue();
            l_table_name              = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_table_name).getString();
            l_alternate_view          = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_alternate_view).getString();
            String l_element_name     = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
            String l_lov_table_name   = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString();
            String l_lov_key1_col     = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_key1_col).getString();
            String l_lov_col_descr    = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_descr).getString();

            String l_foreign_key_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString();
            String l_delim_iu_left    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
            String l_delim_iu_right   = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();

            m_log.debug( "mde_screen::grid_select: alias adj: "        + l_element_name);
            m_log.debug( "mde_screen::grid_select: l_alternate_view: " + l_alternate_view);

            if(    (m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_widget_class).getString().equals( "DROP"))
                && (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals("N"))
                     || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNotNull())
                     || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNotNull())))
            {
                if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_procedure).isNull())
                {
                    String l_alias = m_aliases.substring( l_fk_tables.size(), l_fk_tables.size() + 1);
                    m_log.debug( "mde_screen::alias fk_name: " + l_alias + " for " + l_lov_table_name + " using " + l_lov_key1_col);
                    l_fk_tables.put( new Integer (i), l_alias);

                    l_where_clause.print( "and a.");
                    l_where_clause.print( l_element_name);
                    l_where_clause.print( " = ");
                    l_where_clause.print( l_alias);
                    l_where_clause.print( ".");
                    l_where_clause.print( l_lov_key1_col);
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_required_flag).getString().equals( "N"))
                        l_where_clause.print( "(+)");
                    l_where_clause.println( "");

                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_static_where).isNotNull()) // Select for the grid
                    {
                        l_where_clause.print( "and (");
                        l_where_clause.print( add_alias( l_alias
                                                       , m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_static_where).getString()
                                                       , a_session));
                        l_where_clause.println( ")");
                    }
                }
                else if(    (a_filter != null)
                         && (    (a_filter.exists( l_element_name.toUpperCase()))
                              || (a_filter.exists( l_foreign_key_name.toUpperCase()))))
                {
                    l_where_clause.print( "and ");
                    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_left).getString());
                    l_where_clause.print( "a.");
                    l_where_clause.print( l_element_name);
                    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_right).getString());

                    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_left).getString());

                    l_where_clause.print( l_delim_iu_left);
                    //=========================================================
                    // DAE: Single Quote issues on searches...
                    //=========================================================
                    String l_cmp_value = a_filter.exists( l_element_name.toUpperCase())
                                       ? a_filter.get( l_element_name)
                                       : a_filter.get( l_foreign_key_name);
                    l_cmp_value = l_delim_iu_left.equals( "'") ? wds_utils.esq( l_cmp_value) : l_cmp_value;
                    l_where_clause.print( l_cmp_value);

                    //l_where_clause.print( a_filter.exists( l_element_name.toUpperCase())
                    //                    ? a_filter.get( l_element_name)
                    //                    : a_filter.get( l_foreign_key_name));

                    l_where_clause.println( l_delim_iu_right);

                    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_right).getString());
                }
                //else if(    (a_filter != null)
                //         && (a_filter.exists( l_foreign_key_name.toUpperCase())))
                //{
                //    l_where_clause.print( "and ");
                //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_left).getString());
                //    l_where_clause.print( "a.");
                //    l_where_clause.print( l_element_name);
                //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_right).getString());
                //
                //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_left).getString());
                //
                //    l_where_clause.print( l_delim_iu_left);
                //    l_where_clause.print( a_filter.get( l_foreign_key_name));
                //    l_where_clause.println( l_delim_iu_right);
                //
                //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_right).getString());
                //}
            }
            else if(    (a_filter != null)
                     && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals("N"))
                     && (    (a_filter.exists( l_element_name.toUpperCase()))
                          || (a_filter.exists( l_foreign_key_name.toUpperCase())))
                   )
            {
                l_where_clause.print( "and ");
                l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_left).getString());
                l_where_clause.print( "a.");
                l_where_clause.print( l_element_name);
                l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_right).getString());

                //l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_left).getString());
                l_where_clause.print( " ");
                l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_compare_left).getString());
                l_where_clause.print( " ");

                l_where_clause.print( l_delim_iu_left);

                //=============================================================
                // DAE: Single Quote issues on searches...
                //=============================================================
                String l_cmp_value = a_filter.exists( l_element_name.toUpperCase())
                                   ? a_filter.get( l_element_name)
                                   : a_filter.get( l_foreign_key_name);
                l_cmp_value = l_delim_iu_left.equals( "'") ? wds_utils.esq( l_cmp_value) : l_cmp_value;
                l_where_clause.print( l_cmp_value);

                //l_where_clause.print( a_filter.exists( l_element_name.toUpperCase())
                //                    ? a_filter.get( l_element_name)
                //                    : a_filter.get( l_foreign_key_name));

                l_where_clause.println( l_delim_iu_right);

                l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_right).getString());
            }
            //else if(    (a_filter != null)
            //         && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals("N"))
            //         && (a_filter.exists( l_foreign_key_name.toUpperCase()))
            //       )
            //{
            //    l_where_clause.print( "and ");
            //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_left).getString());
            //    l_where_clause.print( "a.");
            //    l_where_clause.print( l_element_name);
            //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_mod_delim_right).getString());
            //
            //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_left).getString());
            //
            //    l_where_clause.print( l_delim_iu_left);
            //    l_where_clause.print( a_filter.get( l_foreign_key_name));
            //    l_where_clause.println( l_delim_iu_right);
            //
            //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_compare_right).getString());
            //}

            //debug( "mde_screen::grid_select 3");
            if( !l_tables.containsKey( l_table_name))
                l_tables.put( l_table_name, l_table_name);
            if( !l_views.containsKey( l_alternate_view))
                l_views.put( l_alternate_view, l_alternate_view);
        }

        // For the moment, the system will be designed to have one table per screen.
        // We left the table at the field level so this may be expanded.
        if( l_tables.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: grid_select: too many tables for a screen (1): " + l_tables.size() + ".");
        if( l_views.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: grid_select: too many views for a screen.");

        for( int z = m_begin_idx; z < m_end_idx; ++z)
        {
            int i = ((Integer)l_sidx.get( z - m_begin_idx)).intValue();
            if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNotNull()))
            {
                m_bPrimarySeqDefined = m_bPrimarySeqDefined || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNotNull());
                m_bRowColDefined     = m_bRowColDefined     || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"));
                //debug( "mde_screen::grid_select 2");
                String l_element_name     = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                String l_foreign_key_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString();
                String l_delim_iu_left    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                String l_delim_iu_right   = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                String l_delim_s_left     = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_left).getString();
                String l_delim_s_right    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_right).getString();
                String l_lov_table_name   = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString();
                m_log.debug( "mde_screen::grid_select: building SQL for: " + l_element_name);

                // Make sure we filter the SQL.  (This should be only used by a single
                // search screen...
                if( a_filter != null)
                {
                    m_log.debug( "mde_screen::grid_select filtered:");
                    if(    (a_filter.exists( l_element_name.toUpperCase()))
                        || (a_filter.exists( l_foreign_key_name.toUpperCase())))
                    {
                        m_log.debug( "mde_screen::grid_select filter val:" + ( a_filter.exists( l_element_name.toUpperCase())
                                                                       ? a_filter.get( l_element_name)
                                                                       : a_filter.get( l_foreign_key_name)));
                        l_where_clause.print( "and ");
                        l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_mod_delim_left).getString());
                        l_where_clause.print( "a.");
                        l_where_clause.print( l_element_name);
                        l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_mod_delim_right).getString());
                        l_where_clause.print( " ");
                        l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_compare_left).getString());
                        l_where_clause.print( " ");
                        l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_ui_field_delim_left).getString());

                        //=====================================================
                        // DAE: Single Quote issues on searches...
                        //=====================================================
                        String l_cmp_value = a_filter.exists( l_element_name.toUpperCase())
                                           ? a_filter.get( l_element_name)
                                           : a_filter.get( l_foreign_key_name);
                        l_cmp_value = l_delim_iu_left.equals( "'") ? wds_utils.esq( l_cmp_value) : l_cmp_value;
                        l_where_clause.print( l_cmp_value);

                        //l_where_clause.print( a_filter.exists( l_element_name.toUpperCase())
                        //                    ? a_filter.get( l_element_name)
                        //                    : a_filter.get( l_foreign_key_name));
                        
                        l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_ui_field_delim_right).getString());
                        l_where_clause.println( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_compare_right).getString());
                    }
                    //if( a_filter.exists( l_foreign_key_name.toUpperCase()))
                    //{
                    //    m_log.debug( "mde_screen::grid_select filter val:" + ( a_filter.get( l_foreign_key_name)));
                    //    l_where_clause.print( "and ");
                    //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_mod_delim_left).getString());
                    //    l_where_clause.print( "a.");
                    //    l_where_clause.print( l_element_name);
                    //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_mod_delim_right).getString());
                    //    l_where_clause.print( " ");
                    //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_compare_left).getString());
                    //    l_where_clause.print( " ");
                    //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_ui_field_delim_left).getString());
                    //    l_where_clause.print( a_filter.get( l_foreign_key_name));
                    //    l_where_clause.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_ui_field_delim_right).getString());
                    //    l_where_clause.println( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_compare_right).getString());
                    //}
                }

                //if (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNotNull())
                //     || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_screen_seq).isNull()))
                //{
                    m_log.debug( "mde_screen::grid_select: additional filtering");
                    l_wos.print( l_delim);
                    if( l_fk_tables.containsKey( new Integer (i)))
                    {
                        String l_alias = (String)l_fk_tables.get( (Object)new Integer (i));

                        //Vector l_vec            = wds_utils.split( l_vals, "|||");
                        //debug( "mde_screen::alias building FK Exists: " + l_vals);

                        //String l_lov_col_descr  = (String)l_vec.get( 3);

                        // --> l_wos.print( "(");
                        // --> l_wos.print( l_alias);
                        // --> l_wos.print( ".");
                        // --> l_wos.print( m_presentation.m_wds_query.col( l_idx, mde_fields.m_scr_lov_col_code), a_session));
                        // --> l_wos.print( ")");
                        // -->
                        // --> l_wos.print( " as ");
                        // --> l_wos.print( l_element_name);
                        // --> l_wos.println( "_val");
                        // --> l_delim = ", ";

                        l_wos.print( "(");
                        l_wos.print( add_alias( l_alias
                                              , m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_descr).getString()
                                              , a_session));
                        l_wos.print( ")");
                    }
                    //else if( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_widget_class).getString().equals( "SDROP"))
                    //{
                    //   String l_data = m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString();
                    //    wds_hash l_vals = new wds_hash ();
                    //    l_vals.load_enc_delim( l_data);
                    //
                    //    l_wos.print( "(");
                    //    l_wos.print( l_vals.l_lov_col_descr);
                    //    l_wos.print( ")");
                    //}
                    else
                    {
                        m_log.debug( "mde_screen::grid_select 4");
                        l_wos.print( l_delim_s_left);
                        l_wos.print( "a.");
                        l_wos.print( l_element_name);
                        l_wos.print( l_delim_s_right);

                        String l_session_variable = m_presentation.m_wds_query.col( i, mde_fields.m_scr_session_variable).getString();
                        if( l_session_variable != "")
                        {
                            m_log.debug( "mde_screen::grid_select session_var:" + l_session_variable);
                            l_where_clause.print( "and ");
                            l_where_clause.print( "a.");
                            l_where_clause.print( l_session_variable);
                            l_where_clause.print( " = ");
                            l_where_clause.print( l_delim_iu_left);
                            l_where_clause.print( a_session.getValue( l_session_variable));
                            l_where_clause.println( l_delim_iu_right);
                        }
                    }
                    l_wos.print( " as ");
                    l_wos.println( l_element_name);
                    l_delim = ", ";
                //}
                //else
                //    m_log.debug( "mde_screen::grid_select: used only for search");
            }
        }
        m_log.debug( "mde_screen::grid_select end main loop");

        //if( a_filter != null)
        //{
        //    Enumeration l_enum = a_filter.keys();
        //    while( l_enum.hasMoreElements())
        //    {
        //        String l_key = (String)l_enum.nextElement();
        //        l_where_clause.print( "and ");
        //        l_where_clause.print( "a.");
        //        l_where_clause.print( l_key);
        //        l_where_clause.print( " = ");
        //        l_where_clause.print( l_delim_iu_left);
        //        l_where_clause.print( a_filter.get( l_key));
        //        l_where_clause.println( l_delim_iu_right);
        //    }
        //}

        m_log.debug( "mde_screen::grid_selecdt: The alternate_view is : " + l_alternate_view);
        if( l_alternate_view.length() > 0)
            l_wos.println( "from " + l_alternate_view + " a");
        else
            l_wos.println( "from " + l_table_name + " a");
        
        Enumeration l_frmTables = l_fk_tables.keys();
        while( l_frmTables.hasMoreElements())
        {
            Integer l_int            = (Integer)l_frmTables.nextElement();
            int     l_idx            = l_int.intValue();
            String  l_alias          = (String)l_fk_tables.get( (Object)l_int);
            String  l_lov_table_name = m_presentation.m_wds_query.col( l_idx, mde_fields.m_scr_lov_table_name).getString();

            l_wos.print( l_delim);
            l_wos.print( l_lov_table_name);
            l_wos.print( " ");
            l_wos.println( l_alias);
        }
        l_wos.println( "where 1=1");
        if( grid_filter().length() > 0)
            l_wos.print( " and (" + set_filter_variables( grid_filter(), a_filter) + ") ");

        l_wos.print( l_where_clause.str());

        if(    (m_presentation.maint_report_type().equals( "M"))
            && (m_bPrimarySeqDefined == false)
            && (m_bRowColDefined == true))
            throw new mde_select_exception ("No Primary Key Defined For This table where table_col_flag is set for some form elements");

        if( a_ob.length() > 0)
            l_wos.println( "order by " + a_ob);
        else if( multi_row_order_by().length() > 0)
            l_wos.println( "order by " + multi_row_order_by());

        return l_wos.str();
    }

    public wds_col execute_procedure( wds_hash a_data)
    throws wds_form_exception
    , SQLException
    , wds_stream_exception
    , mde_select_exception
    {
        m_log.debug( "mde_screen::execute_procedure");
        return execute_procedure( a_data, action_procedure(), true, "");
    }

    public wds_col execute_procedure( wds_hash a_data, String a_procedure_name, boolean a_bCheckProcedure, String a_sort_seq)
    throws wds_form_exception
    , SQLException
    , wds_stream_exception
    , mde_select_exception
    {
        m_log.debug( "mde_screen::execute_procedure");
        m_log.debug( "mde_screen::execute_procedure: a_data.size: " + a_data.size());
        m_log.debug( "mde_screen::execute_procedure: a_procedure_name: " + a_procedure_name);
        m_log.debug( "mde_screen::execute_procedure: a_bCheckProcedure: " + a_bCheckProcedure);
        m_log.debug( "mde_screen::execute_procedure: a_sort_seq: " + a_sort_seq);
        String l_sql = procedure( a_data, a_procedure_name, a_bCheckProcedure, a_sort_seq);
        m_presentation.sdebug( "<h4>Stored Proc Call</h4><p><b>sql:</b> " + l_sql + "</p>");
        wds_query l_rs = m_presentation.db().select( l_sql);
        m_log.debug( "mde_screen::execute_procedure: return from select");
        if(    (l_rs.num_rows() == 1)
            && (l_rs.num_cols() == 1))
        {
            m_presentation.sdebug( "<h4>Returns: " + l_rs.col( 0, 0).getString() + "</h4>");
            m_log.debug( "mde_screen::execute_procedure: Returns: " + l_rs.col( 0, 0).getString());
            return l_rs.col( 0, 0);
            //if( l_rs.col( 0, 0).getInt() < 0)
            //    throw new mde_select_exception ("Error in mde_screen::execute_procedure stored procedure: " + l_rs.col( 0, 0).getInt());
            //return l_rs.col( 0, 0).getInt();
        }
        else
            throw new mde_select_exception ("** UNEXPECTED: No Result set Returned...: ");
    }

    public String select_record( wds_xml_session a_session)
    throws mde_select_exception
    , wds_stream_exception
    {
        m_log.debug( "mde_screen::select");
        //debug( "mde_screen::select a");
        wds_sstream l_wos           = new wds_sstream ();
        //debug( "mde_screen::select b");
        wds_sstream  l_where_clause = new wds_sstream();
        //debug( "mde_screen::select c");
        String      l_delim         = "select ";
        //debug( "mde_screen::select d");
        Hashtable   l_tables        = new Hashtable ();
        Hashtable   l_views         = new Hashtable ();
        //debug( "mde_screen::select e");
        //Hashtable   l_pks           = new Hashtable ();
        //debug( "mde_screen::select f");
        String      l_table_name    = "";
        String      l_alternate_view= "";
        //debug( "mde_screen::select 1");
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
            {
                m_bPrimarySeqDefined = m_bPrimarySeqDefined || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNotNull());
                //debug( "mde_screen::select 2");
                l_table_name              = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_table_name).getString();
                l_alternate_view          = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_alternate_view).getString();
                String l_element_name     = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                String l_delim_iu_left    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                String l_delim_iu_right   = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                String l_delim_s_left     = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_left).getString();
                String l_delim_s_right    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_right).getString();

                //debug( "mde_screen::select 3");
                if( !l_tables.containsKey( l_table_name))
                    l_tables.put( l_table_name, l_table_name);
                if( !l_views.containsKey( l_alternate_view))
                    l_views.put( l_alternate_view, l_alternate_view);

                //debug( "mde_screen::select 4");
                l_wos.print( l_delim);
                l_wos.print( l_delim_s_left);
                l_wos.print( "a.");
                l_wos.print( l_element_name);
                l_wos.print( l_delim_s_right);
                l_wos.print( " as ");
                l_wos.println( l_element_name);
                l_delim = ", ";

                String l_session_variable = m_presentation.m_wds_query.col( i, mde_fields.m_scr_session_variable).getString();

                if( l_session_variable != "")
                {
                    l_where_clause.print( "and ");
                    l_where_clause.print( "a.");
                    l_where_clause.print( l_session_variable);
                    l_where_clause.print( " = ");
                    l_where_clause.print( l_delim_iu_left);
                    l_where_clause.print( a_session.getValue( l_session_variable));
                    l_where_clause.println( l_delim_iu_right);
                }

                //debug( "mde_screen::select 5");
                //if(!m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNull())
                //    l_pks.put( new Integer (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).getInt())
                //             , l_element_name);
            }
        }

        // For the moment, the system will be designed to have one table per screen.
        // We left the table at the field level so this may be expanded.
        if( l_tables.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: select: too many tables for a screen: " + l_tables.size() + ".");
        if( l_views.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: select: too many views for a screen.");

        if( l_alternate_view.length() > 0)
            l_wos.println( "from " + l_alternate_view + " a");
        else
            l_wos.println( "from " + l_table_name + " a");
        l_wos.println( "where 1=1");
        l_wos.print( l_where_clause.str());

        if( m_bPrimarySeqDefined == false)
            throw new mde_select_exception ("No Primary Key Defined For This table");

        return l_wos.str();
    }

    public String initialSort()
    {
        String l_col_name = "";
        int l_iGridSeqMin = 100000000;
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            m_log.debug( "mde_screen::initialSort 2");
            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNotNull())
            {
                m_log.debug( "mde_screen::initialSort 3");
                int l_iGridSeq = m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).getInt();
                m_log.debug( "mde_screen::initialSort 3a: " + l_iGridSeq);
                if( l_iGridSeq < l_iGridSeqMin)
                {
                    l_iGridSeqMin = l_iGridSeq;
                    l_col_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                    m_log.debug( "mde_screen::initialSort 4: " + l_iGridSeqMin + ":" + l_col_name);
                }
            }
        }
        return l_col_name != "" ? " order by client, " + l_col_name : "";
    }

    public wds_hash getPKs()
    {
        wds_hash l_pks = new wds_hash ();
        for( int i = m_begin_idx; i < m_end_idx; ++i)
            if(!m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNull())
                l_pks.add( m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString()
                         , "");
        return l_pks;
    }

    public wds_hash getPKs( wds_query a_query, int a_row)
    throws wds_form_exception
    {
        m_log.debug( "mde_screen::getPKs: enter");
        m_log.debug( "mde_screen::getPKs: a_row: " + a_row);
        wds_hash l_pks = new wds_hash ();
        m_log.debug( "mde_screen::getPKs: m_begin_idx: " + m_begin_idx);
        m_log.debug( "mde_screen::getPKs: m_end_idx: " + m_end_idx);
        for( int i = m_begin_idx; i < m_end_idx; ++i)
            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNotNull())
            {
                m_log.debug( "mde_screen::getPKs: found one...: " + i);
                String l_column_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                m_log.debug( "mde_screen::getPKs: found one: " + l_column_name);
                wds_col l_col = a_query.col( a_row, l_column_name);
                m_log.debug( "mde_screen::getPKs: col val: " + l_col.getString());
                l_pks.add( l_column_name
                         , l_col.getString());
            }
        if( l_pks.size() == 0)
            throw new mde_form_exception ( this,"mde_screen::getPKs: There is no primary key defined for this screen: pid: " 
                                         + m_presentation.wg_presentation_id()
                                         + " sid: "
                                         + wg_screen_id()
                                         );
        return l_pks;
    }

    public String update_record( wds_xml_session a_session, wds_hash a_data, wds_hash a_pks)
    throws wds_stream_exception
    {
        m_log.debug( "mde_screen::update");
        m_log.debug( "mde_screen::update a");
        wds_sstream l_wos           = new wds_sstream ();
        m_log.debug( "mde_screen::update b");
        wds_sstream  l_where_clause = new wds_sstream();
        m_log.debug( "mde_screen::update c");
        String      l_delim         = "set ";
        m_log.debug( "mde_screen::update d");
        Hashtable   l_tables        = new Hashtable ();
        Hashtable   l_views         = new Hashtable ();
        m_log.debug( "mde_screen::update e");
        String      l_table_name    = "";
        String      l_alternate_view= "";
        m_log.debug( "mde_screen::update f");
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNull())
                && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_update_allowed_flag).getString().equals( "Y")))
            {
                m_log.debug( "mde_screen::update 2");
                String l_element_name        = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                if( a_data.exists( l_element_name.toUpperCase()))
                {
                    String l_new_val = a_data.get( l_element_name.toUpperCase());

                    l_table_name                  = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_table_name).getString();
                    l_alternate_view              = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_alternate_view).getString();
                    String l_delim_iu_left        = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                    String l_delim_iu_right       = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                    String l_delim_s_left         = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_left).getString();
                    String l_delim_s_right        = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_right).getString();
                    String l_wb_widget_type_class = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_widget_class).getString();

                    m_log.debug( "mde_screen::update 3");
                    if( !l_tables.containsKey( l_table_name))
                        l_tables.put( l_table_name, l_table_name);
                    if( !l_views.containsKey( l_alternate_view))
                        l_views.put( l_alternate_view, l_alternate_view);

                    m_log.debug( "mde_screen::update 4");
                    l_wos.print( l_delim);
                    l_wos.print( l_element_name);
                    l_wos.print( " = ");
                    if(    (    (l_wb_widget_type_class.equals( "DROP"))
                             || (l_wb_widget_type_class.equals( "SDROP")))
                        && (l_new_val.equals( wds_form.f_null_option)))
                        l_wos.println( "null");
                    else if( l_new_val.length() == 0)
                        l_wos.println( "null");
                    else
                    {
                        l_wos.print( l_delim_iu_left);
                        l_wos.print( wds_utils.esq( l_new_val));
                        l_wos.println( l_delim_iu_right);
                    }
                    l_delim = ", ";


                    String l_session_variable = m_presentation.m_wds_query.col( i, mde_fields.m_scr_session_variable).getString();
                    if( l_session_variable != "")
                    {
                        l_where_clause.print( "and ");
                        l_where_clause.print( l_session_variable);
                        l_where_clause.print( " = ");
                        l_where_clause.print( l_delim_iu_left);
                        l_where_clause.print( a_session.getValue( l_session_variable));
                        l_where_clause.println( l_delim_iu_right);
                    }
                }
            }
        }

        for( int i = m_begin_idx; i < m_end_idx; ++i)
            if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_primary_key_seq).isNotNull()))
            {
                String l_element_name     = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                //if( a_data.exists( l_element_name.toUpperCase()))
                //{
                    String l_delim_iu_left    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                    String l_delim_iu_right   = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                    String l_pk_val           = a_pks.get( l_element_name);

                    l_where_clause.print( "and ");
                    l_where_clause.print( l_element_name);
                    l_where_clause.print( " = ");
                    l_where_clause.print( l_delim_iu_left);
                    l_where_clause.print( l_pk_val);
                    l_where_clause.println( l_delim_iu_right);
                //}
            }

        // For the moment, the system will be designed to have one table per screen.
        // We left the table at the field level so this may be expanded.
        if( l_tables.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: update: too many tables for a screen: " + l_tables.size() + ".");
        if( l_views.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: update: too many views for a screen.");

        l_wos.println( "where 1=1");
        l_wos.print( l_where_clause.str());

        return "update " + l_table_name + "\n" + l_wos.str();
    }

    public String insert_record( wds_xml_session a_session, wds_hash a_data)
    throws wds_stream_exception
    {
        m_log.debug( "mde_screen::insert");
        m_log.debug( "mde_screen::insert a");
        wds_sstream l_aos           = new wds_sstream ();
        m_log.debug( "mde_screen::insert b");
        wds_sstream l_vos           = new wds_sstream();
        m_log.debug( "mde_screen::insert c");
        String      l_delim         = "( ";
        m_log.debug( "mde_screen::insert d");
        Hashtable   l_tables        = new Hashtable ();
        Hashtable   l_views         = new Hashtable ();
        m_log.debug( "mde_screen::insert e");
        String      l_table_name    = "";
        String      l_alternate_view= "";
        m_log.debug( "mde_screen::insert f");
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            String l_element_name        = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
            m_log.debug( "mde_screen::insert: looking at: (" + i  + ") " + l_element_name + ":" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_sequence_name).getString());
            //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
            if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_sequence_name).isNotNull())
                || (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                     && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_flag).getString().equals( "Y"))
                   )
              )
            {
                m_log.debug( "mde_screen::insert 2");
                l_table_name                  = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_table_name).getString();
                l_alternate_view              = m_presentation.m_wds_query.col( i, mde_fields.m_tbl_alternate_view).getString();
                String l_sequence_name        = m_presentation.m_wds_query.col( i, mde_fields.m_scr_sequence_name).getString();
                String l_delim_iu_left        = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                String l_delim_iu_right       = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                String l_delim_s_left         = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_left).getString();
                String l_delim_s_right        = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_s_field_delim_right).getString();
                String l_wb_widget_type_class = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_widget_class).getString();

                if( l_tables.size() == 0)
                    l_aos.println( "insert into " + l_table_name);

                m_log.debug( "mde_screen::insert 3");
                if( !l_tables.containsKey( l_table_name))
                    l_tables.put( l_table_name, l_table_name);
                if( !l_views.containsKey( l_alternate_view))
                    l_views.put( l_alternate_view, l_alternate_view);

                m_log.debug( "mde_screen::insert 4");
                l_aos.print( l_delim);
                l_aos.println( l_element_name);

                l_vos.print( l_delim);
                m_log.debug( "mde_screen::insert 5");
                m_log.debug( "mde_screen::insert: l_element_name: " + l_element_name + ".");
                m_log.debug( "mde_screen::insert: upper(l_element_name): " + l_element_name.toUpperCase() + ".");
                String l_new_val = a_data.get( l_element_name.toUpperCase());
                m_log.debug( "mde_screen::insert: l_new_val: " + l_new_val + ".");
                m_log.debug( "mde_screen::insert: l_sequence_name: " + l_sequence_name + ".");
                m_log.debug( "mde_screen::insert: l_wb_widget_type_class: " + l_wb_widget_type_class + ".");
                m_log.debug( "mde_screen::insert: wds_form.f_null_option: " + wds_form.f_null_option + ".");
                if( l_sequence_name != "")
                {
                    m_log.debug( "mde_screen::insert 5a");
                    l_vos.println( l_sequence_name + ".nextval");
                }
                else if( l_new_val == null) // FCS added this because if l_new_val is null
                                            // calling its length method was causing a null 
                                            // pointer exception.
                {
                    m_log.debug( "mde_screen::insert 5c");
                    l_vos.println( "null");
                }
                else if(    (    (l_wb_widget_type_class.equals( "DROP"))
                              || (l_wb_widget_type_class.equals( "SDROP")))
                         && (l_new_val.equals( wds_form.f_null_option)))
                {
                    m_log.debug( "mde_screen::insert 5b");
                    l_vos.println( "null");
                }
                else if( l_new_val.length() == 0)
                {
                    m_log.debug( "mde_screen::insert 5d");
                    l_vos.println( "null");
                }
                else
                {
                    m_log.debug( "mde_screen::insert 5e");
                    l_vos.print( l_delim_iu_left);
                    l_vos.print( wds_utils.esq( l_new_val));
                    l_vos.println( l_delim_iu_right);
                }
                m_log.debug( "mde_screen::insert 6");
                l_delim = ", ";
            }
        }

        l_aos.println( ")");
        l_aos.println( "values");
        l_vos.println( ")");

        // For the moment, the system will be designed to have one table per screen.
        // We left the table at the field level so this may be expanded.
        if( l_tables.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: insert: too many tables for a screen: " + l_tables.size() + ".");
        if( l_views.size() != 1)
            throw new wds_stream_exception ("mde_select_exception: insert: too many views for a screen.");

        return l_aos.str() + l_vos.str();
    }

    private Vector sort_seq( String m_seq)
    {
        m_log.debug( "mde_screen::sort_seq");
        wds_sort_vector l_svec = new wds_sort_vector();
        for( int i = m_begin_idx; i < m_end_idx; ++i)
            if( m_presentation.m_wds_query.col( i, m_seq).isNotNull())
            {
                m_log.debug( "mde_screen::sort_seq: adding: " + i);
                l_svec.add( i, m_presentation.m_wds_query.col( i, m_seq).getInt());
            }
            else
                m_log.debug( "mde_screen::sort_seq: rejecting: " + i);

        return l_svec.get_vector();
    }

    public Vector sort_all_seq( String m_seq)
    {
        m_log.debug( "mde_screen::sort_all_seq");
        wds_sort_vector l_svec = new wds_sort_vector();
        int l_largeNumber = 10000;
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            //m_log.debug( "mde_screen::sort_all_seq: element_name: " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString());
            if( m_presentation.m_wds_query.col( i, m_seq).isNotNull())
            {
                //m_log.debug( "mde_screen::sort_all_seq: adding: " + i);
                l_svec.add( i, m_presentation.m_wds_query.col( i, m_seq).getInt());
            }
            else
            {
                //m_log.debug( "mde_screen::sort_all_seq: adding large: " + i);
                l_svec.add( i, ++l_largeNumber);
            }
            //m_log.debug( "mde_screen::sort_all_seq: element_name: " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString() + " is done");
        }
        return l_svec.get_vector();
    }

    private String procedure( wds_hash a_data
                            , String   a_procedure_name
                            , boolean  a_bCheckProcedure
                            , String   a_sort_seq)
    throws wds_form_exception
    , wds_stream_exception
    {
        m_log.debug( "mde_screen::procedure");
        m_log.debug( "mde_screen::procedure: a_procedure_name: " + a_procedure_name);
        m_log.debug( "mde_screen::procedure: a_bCheckProcedure: " + a_bCheckProcedure);
        m_log.debug( "mde_screen::procedure: a_sort_seq: " + a_sort_seq);
        if(    (a_bCheckProcedure == true)
            && (!m_presentation.maint_report_type().equals( "P")))
            throw new wds_form_exception( "mde_screen::procedure: maint_report_type != 'P'");
        m_log.debug( "mde_screen::procedure: loop");
        wds_sstream l_oss = new wds_sstream ();
        l_oss.println( "select " + a_procedure_name);
        String l_delim = "( ";

        if( a_sort_seq.length() > 0)
        {
            m_log.debug( "mde_screen::procedure: sort seq");
            Vector l_sidx = sort_seq( a_sort_seq);
            for( int k = 0; k < l_sidx.size(); ++k)
            {
                m_log.debug( "mde_screen::procedure: k: " + k);
                int i = ((Integer)l_sidx.get( k)).intValue();
                m_log.debug( "mde_screen::procedure: i: " + i);
                //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_screen_seq).isNotNull())
                //{
                    String l_element_name        = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                    String l_delim_iu_left       = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                    String l_delim_iu_right      = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                    String l_widget_class        = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_widget_class).getString();
                    m_log.debug( "mde_screen::procedure 2: " + l_element_name + ":" + l_widget_class);

                    l_oss.print( l_delim);
                    String l_new_val = a_data.get( l_element_name.toUpperCase());
                    if( l_new_val == null)
                        l_new_val = "";
                    m_log.debug( "mde_screen::procedure 2a: " + l_new_val);
                    //debug( "mde_screen::if vals: " + (l_new_val.length() == 0 ? "Yes" : "No")
                    //                     + " wc: " + (l_widget_class.equals( "DROP") ? "Yes" : "No")
                    //                     + " nv: " + (l_new_val.equals( wds_form.f_null_option) ? "Yes" : "No")
                    //                     );
                    
                    if(    (l_new_val.length() == 0)
                        || (    (    (l_widget_class.equals( "DROP"))
                                  || (l_widget_class.equals( "SDROP")))
                             && (l_new_val.equals( wds_form.f_null_option))))
                    {
                        m_log.debug( "mde_screen::procedure finding null");
                        l_oss.println( "null");
                    }
                    else
                    {
                        l_oss.print( l_delim_iu_left);
                        l_oss.print( l_delim_iu_left.equals( "'") 
                                   ? wds_utils.esq( l_new_val)
                                   : l_new_val
                                   );
                        l_oss.println( l_delim_iu_right);
                    }

                    l_delim = ", ";
                //}
            }
        }
        else
        {
            for( int i = m_begin_idx; i < m_end_idx; ++i)
            {
                if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_validation_proc_input_seq).isNotNull())
                {
                    String l_element_name    = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                    String l_delim_iu_left   = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString();
                    String l_delim_iu_right  = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString();
                    String l_widget_class    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_widget_class).getString();
                    m_log.debug( "mde_screen::procedure 02: " + l_element_name + ":" + l_widget_class);

                    l_oss.print( l_delim);
                    String l_new_val = a_data.get( l_element_name.toUpperCase());
                    if( l_new_val == null)
                        l_new_val = "";
                    m_log.debug( "mde_screen::procedure 02a: " + l_new_val);
                    //debug( "mde_screen::if vals: " + (l_new_val.length() == 0 ? "Yes" : "No")
                    //                     + " wc: " + (l_widget_class.equals( "DROP") ? "Yes" : "No")
                    //                     + " nv: " + (l_new_val.equals( wds_form.f_null_option) ? "Yes" : "No")
                    //                     );
                    if(    (l_new_val.length() == 0)
                        || (    (l_widget_class.equals( "DROP"))
                             && (l_new_val.equals( wds_form.f_null_option))))
                        l_oss.print( "null");
                    else
                    {
                        l_oss.print( l_delim_iu_left);
                        l_oss.print( l_delim_iu_left.equals( "'") 
                                   ? wds_utils.esq( l_new_val)
                                   : l_new_val
                                   );
                        l_oss.println( l_delim_iu_right);
                    }
                    l_delim = ", ";
                }
            }
        }

        l_oss.println( ") from dual");

        m_presentation.sdebug( "<h4>Stored Proc Call</h4><pre>" + l_oss.str() + "</pre>");

        return l_oss.str();
    }

    public wds_query load_values_primary( wds_xml_session a_session, wds_hash l_pks)
    throws mde_select_exception
    , wds_stream_exception
    , SQLException
    {
        m_log.debug( "mde_screen::load_values_primary");
        return load_values_query( a_session, l_pks, mde_fields.m_scr_primary_key_seq);
    }

    public wds_query load_values_foreign( wds_xml_session a_session, wds_hash l_pks)
    throws mde_select_exception
    , wds_stream_exception
    , SQLException
    {
        m_log.debug( "mde_screen::load_values_foreign");
        return load_values_query( a_session, l_pks, mde_fields.m_scr_foreign_key_seq);
    }

    private wds_query load_values_query( wds_xml_session a_session, wds_hash l_pks, String a_seq_field)
    throws mde_select_exception
    , wds_stream_exception
    , SQLException
    {
        m_log.debug( "mde_screen::load_values_query (1 arg)");
        l_pks.debugDump( "mde_screen::load_values_query: l_pks:");
        wds_sstream l_wos = new wds_sstream ();
        l_wos.print( this.select_record( a_session));
        int l_iCount = 0;
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            m_log.debug( "mde_screen::load_values_query: pk_idx: " + i + " : " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString());
            //if( !m_presentation.m_wds_query.col( i, a_seq_field).isNull())
            //{
                String l_element_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                String l_parent_element_name = l_element_name;
                if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).isNotNull())
                    l_parent_element_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString();
                if( l_pks.exists( l_parent_element_name))
                {
                    m_log.debug( "mde_screen::load_values_query: l_parent_element_name: " + l_parent_element_name);
                    String l_pk_val = l_pks.get( l_parent_element_name);
                    m_log.debug( "mde_screen::load_values_query: pk_val: " + l_pk_val);
                    l_wos.print( "and ");
                    l_wos.print( l_element_name);
                    l_wos.print( " = ");
                    l_wos.print( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString());
                    l_wos.print( l_pk_val);
                    l_wos.println( m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString());
                }
            //}
        }
        
        if( grid_filter().length() > 0)
            l_wos.println( "and (" + set_filter_variables( grid_filter(), l_pks) + ") ");
        if( multi_row_order_by().length() > 0)
            l_wos.println( "order by " + multi_row_order_by());
        
        m_log.debug( "mde_screen::load_values_query: sql: " + l_wos.str());
        m_selected_sql = l_wos.str();
        m_presentation.sdebug( "<h4>Selected SQL</h4><pre>" + m_selected_sql + "</pre>");
        wds_query l_values = m_presentation.db().select( m_selected_sql);
        return l_values;
    }

    private String get_select_sql( wds_xml_session                       a_session
                                 , int                                   i
                                 , String                                l_val
                                 , boolean                               l_read_only
                                 , wds_query                             a_vals
                                 , int                                   a_row
                                 , wds_hash                              a_request
                                 , String                                a_prefix
                                 , Vector                                l_params
                                 , String                                a_pks
                                 )
    throws wds_stream_exception
    , wds_formating_exception
    , wds_form_exception
    , wds_pairs_exception
    , SQLException
    {
        String l_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
        
        wds_sstream l_osql = new wds_sstream ();
        String l_lov_col_code = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_code).getString();

        m_log.debug( "mde_screen::get_select_sql: a_request sent: " + (a_request != null ? "YES" : "NO"));

        l_osql.print( "select a." + l_lov_col_code);
        l_osql.print( ", " + add_alias( "a", m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_descr).getString(), a_session, a_vals, a_row, a_request, a_prefix));
        l_osql.print( " from ");

        m_log.debug( "mde_screen::get_select_sql: CP 1");
        l_osql.print( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString());

        l_osql.print( " a where 1=1");
        
        m_log.debug( "mde_screen::get_select_sql: CP 2");
        if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).isNotNull())
        {
            String l_where_clause = "";
            //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).getString().indexOf( "$") != -1)
            //{
            //    m_log.debug( "mde_screen::get_select_sql: CP 3a");
            //    // This is new.  I am seeing if I can get one of the passed input varialbes.
            //    
            //    Vector l_vec = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).getString(), "$");
            //    if( a_pks.length() == 0)
            //        throw new wds_formating_exception ("There is no a_pks variable passed into mde_screen.get_select_sql");
            //    if( l_vec.size() % 2 != 1)
            //        throw new wds_formating_exception ("There are not pairs of $ in the lov_where clause for field " + l_name);
            //        
            //    wds_hash l_fks = new wds_hash (a_pks);
            //
            //    l_osql.print( " and ");
            //    for( int l_idx = 0; l_idx < l_vec.size(); l_idx += 2)
            //    {
            //        String l_parm_name = (String)l_vec.get( l_idx + 1);
            //        l_osql.print( (String)l_vec.get( l_idx));
            //        if( !l_fks.exists( l_parm_name))
            //            throw new wds_formating_exception ( l_parm_name + " not in a_fks");
            //        l_osql.print( l_fks.get( l_parm_name));
            //        //if( a_request.exists( l_parm_name))
            //        //    l_osql.print( a_request.get( l_parm_name));
            //        //else
            //        //{
            //        //    if( !a_request.exists( "I"))
            //        //        throw new wds_formating_exception ("Neither I nor " + l_parm_name + " exists as request parameter");
            //        //    wds_hash l_i_hash = new wds_hash (a_request.get( "I"));
            //        //    if( !l_i_hash.exists( l_parm_name))
            //        //        throw new wds_formating_exception ("Neither I nor l_parm_name exists as request parameter");
            //        //    l_osql.print( l_i_hash.get( l_parm_name));
            //        //}
            //    }
            //    l_osql.print( (String)l_vec.get( l_vec.size() - 1));
            //}
            //else
            //{
                m_log.debug( "mde_screen::get_select_sql: CP 3b");
                l_where_clause = add_alias( "a"
                                          , m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).getString()
                                          , a_session
                                          , a_vals
                                          , a_row
                                          , a_request
                                          , a_prefix);
                l_osql.print( " and " + l_where_clause);
            //}
        }
        if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_static_where).isNotNull())
        {
            m_log.debug( "mde_screen::get_select_sql: CP 4");
            String l_where_clause = add_alias( "a"
                                             , m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_static_where).getString()
                                             , a_session
                                             , a_vals
                                             , a_row
                                             , a_request
                                             , a_prefix);
            l_osql.print( " and " + l_where_clause);
        }

        //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).isNotNull())
        //{
        //    Vector l_fragments = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).getString(), "#");
        //    if( l_fragments.size() > 2)
        //    {
        //        for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
        //            l_fragments.set( a_frag_idx, a_session.getValue( (String)l_fragments.get( a_frag_idx)));
        //        l_osql.print( " and " + wds_utils.join( l_fragments));
        //    }
        //    else
        //        l_osql.print( " and " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_where).getString());
        //}

        //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_filter).isNotNull())
        //{
        //    Vector l_fragments = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_filter).getString(), "#");
        //    if( l_fragments.size() > 2)
        //        for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
        //            l_fragments.set( a_frag_idx, a_session.getValue( (String)l_fragments.get( a_frag_idx)));
        //    l_osql.print( " and " + wds_utils.join( l_fragments));
        //}

        //=====================================================================
        // DAE: This is an attempt to get the drop down list values and only select
        // one value.  The problem is that the list will be restricted by a default
        // If it is read only.  It seems that if a session variable is the default
        // That it will be included here.
        //=====================================================================
        m_log.debug( "mde_screen::get_select_sql: CP 5");
        if(    (l_read_only == true)
            && (l_val != "")
            && (l_lov_col_code.indexOf( '|') == -1))
        {
            m_log.debug( "mde_screen::get_select_sql: CP 6");
            l_osql.print( " and "
                        + l_lov_col_code
                        + " = "
                        + m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_left).getString()
                        + l_val
                        + m_presentation.m_wds_query.col( i, mde_fields.m_wgt_orig_ui_field_delim_right).getString()
                        );
        }
        
        if( l_params != null)
        {
            m_log.debug( "mde_screen::get_select_sql: CP 7");
            for( int z = 0; z < l_params.size(); z++)
            {
                m_log.debug( "mde_screen::get_select_sql: l_param(" + z + ")");
                wds_ro_pair l_pair = (wds_ro_pair)l_params.get( z);
                int l_idx = Integer.parseInt( l_pair.first());
                m_log.debug( "mde_screen::get_select_sql: l_param(" + l_idx + "," + l_pair.second() + ")");
                l_osql.print( " and "
                        + ( m_presentation.m_wds_query.col( l_idx, mde_fields.m_scr_lov_key1_col).isNull()
                          ? m_presentation.m_wds_query.col( l_idx, mde_fields.m_scr_element_name).getString()
                          : m_presentation.m_wds_query.col( l_idx, mde_fields.m_scr_lov_key1_col).getString()
                          )
                        + " = "
                        + m_presentation.m_wds_query.col( l_idx, mde_fields.m_wgt_orig_ui_field_delim_left).getString()
                        + (l_pair.second().equals( wds_form.f_null_option) ? "0" : l_pair.second())
                        + m_presentation.m_wds_query.col( l_idx, mde_fields.m_wgt_orig_ui_field_delim_right).getString()
                        );
            }
        }

        m_log.debug( "mde_screen::get_select_sql: CP 8");
        if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_fk_where).isNotNull())
        {
            m_log.debug( "mde_screen::get_select_sql: CP 9: [ " + i + "] :" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_fk_where).getString());
            Vector l_fragments = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_fk_where).getString(), "@");
            boolean l_bValidFilter = true;
            for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
            {
                m_log.debug( "mde_screen::get_select_sql: CP 9a: " + a_frag_idx);
                String l_frag = (String)l_fragments.get( a_frag_idx);
                l_frag = l_frag.toUpperCase();
                m_log.debug( "mde_screen::get_select_sql: CP 9b: " + l_frag);
                String l_fk_value = m_presentation.get_pk_value( l_frag);
                m_log.debug( "mde_screen::get_select_sql: CP 9c: " + l_fk_value);
                if( l_fk_value == null)
                    throw new mde_form_exception ( this, "lov_fk_where[ "
                                                 + i
                                                 + "]: "
                                                 + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_fk_where).getString()
                                                 + " cannot find alias in keys for fragment "
                                                 + l_frag);
                if( l_fk_value.length() == 0)
                {
                    m_log.debug( "mde_screen::get_select_sql: CP 10");
                    //throw new mde_form_exception ( this,"mde_screen::get_select_sql: fks: " + l_frag);
                    l_bValidFilter = false;
                    break;
                }
                l_fragments.set( a_frag_idx, l_fk_value);
                m_log.debug( "mde_screen::get_select_sql: CP 11");
            }
            if( l_bValidFilter)
            {
                m_log.debug( "mde_screen::get_select_sql: CP 12");
                l_osql.print( " and (" + wds_utils.join( l_fragments) + ")");
            }
        }

        m_log.debug( "mde_screen::get_select_sql: CP 13");
        if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_order_by).isNotNull())
            l_osql.print( " order by " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_order_by).getString());

        m_log.debug( "mde_screen::get_select_sql: CP 14");
        return l_osql.str();
    }

    public String set_filter_variables( String                              a_str
                                      , wds_hash                            a_filter)
    throws wds_stream_exception
    {
        Vector l_fragments = wds_utils.split( a_str, "!");
        if( l_fragments.size() > 1)
        {
            for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
            {
                String l_frag = (String)l_fragments.get( a_frag_idx);
                m_log.debug( "mde_screen::set_filter_variables: " + l_frag.toUpperCase());
                String l_request_val = a_filter.get( l_frag.toUpperCase());
                m_log.debug( "mde_screen::set_filter_variables: request_val: " + l_request_val);
            }
            return wds_utils.join( l_fragments);
        }
        return a_str;
    }

    public String set_form_variables( String                                a_str
                                    , wds_query                             a_query
                                    , int                                   a_row
                                    , wds_hash                              a_request
                                    , String                                a_prefix
                                    )
    throws wds_stream_exception
    {
        Vector l_fragments = wds_utils.split( a_str, "@");
        if( l_fragments.size() > 1)
        {
            for( int a_frag_idx = 1; a_frag_idx < l_fragments.size(); a_frag_idx += 2)
            {
                String l_frag = (String)l_fragments.get( a_frag_idx);
                m_log.debug( "mde_screen::set_form_variables: " + l_frag.toUpperCase());
                if( a_request != null)
                {
                    String l_elem_name = a_prefix.toUpperCase() 
                                       + (a_prefix.length() > 0 ? "_" : "")
                                       + l_frag.toUpperCase();
                    m_log.debug( "mde_screen::set_form_variables: from request: " + l_elem_name);
                    String l_request_val = a_request.getParameter( l_elem_name);
                    m_log.debug( "mde_screen::set_form_variables: request_val: " + l_request_val);
                    l_fragments.set( a_frag_idx, l_request_val);
                }
                else
                {
                    wds_col l_col = a_query.col( a_row, l_frag.toUpperCase());
                    l_fragments.set( a_frag_idx, l_col.getString());
                }
            }
            return wds_utils.join( l_fragments);
        }
        return a_str;
    }


    public void load_form( wds_xml_session a_session, wds_form a_form)
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        load_form( a_session // a_session
                 , a_form    // a_form
                 , ""        // a_pks
                 , ""        // a_prefix
                 , false     // a_bForceWriteable
                 , false     // a_bForceReadOnly
                 , null      // a_request
                 , ""        // a_filterSeq
                 , null      // a_vals
                 , 0         // a_row
                 , null      // a_filter
                 , null      // a_fks
                 , null      // a_fks2
                 );
    }

    public void load_form( wds_xml_session a_session, wds_form a_form, String a_pks)
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        load_form( a_session // a_session
                 , a_form    // a_form
                 , a_pks     // a_pks
                 , ""        // a_prefix
                 , false     // a_bForceWriteable
                 , false     // a_bForceReadOnly
                 , null      // a_request
                 , ""        // a_filterSeq
                 , null      // a_vals
                 , 0         // a_row
                 , null      // a_filter
                 , null      // a_fks
                 , null      // a_fks2
                );
    }

    public void load_form( wds_xml_session a_session
                         , wds_form        a_form
                         , String          a_pks
                         , String          a_prefix)
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        load_form( a_session // a_session
                 , a_form    // a_form
                 , a_pks     // a_pks
                 , a_prefix  // a_prefix
                 , false     // This allows ReadOnly attributes to work when false
                 , false     // This allows ReadOnly attributes to work when false
                 , null      // a_request
                 , ""        // a_filterSeq
                 , null      // a_vals
                 , 0         // a_row
                 , null      // a_filter
                 , null      // a_fks
                 , null      // a_fks2
                 );
    }

    public void load_form( wds_xml_session                       a_session
                         , wds_form                              a_form
                         , String                                a_pks
                         , String                                a_prefix
                         , boolean                               a_bForceWriteable
                         , boolean                               a_bForceReadOnly
                         )
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        load_form( a_session            // a_session
                 , a_form               // a_form
                 , a_pks                // a_pks
                 , a_prefix             // a_prefix
                 , a_bForceWriteable    // This allows ReadOnly attributes to work when false
                 , a_bForceReadOnly     // This allows ReadOnly attributes to work when false
                 , null                 // a_request
                 , ""                   // a_filterSeq
                 , null                 // a_vals
                 , 0                    // a_row
                 , null                 // a_filter
                 , null                 // a_fks
                 , null                 // a_fks2
                 );
    }

    public void load_form( wds_xml_session                       a_session
                         , wds_form                              a_form
                         , String                                a_pks
                         , String                                a_prefix
                         , boolean                               a_bForceWriteable
                         , boolean                               a_bForceReadOnly
                         , wds_hash                              a_request
                         , String                                a_filterSeq
                         , wds_query                             a_vals
                         , int                                   a_row
                         )
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        load_form( a_session            // a_session
                 , a_form               // a_form
                 , a_pks                // a_pks
                 , a_prefix             // a_prefix
                 , a_bForceWriteable    // This allows ReadOnly attributes to work when false
                 , a_bForceReadOnly     // This allows ReadOnly attributes to work when false
                 , a_request            // a_request
                 , a_filterSeq          // a_filterSeq
                 , a_vals               // a_vals
                 , a_row                // a_row
                 , null                 // a_filter
                 , null                 // a_fks
                 , null                 // a_fks2
                 );
    }

    public static mde_error_handling process_error( wds_oracle_sql a_db
                                                  , int            a_wg_presentation_id
                                                  , int            a_wg_screen_id
                                                  , String         a_exception_message)
    throws SQLException
    , wds_stream_exception
    {
        if( a_exception_message == null)
            return new mde_error_handling();
        
        wds_dateobj  l_now  = new wds_dateobj ();
        m_log.debug( "mde_screen::process_error: enter: elapsed: " + l_now.elapsed());
        wds_query l_rs = a_db.select( "select error_sqlcode"
                                    + ", output_error_text "
                                    + ", email_flag "
                                    + "from wg_error_handling "
                                    + "where ("
                                             + "(" + a_wg_presentation_id + " = 0) "
                                             + "or (wg_presentation_id is null) "
                                             + "or (wg_presentation_id = " + a_wg_presentation_id + ")"
                                          + ") "
                                    + "and ("
                                            + "(" + a_wg_screen_id + " = 0) "
                                            + "or (wg_screen_id is null) "
                                            + "or (wg_screen_id = " + a_wg_screen_id + ")"
                                          + ") "
                                    //=========================================
                                    // Added by DAE:6/4/2005 so we could process
                                    // "catch all" error messages.  Also, we needed
                                    // to allow error messages in WG_ERROR_HANDLING
                                    // that had neither WG_PRESENTATION_ID or
                                    // WG_SCREEN_ID set.  This was previously enforced
                                    // with a trigger that has been dropped.
                                    //=========================================
                                    + "order by (wg_screen_id + wg_presentation_id) asc "
                                             + ", wg_screen_id asc "
                                             + ", wg_presentation_id asc "
                                    );

        m_log.debug( "mde_screen::process_error: iterating loop size: " + l_rs.num_rows());
        for( int i = 0; i < l_rs.num_rows(); ++i)
        {
            //m_log.debug( "mde_screen::process_error: iterating loop " + i);
            //m_log.debug( "mde_screen::process_error: iterating loop " + (a_exception_message == null));
            //m_log.debug( "mde_screen::process_error: iterating loop " + (l_rs.col( i, 0).isNull() ? "true" : "false"));
            if( a_exception_message.indexOf( l_rs.col( i, 0).getString()) != -1)
            {
                m_log.debug( "mde_screen::process_error: found error msg: " + l_now.elapsed());
                return new mde_error_handling( l_rs.col( i, 1).isNull()
                                               ? a_exception_message
                                               : l_rs.col( i, 1).getString()
                                             , l_rs.col( i, 2).getString()
                                             );
            }
        }

        m_log.debug( "mde_screen::process_error: default error msg: " + l_now.elapsed());
            return new mde_error_handling();
    }

    public mde_error_handling process_error( String a_exception_message)
    throws SQLException
    , wds_stream_exception
    {
        return process_error( m_presentation.db()
                            , m_presentation.wg_presentation_id()
                            , wg_screen_id()
                            , a_exception_message);
    }

    public static void setListInt( wds_oracle_sp                         a_sp
                                 , wds_hash                              a_request
                                 , String                                a_col_name)
    throws wds_form_exception
    , SQLException
    {
        if( a_request.getParameter( a_col_name) == null)
            throw new wds_form_exception ( "mde_screen::setListInt: Column does not exist: " + a_col_name);
        if( a_request.getParameter( a_col_name).equals( wds_form.f_null_option))
            a_sp.setIntNull();
        else
            a_sp.setInt( Integer.parseInt( a_request.getParameter( a_col_name)));
    }

    public static void setListString( wds_oracle_sp                         a_sp
                                    , wds_hash                              a_request
                                    , String                                a_col_name)
    throws wds_form_exception
    , SQLException
    {
        if( a_request.getParameter( a_col_name) == null)
            throw new wds_form_exception ( "mde_screen::setInt: Column does not exist: " + a_col_name);
        if( a_request.getParameter( a_col_name).equals( wds_form.f_null_option))
            a_sp.setIntNull();
        else
            a_sp.setString( a_request.getParameter( a_col_name));
    }

    public static void setInt( wds_oracle_sp                         a_sp
                             , wds_hash                              a_request
                             , String                                a_col_name)
    throws wds_form_exception
    , SQLException
    {
        if( a_request.getParameter( a_col_name) == null)
            throw new wds_form_exception ( "mde_screen::setInt: Column does not exist: " + a_col_name);
        if( a_request.getParameter( a_col_name).equals( ""))
            a_sp.setIntNull();
        else
            a_sp.setInt( Integer.parseInt( a_request.getParameter( a_col_name)));
    }

    public static void setString( wds_oracle_sp                         a_sp
                                , wds_hash                              a_request
                                , String                                a_col_name)
    throws wds_form_exception
    , SQLException
    {
        if( a_request.getParameter( a_col_name) == null)
            throw new wds_form_exception ("mde_screen::setInt: Column does not exist: " + a_col_name);
        if( a_request.getParameter( a_col_name).equals( ""))
            a_sp.setIntNull();
        else
            a_sp.setString( a_request.getParameter( a_col_name));
    }

    public static void setDate( wds_oracle_sp                         a_sp
                              , wds_hash                              a_request
                              , String                                a_col_name)
    throws wds_form_exception
    , SQLException
    {
        if( a_request.getParameter( a_col_name) == null)
            throw new wds_form_exception ("mde_screen::setInt: Column does not exist: " + a_col_name);
        if( a_request.getParameter( a_col_name).equals( ""))
            a_sp.setDateNull();
        else
            a_sp.setDate( new wds_dateobj( a_request.getParameter( a_col_name)));
    }

    public void set_values( wds_form a_form, wds_hash a_hash, String l_prefix)
    throws wds_form_exception
    , wds_stream_exception
    {
        set_values( a_form, a_hash, l_prefix, true);
    }

    public void set_values( wds_form a_form, wds_hash a_hash, String l_prefix, boolean a_bReadOnly)
    throws wds_form_exception
    , wds_stream_exception
    {
        Enumeration l_enum = a_hash.keys();
        while( l_enum.hasMoreElements())
        {
            String l_hidx = (String)l_enum.nextElement();
            String l_hval = a_hash.get( l_hidx);
            m_log.debug( "mde_screen::set_value: l_hidx(1): " + l_hidx + ".");
            m_log.debug( "mde_screen::set_value: l_hval(1): " + l_hval + ".");

            for( int i = m_begin_idx; i < m_end_idx; ++i)
                if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString().equals( l_hidx))
                {
                    l_hidx = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                    m_log.debug( "mde_screen::set_values: l_hidx changed: " + l_hidx);
                    break;
                }
            m_log.debug( "mde_screen::set_values: l_hidx: " + l_hidx);
            m_log.debug( "mde_screen::set_values: l_hval: " + l_hval);
            wds_element l_elem = a_form.get_element( (l_prefix.length() > 0 ? l_prefix + "_" : "")
                                                   + l_hidx);
            if( l_elem != null)
            {
                l_elem.setVal( l_hval);
                if( a_bReadOnly)
                    l_elem.set_read_only();
            }
            else
                m_log.debug( "mde_screen::set_values: Could not find element");
        }
        m_log.debug( "mde_screen::set_values: complete");
    }
    
    private class CDepVals
    {
        public CDepVals
        ( String  a_prefix
        , String  a_name
        , int     a_i
        , boolean a_bKillSQLSelect)
        {
            m_prefix          = a_prefix;
            m_name            = a_name;
            m_i               = a_i;
            m_bKillSQLSelect  = a_bKillSQLSelect;
        }

        String prefix()
        { return m_prefix; }

        String name()
        { return m_name; }

        int i()
        { return m_i; }

        boolean bKillSQLSelect()
        { return m_bKillSQLSelect; }

        private  String   m_prefix;
        private  String   m_name;
        private  int      m_i;
        private  boolean  m_bKillSQLSelect;
    }
        
    public void load_form( wds_xml_session                       a_session
                         , wds_form                              a_form
                         , String                                a_pks
                         , String                                a_prefix
                         , boolean                               a_bForceWriteable
                         , boolean                               a_bForceReadOnly
                         , wds_hash                              a_request
                         , String                                a_filterSeq
                         , wds_query                             a_vals
                         , int                                   a_row
                         , wds_hash                              a_filter
                         , wds_hash                              a_fks
                         , wds_hash                              a_fks2
                         )
    throws SQLException
    , wds_oracle_exception
    , wds_stream_exception
    , wds_pairs_exception
    , wds_form_exception
    , wds_formating_exception
    , wds_properties_exception
    {
        m_log.debug( "mde_screen::load_form: enter");
        

    	try
        {
    		int lintScreenActionId = 0;
    		int lintPresId = 0;
    		int lintScreenId = 0;
    		try
    		{
    			//Screen Action ID
    		}
            catch(Exception ex) 
            {
            	m_log.debug( "########################eXCEPTION in finding screen action id ######################## "+ex.getMessage());
            }

            try
            {
            	lintPresId = m_presentation.wg_presentation_id(); 
            }
            catch(Exception exf) 
            {
            	m_log.debug( "@@@@@EXCEPTION in finding Presentation ID"+exf.getMessage());
            }
     
            
            try
            {
            	lintScreenId = m_wg_screen_id;
            }
            catch(Exception exx) 
            {
            	m_log.debug( "@@@@@EXCEPTION in finding screen id"+exx.getMessage());
            }

            m_presentation.db().execute("INSERT INTO wg_menu_requests(menu_title,wg_presentation_id,wg_screen_id,wg_screen_action_id,login_user_id)" +
        		" VALUES('"+this.description()+"',"+lintPresId+","+lintScreenId+","+lintScreenActionId+",'"+this.getSessionString( "USER_ID")+"')");
        }
        catch(Exception e)
        { 
        	m_log.debug( "Error in updating menu requests");
        }
        finally
        {
        } 
        

      //a_form.add( new wds_frm_section( a_form, instr_text()));
        a_form.add( new wds_transparent( a_form, "PRES_ID", "" + m_presentation.wg_presentation_id()));
        a_form.add( new wds_transparent( a_form, "SCRN_ID", "" + m_wg_screen_id));
        if( a_pks.length() != 0)
        a_form.add( new wds_transparent( a_form, "I", "" + a_pks));

        m_log.debug( "mde_screen::load_form: a_request sent: " + (a_request != null ? "YES" : "NO"));
        m_log.debug( "mde_screen::load_form: a_vals sent: " + (a_vals != null ? "YES" : "NO"));
        m_log.debug( "mde_screen::load_form: m_begin_idx: " + m_begin_idx);
        m_log.debug( "mde_screen::load_form: m_end_index: " + m_end_idx);
        m_log.debug( "mde_screen::load_form: a_filterSeq: " + a_filterSeq);
        m_log.debug( "mde_screen::load_form: a_prefix   : " + a_prefix);
        for( int i = m_begin_idx; i < m_end_idx; ++i)
        {
            String l_name = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
            m_log.debug( "mde_screen::load_form element: " + l_name);
            //if(    (    (a_filterSeq.length() == 0)
            //         || (m_presentation.m_wds_query.col( i, a_filterSeq).isNotNull()))
            //    && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y")))
            m_log.debug( "mde_screen::load_form a_filterSeq.length(): " + a_filterSeq.length());
            m_log.debug( "mde_screen::load_form a_filterSeq: " + a_filterSeq);
            m_log.debug( "mde_screen::load_form table_col_flag: " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString());
            m_log.debug( "mde_screen::load_form table_col_flag: " + ( m_presentation.m_wds_query.col( i, a_filterSeq).isNull()
                                                              ? "null"
                                                              : "NOT NULL"));
            if(    (    (!a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))
                     && (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                          || (m_presentation.maint_report_type().equals( "P")))) // Parameter screens don't have to have table_col_flag set.
                || (    (a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))
                     && (m_presentation.m_wds_query.col( i, a_filterSeq).isNotNull()))
              )
            {
                m_log.debug( "mde_screen::load_form col: " + i);

                String  l_default_value       = m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_value).getString();
                l_default_value = a_session.set_session_variables( l_default_value);

                if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_sql).isNotNull())
                {
                    m_presentation.sdebug( "<h4>Element " + l_name + " Default Sql</h4><p>" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_sql).getString() + "</p>");
                    m_log.debug( "mde_screen::load_form query set: " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_sql).getString());
                    String l_sql   = m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_sql).getString();
                    l_sql          = a_session.set_session_variables( l_sql);
                  //l_sql          = set_form_variables( l_sql, null, 0, a_request, a_prefix);
                    wds_query l_rs = m_presentation.db().select( l_sql);
                    if( l_rs.num_rows() == 1)
                        l_default_value = l_rs.col( 0, 0).getString();
                    else
                        throw new mde_form_exception ( this,"Default SQL for " + l_name + " returns " + l_rs.num_rows() + " rows");
                }

                String  l_wb_widget_type_class = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_widget_class).getString();
                boolean l_read_only            = m_presentation.m_wds_query.col( i, mde_fields.m_scr_read_only_flag).getString().equals( "Y") ? true : false;
                String  l_text                 = m_presentation.m_wds_query.col( i, mde_fields.m_scr_field_label).getString();
                
                //String  l_val                  = l_default_value;

                                               // DAE: Preventing Search Screens from defaulting
                String  l_val                  = (    (a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))
                                                   && (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_wg_search_widget_type_code).getString().equals( "TRISTATE"))
                                                        || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_wg_search_widget_type_code).getString().equals( "TRISTATE_YN"))
                                                      )
                                                 )
                                               ? ""
                                               : l_default_value;
                boolean l_required             = m_presentation.m_wds_query.col( i, mde_fields.m_scr_required_flag).getString().equals( "Y") ? true : false;
                int     l_size                 = m_presentation.m_wds_query.col( i, mde_fields.m_scr_data_length).getInt();
                boolean l_update_allowed       = m_presentation.m_wds_query.col( i, mde_fields.m_scr_update_allowed_flag).getString().equals( "Y") ? true : false;
                boolean l_show                 = m_presentation.m_wds_query.col( i, mde_fields.m_scr_show_flag).getString().equals( "Y") ? true : false;
                String  l_lov_procedure        = m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_procedure).getString();

                m_log.debug( "mde_screen::load_form *!!* Element data for " + l_name + " *!!*");
                m_log.debug( "mde_screen::load_form l_read_only: " + l_read_only);
                m_log.debug( "mde_screen::load_form l_wb_widget_type_class: " + l_wb_widget_type_class);
                m_log.debug( "mde_screen::load_form l_text: " + l_text);
                m_log.debug( "mde_screen::load_form l_val: " + l_val);
                m_log.debug( "mde_screen::load_form l_required: " + l_required);
                m_log.debug( "mde_screen::load_form l_size: " + l_size);
                m_log.debug( "mde_screen::load_form l_update_allowed: " + l_update_allowed);
                m_log.debug( "mde_screen::load_form l_show: " + l_show);
                m_log.debug( "mde_screen::load_form l_lov_procedure: " + l_lov_procedure);

                wds_element l_elem = null;

                if( a_prefix != "")
                    l_name = a_prefix + "_" + l_name;
                l_name = l_name.toUpperCase();

                //if( a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))
                //    l_val = "";

                m_log.debug( "mde_screen::load_form (10a0):" + l_name);
                m_log.debug( "mde_screen::load_form (10a1):" + l_val);
                m_log.debug( "mde_screen::load_form (10a2):" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_value).getString());
                if(    (a_request != null)
                    && (a_prefix.length() == 0)
                    && (a_request.getParameter( "self") != null)
                  )
                {
                    m_log.debug( "mde_screen::load_form (10a2-a):" + l_name);
                    if( a_request.getParameter( l_name) == null)
                        throw new mde_form_exception ( this,"** UNEXPECTED: Search form dependent recall for element " + l_name + " does not have value");
                    l_val = a_request.getParameter( l_name);
                }
                else if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_value).isNotNull())
                         && (l_val.length() == 0)
                         // DAE: Preventing Search Screens from defaulting
                         && (    (!a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))
                              || (    (!m_presentation.m_wds_query.col( i, mde_fields.m_scr_wg_search_widget_type_code).getString().equals( "TRISTATE"))
                                   && (!m_presentation.m_wds_query.col( i, mde_fields.m_scr_wg_search_widget_type_code).getString().equals( "TRISTATE_YN"))
                                 )
                            )
                       )
                {
                    m_log.debug( "mde_screen::load_form (10a2-b):" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_value).getString());
                    l_val = a_session.set_session_variables( m_presentation.m_wds_query.col( i, mde_fields.m_scr_default_value).getString());
                }
                m_log.debug( "mde_screen::load_form (10a3):" + l_val);

                if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_field_section_header).isNotNull())
                    && (a_filterSeq.length() == 0))
                    a_form.add( new wds_frm_section( a_form, m_presentation.m_wds_query.col( i, mde_fields.m_scr_field_section_header).getString()));

                m_log.debug( "mde_screen::load_form (10a)");
                if(    (!m_presentation.maint_report_type().equals( "P"))
                    && (a_filterSeq.equals( mde_fields.m_scr_search_screen_seq)))
                {
                    // I am assuming that this is a search screen.  (It should be the
                    // only type of screen that fits the criteria in the above if
                    // statement
                    l_read_only = false;
                    m_log.debug( "mde_screen::load_form change l_read_only (1): " + l_read_only);
                    l_required = m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_required_flag).getString().equals( "Y")
                               ? true
                               : false;
                }
                else if( a_bForceReadOnly == true)
                {
                    l_read_only = true;
                    m_log.debug( "mde_screen::load_form change l_read_only (2): " + l_read_only);
                }
                else if (a_bForceWriteable == true)
                {
                    l_read_only = false;
                    m_log.debug( "mde_screen::load_form change l_read_only (3): " + l_read_only);
                }
                else if(    (l_update_allowed == false)
                         && (a_vals != null))
                {
                    l_read_only = true;
                    m_log.debug( "mde_screen::load_form change l_read_only (4): " + l_read_only);
                }

                // check if field needs to have value set from hash table, only do it if l_val is null
                // will also affect read_only so do here after read only set
                if ((l_val.length() == 0)
                   && (a_fks != null || a_fks2 != null))
                {
                    m_log.debug( "mde_screen::load_form: hash_FKs start.");
                    if (a_fks != null) // must do first because a_fks2 should override a_fks if both set same field
                    {
                        m_log.debug( "mde_screen::load_form: hash_FKs a_fks start.");
                        Enumeration l_enum = a_fks.keys();
                        while( l_enum.hasMoreElements())
                        {
                            String l_hidx = (String)l_enum.nextElement();
                            String l_hval = a_fks.get( l_hidx);
                            m_log.debug( "mde_screen::load_form: hash_FKs a_fks l_hidx: " + l_hidx + ".");
                            m_log.debug( "mde_screen::load_form: hash_FKs a_fks l_hval: " + l_hval + ".");
                            // check if element affected is the current element in the outer loop
                            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString().equals( l_hidx))
                            {
                                // we have a match, set value, read_only and break loop
                                m_log.debug( "mde_screen::load_form: hash_FKs a_fks l_val before change: " + l_val + ".");
                                m_log.debug( "mde_screen::load_form: hash_FKs a_fks l_read_only before change: " + l_read_only + ".");
                                l_val       = l_hval;
                                l_read_only = true;
                                break;
                            } // end item matches
                        } // end while loop
                    } // end deal with a_fks
                    if (a_fks2 != null) // must do second because a_fks2 should override a_fks if both set same field
                    {
                        m_log.debug( "mde_screen::load_form: hash_FKs a_fks2 start.");
                        Enumeration l_enum = a_fks2.keys();
                        while( l_enum.hasMoreElements())
                        {
                            String l_hidx = (String)l_enum.nextElement();
                            String l_hval = a_fks2.get( l_hidx);
                            m_log.debug( "mde_screen::load_form: hash_FKs a_fks2 l_hidx: " + l_hidx + ".");
                            m_log.debug( "mde_screen::load_form: hash_FKs a_fks2 l_hval: " + l_hval + ".");
                            // check if element affected is the current element in the outer loop
                            if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString().equals( l_hidx))
                            {
                                // we have a match, set value, read_only and break loop
                                m_log.debug( "mde_screen::load_form: hash_FKs a_fks2 l_val before change: " + l_val + ".");
                                m_log.debug( "mde_screen::load_form: hash_FKs a_fks2 l_read_only before change: " + l_read_only + ".");
                                l_val = l_hval;
                                l_read_only = true;
                                break;
                            } // end item matches
                        } // end while loop fks2
                    } // end deal with a_fks2
                } // end hash tables passed in and value not null

                m_log.debug( "mde_screen::load_form (10b): " + l_show);
                boolean l_bDropControl = false;
                if(    (l_show == false)
                    && (!a_filterSeq.equals( mde_fields.m_scr_search_screen_seq))) // If this not a search creen form rendering
                {
                    m_log.debug( "mde_screen::load_form (11)");
                    a_form.add( l_elem = new wds_hidden( a_form, l_name, l_val));
                }
                else if( l_wb_widget_type_class.equals( "SDROP"))
                {
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).isNotNull())
                    {
                        m_log.debug( "mde_screen::load_form (12a)");
                        Vector l_vec = wds_utils.getVectorPairs( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString());
                        m_log.debug( "mde_screen::load_form (12b)");
                        a_form.add( l_elem = new wds_sel_query( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        m_log.debug( "wds_sel_query( a_form, " + (l_read_only ? "true" : "false")
                                               + ", \"" + l_text
                                               + "\", \"" + l_name
                                               + "\", \"" + l_val
                                               + "\", " + (l_required ? "true" : "false")
                                               + ", l_hash_vector);");
                        m_log.debug( "mde_screen::load_form (12e)");
                    }
                    else
                        a_form.add( l_elem = new wds_frm_section (a_form, "** SDROP " + l_name + "(" + l_text + ") is not configured properly"));
                }
                else if(    (l_wb_widget_type_class.equals( "DROP"))
                         || (l_wb_widget_type_class.equals( "ALL_THAT_APPLY"))
                         || (l_wb_widget_type_class.equals( "MULTSEL"))
                         || (l_wb_widget_type_class.equals( "RADIO"))
                         || (l_wb_widget_type_class.equals( "RADIOHORIZ"))
                         || (l_wb_widget_type_class.equals( "DROPTEXT"))
                       )
                {
                    l_bDropControl = true;
                    if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_procedure).isNull())
                        && (    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).isNull())
                             || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_key1_col).isNull())
                             || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_code).isNull())
                             || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_col_descr).isNull())))
                        throw new mde_form_exception ( this, l_name + ": DROP class defined but LOV not setup correctly.  "
                                                     + "lov procedure: '" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_procedure).getString() + "' "
                                                     + "or ("
                                                     + "lov_table_name: '" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString() + "' "
                                                     + "and "
                                                     + "lov_key1_col: '"   + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString() + "' "
                                                     + "and "
                                                     + "lov_col_code: '"   + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString() + "' "
                                                     + "and "
                                                     + "lov_col_descr: '"  + m_presentation.m_wds_query.col( i, mde_fields.m_scr_lov_table_name).getString() + "' "
                                                     + ") needs to be defined.");
                    m_log.debug( "mde_screen::load_form (13)");
                    boolean l_bKillSQLSelect = false;
                    Vector l_vec = null;
                    Vector l_params = new Vector ();
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_dep_key1_tbl_col).isNotNull())
                    {
                        m_log.debug( "mde_screen::load_form (130-1)");
                        CDepVals l_DepVals = setupControlDependency( a_form, a_request, l_params, a_prefix, l_name, l_bKillSQLSelect, i);
                        a_prefix           = l_DepVals.prefix();
                        l_name             = l_DepVals.name();
                        i                  = l_DepVals.i();
                        l_bKillSQLSelect   = l_DepVals.bKillSQLSelect();
                    }
                    if(    (l_lov_procedure.length() > 0)
                        && (l_bKillSQLSelect == false))
                    {
                        m_log.debug( "mde_screen::load_form (131-1): " + l_params.size());
                        wds_oracle_sp l_proc = new wds_oracle_sp( m_presentation.get_base_connection(), l_lov_procedure, 3 + l_params.size());
                        for( int z = 0; z < l_params.size(); ++z)
                        {
                            m_log.debug("mde_screen::load_form in param iteration: " + z + ".");
                            wds_ro_pair l_pair = (wds_ro_pair)l_params.get( z);
                            String l_data_type = m_presentation.m_wds_query.col( Integer.parseInt( l_pair.first()), mde_fields.m_scr_data_type).getString();
                            String l_fcs_temp_name = m_presentation.m_wds_query.col( Integer.parseInt( l_pair.first()), mde_fields.m_scr_element_name).getString();
                            m_log.debug("mde_screen::load_form data type for param " + z + " is " + l_data_type + ".");
                            m_log.debug("mde_screen::load_form element for param " + z + " is " + l_fcs_temp_name + ".");
                            if( l_data_type.equals( "VARCHAR2"))
                            {
                                if( l_pair.second().equals( wds_form.f_null_option))
                                    l_proc.setStringNull();
                                else
                                    l_proc.setString( l_pair.second());
                            }
                            else if (l_data_type.equals( "NUMBER"))  // should we not be able to handle floats and decimals?
                            {
                                if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_orig_widget_type_code).getString().equals( "FLOAT"))
                                    || (m_presentation.m_wds_query.col( i, mde_fields.m_scr_orig_widget_type_code).getString().equals( "CURRENCY")))
                                {
                                    m_log.debug( "mde_screen::get_proc_filled: l_type: NUMBER: FLOAT");
                                    if(    (l_pair.second().equals( ""))
                                        || (l_pair.second().equals( wds_form.f_null_option)))
                                        l_proc.setFloatNull();
                                    else
                                        l_proc.setFloat( Float.parseFloat( l_pair.second()));
                                }
                                else
                                {
                                    if( l_pair.second().equals( wds_form.f_null_option))
                                        l_proc.setIntNull();
                                    else
                                        l_proc.setInt( Integer.parseInt( l_pair.second()));
                                }
                            }
                            else
                                throw new wds_form_exception( "No Stored Proc Type for  " + l_data_type);
                        }
                        l_proc.setOutCursor();
                        l_proc.setOutInt();
                        l_proc.setOutString();
                        m_log.debug( "mde_screen::load_form (131b) Execute");
                        m_presentation.sdebug( "<h4>Stored Proc Call</h4><p><b>sql:</b> " + l_proc.exec_str() + "</p>");
                        l_proc.execute();

                        m_log.debug( "mde_screen::load_form (131c) load vec");
                        l_vec = l_proc.getQueryVector();
                        l_proc.closeStmt();
                        m_log.debug( "mde_screen::load_form (131d) Size: " + l_vec.size());
                    } // end of lov_procedure for drop down
                    else
                    {
                        String l_sql = "";
                        // This is used when a default is not set properly.
                        if( l_bKillSQLSelect == true)
                            l_sql = "select 0 as code, 1 as descr from dual where 0=1";
                        else
                            l_sql = get_select_sql( a_session, i, l_val, l_read_only, a_vals, a_row, a_request, a_prefix, l_params, a_pks);
                        m_presentation.sdebug( "<h4>Element " + l_name + " sql</h4><p>" + l_sql + "</p>");
                        m_log.debug( "mde_screen::load_form (13b): " + l_sql);
                        l_vec = m_presentation.db().selectNameValueVector( l_sql);
                        m_log.debug( "mde_screen::load_form (13d)");
                    }

                    if( l_wb_widget_type_class.equals( "ALL_THAT_APPLY"))
                    {
                        a_form.add( l_elem = new wds_cb_values( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        m_log.debug( "wds_cb_values( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", l_hash_vector);");
                        m_log.debug( "mde_screen::load_form (13e1)");
                    }
                    else if( l_wb_widget_type_class.equals( "MULTSEL"))
                    {
                      //a_form.add( l_elem = new wds_cb_values( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        a_form.add( l_elem = new wds_sel_query( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec, 6, false));
                        m_log.debug( "wds_sel_query( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", l_hash_vector"
                                           + ", 6"
                                           + ", false);");
                        m_log.debug( "mde_screen::load_form (13e2)");
                    }
                    else if(    (l_wb_widget_type_class.equals( "RADIO"))
                             || (l_wb_widget_type_class.equals( "RADIOHORIZ"))
                           )
                    {
                        boolean l_bStackRadios = l_wb_widget_type_class.equals( "RADIOHORIZ") ? false : true;
                        a_form.add( l_elem = new wds_radio( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec, l_bStackRadios));
                        m_log.debug( "wds_radio( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", l_hash_vector"
                                           + ", " + (l_bStackRadios ? "true" : "false")
                                           + ");");
                        m_log.debug( "mde_screen::load_form (13e3)");
                    } // end of radio and radiohoriz
                    else if (l_wb_widget_type_class.equals( "DROP"))
                    {
                        wds_sel_query l_e = null;

                        //boolean l_bDontForce = m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "DROPNF");
                        //m_log.debug( "mde_screen::load_form (13e3a): " + l_bDontForce);
                        String l_widget_name = "";
                        if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "DROPNF"))
                        {
                            l_widget_name = "wds_sel_query_nf";
                            a_form.add( l_e = new wds_sel_query_nf( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        }
                        else if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "DROP_PICK1"))
                        {
                            l_widget_name = "wds_sel_query_pick1";
                            a_form.add( l_e = new wds_sel_query_pick1( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        }
                        else
                        {
                            l_widget_name = "wds_sel_query";
                            a_form.add( l_e = new wds_sel_query( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                        }
                        l_elem = l_e;
                        //if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).isNotNull())
                        if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).isNotNull())
                            && (    (!a_filterSeq.equals( ""))
                                 || (!m_presentation.maint_report_type().equals( "M")))
                          )
                        {
                            Vector l_pair = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString(), "=");
                            if( l_pair.size() != 2)
                                throw new wds_pairs_exception ("DROP: Bad Static Data for element " 
                                                              + l_name 
                                                              + " entered in is '" 
                                                              + m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString() 
                                                              + " of length "
                                                              + m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString().length()
                                                              + ".  This is intended to be a name=value pair to represent the 'null' selection.");
                            l_e.set_null( (String)l_pair.get( 0), (String)l_pair.get( 1));
                        }
                        m_log.debug( l_widget_name
                             + "( a_form, " + (l_read_only ? "true" : "false")
                                               + ", \"" + l_text
                                               + "\", \"" + l_name
                                               + "\", \"" + l_val
                                               + "\", " + (l_required ? "true" : "false")
                                               + ", l_hash_vector);");
                        m_log.debug( "mde_screen::load_form (13e4)");
                    } // end of drop
                    else if (l_wb_widget_type_class.equals( "DROPTEXT"))
                    {
                        wds_sel_query l_e = null;
                        if (l_vec.size() == 0)  // must draw a text box for user entry
                        {
                          m_log.debug( "mde_screen::load_form (18)");
                          int l_maxlength = l_size;
                          l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                          a_form.add( l_elem = new wds_text( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                          m_log.debug( "wds_text( a_form, " + (l_read_only ? "true" : "false")
                                            + ", \"" + l_text
                                            + "\", \"" + l_name
                                            + "\", \"" + l_val
                                            + "\", " + (l_required ? "true" : "false")
                                            + ", " + l_size
                                            + ", " + l_maxlength
                                            + ");");
                        }  // end of text part of drop text
                        else  // has values so must be a dropdown box, use a select object so user can choose from list
                        {
                          a_form.add( l_e = new wds_sel_query( a_form, l_read_only, l_text, l_name, l_val, l_required, l_vec));
                          l_elem = l_e;
                          m_log.debug( "mde_screen::load_form (18a)");
                          if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).isNotNull())
                          {
                              Vector l_pair = wds_utils.split( m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString(), "=");
                              if( l_pair.size() != 2)
                                  throw new wds_pairs_exception ("Bad Static Data for element " + l_name);
                              l_e.set_null( (String)l_pair.get( 0), (String)l_pair.get( 1));
                          }
                          m_log.debug( "wds_sel_query( a_form, " + (l_read_only ? "true" : "false")
                                                 + ", \"" + l_text
                                                 + "\", \"" + l_name
                                                 + "\", \"" + l_val
                                                 + "\", " + (l_required ? "true" : "false")
                                                 + ", l_hash_vector);");
                          m_log.debug( "mde_screen::load_form (13e3)");
                        } // end of drop part of drop text
                    } // end of DROPTEXT
                } // end of drop, all_that_apply, radio, radiohoriz, droptext
                else if( l_wb_widget_type_class.equals( "CHECK"))
                {
                    m_log.debug( "mde_screen::load_form (14)");
                    a_form.add( l_elem = new wds_checkbox( a_form, l_read_only, l_text, l_name, l_val, l_required));
                    m_log.debug( "wds_checkbox( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "RCHECK"))
                {
                    m_log.debug( "mde_screen::load_form (14)");
                    a_form.add( l_elem = new wds_rcheckbox( a_form, l_read_only, l_text, l_name, l_val, l_required));
                    m_log.debug( "wds_rcheckbox( a_form, " + (l_read_only ? "true" : "false")
                                            + ", \"" + l_text
                                            + "\", \"" + l_name
                                            + "\", \"" + l_val
                                            + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "TRISTATE"))
                {
                    m_log.debug( "mde_screen::load_form (14)");
                    a_form.add( l_elem = new wds_tri_state( a_form
                                                          , l_read_only
                                                          , l_text
                                                          , l_name
                                                          , l_val.equals( "") ? wds_form.f_null_option : l_val
                                                          , l_required));
                    m_log.debug( "wds_tri_state( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "TRISTATE_YN"))
                {
                    m_log.debug( "mde_screen::load_form (14b)");
                    a_form.add( l_elem = new wds_tri_state_yn( a_form
                                                             , l_read_only
                                                             , l_text
                                                             , l_name
                                                             , l_val.equals( "") ? wds_form.f_null_option : l_val
                                                             , l_required));
                    m_log.debug( "wds_tri_state_yn( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "TRISTATE_SCN568"))
                {
                    m_log.debug( "mde_screen::load_form (14)");
                    a_form.add( l_elem = new wds_tri_state_scrn568( a_form
                                                                  , l_read_only
                                                                  , l_text
                                                                  , l_name
                                                                  , l_val.equals( "") ? wds_form.f_null_option : l_val
                                                                  , l_required));
                    m_log.debug( "wds_tri_state_scrn568( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                
                else if( l_wb_widget_type_class.equals( "DATETIME"))
                {
                    m_log.debug( "mde_screen::load_form (15)");
                    a_form.add( l_elem = new wds_datetime( a_form, l_read_only, l_text, l_name, l_val, l_required));
                    m_log.debug( "wds_datetime( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "DATE_MMYYYY"))
                {
                    m_log.debug( "mde_screen::load_form (15)");
                    a_form.add( l_elem = new wds_date_mmyyyy( a_form, l_read_only, l_text, l_name, l_val, l_required));
                    m_log.debug( "wds_date_mmyyyy( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                }
                else if( l_wb_widget_type_class.equals( "DATE"))
                {
                    m_log.debug( "mde_screen::load_form (15)");
                    a_form.add( l_elem = new wds_date( a_form, l_read_only, l_text, l_name, l_val, l_required));
                    m_log.debug( "wds_date( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false") + ");");
                    l_elem.setWidgetText (m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_instruction_text).getString());
                }
                else if( l_wb_widget_type_class.equals( "CURRENCY"))
                {
                    m_log.debug( "mde_screen::load_form (16-0)");
                    a_form.add( l_elem = new wds_money( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size));
                    m_log.debug( "wds_money( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "NUM"))
                {
                    m_log.debug( "mde_screen::load_form (16)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_int_size()) ? properties().max_int_size() : l_size;
                    a_form.add( l_elem = new wds_int( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_int( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "SRCH_NUM"))
                {
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).isNull())
                        throw new mde_form_exception ( this,"The " + l_name + " SCRN_NUM widget type has to have SRCH_PRESENTATION_ID set");

                    m_log.debug( "mde_screen::load_form (16b)");
                    a_form.add( l_elem = new wds_srch_int( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size
                                                         , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getString()
                                                         , m_presentation.getPageParameter( "AID")
                                                         , a_prefix
                                                         , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                                         ));
                    m_log.debug( "wds_srch_int( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getInt()
                                           + ", " + m_presentation.getPageParameter( "AID")
                                           + ", '" + a_prefix
                                           + "', '" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                           + "');");
                }
                else if( l_wb_widget_type_class.equals( "SRCH_ALPHANUM"))
                {
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).isNull())
                        throw new mde_form_exception ( this,"The " + l_name + " SCRN_SLPHANUM widget type has to have SRCH_PRESENTATION_ID set");

                    m_log.debug( "mde_screen::load_form (16c)");
                    a_form.add( l_elem = new wds_srch_alphanum( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size
                                                              , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getString()
                                                              , m_presentation.getPageParameter( "AID")
                                                              , a_prefix
                                                              , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                                              ));
                    m_log.debug( "wds_srch_alphanum( a_form, " + (l_read_only ? "true" : "false")
                                             + ", \"" + l_text
                                             + "\", \"" + l_name
                                             + "\", \"" + l_val
                                             + "\", " + (l_required ? "true" : "false")
                                             + ", " + l_size
                                             + ", " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getInt()
                                             + ", " + m_presentation.getPageParameter( "AID")
                                             + ", '" + a_prefix
                                             + "', '" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                             + ");");
                }
                else if( l_wb_widget_type_class.equals( "SRCH_TEXT_DISP"))
                {
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).isNull())
                        throw new mde_form_exception ( this, "The " + l_name + " SCRN_TEXT widget type has to have SRCH_PRESENTATION_ID set");

                    m_log.debug( "mde_screen::load_form (16c2)");
                    a_form.add( l_elem = new wds_srch_text_disp( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size
                                                               , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getString()
                                                               , m_presentation.getPageParameter( "AID")
                                                               , a_prefix
                                                               , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                                               ));
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "SRCH_UTEXT_DISP"))
                        ((wds_srch_base)l_elem).ForceUpper();
                                                               
                    m_log.debug( "wds_srch_text_disp( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getInt()
                                           + ", " + m_presentation.getPageParameter( "AID")
                                           + ", '" + a_prefix
                                           + "', '" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                           + ");");
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "SRCH_TXT_DISPNV"))
                    {
                        m_log.debug( "wds_srch_text_disp: NO VALIDATION!");
                        ((wds_srch_text_disp)l_elem).RepressValidation();
                    }
                }
                else if( l_wb_widget_type_class.equals( "SRCH_TEXT"))
                {
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).isNull())
                        throw new mde_form_exception ( this,"The " + l_name + " SCRN_TEXT widget type has to have SRCH_PRESENTATION_ID set");

                    m_log.debug( "mde_screen::load_form (16c2)");
                    a_form.add( l_elem = new wds_srch_text( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size
                                                          , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getString()
                                                          , m_presentation.getPageParameter( "AID")
                                                          , a_prefix
                                                          , m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                                          ));
                    if( m_presentation.m_wds_query.col( i, mde_fields.m_scr_virt_widget_type_code).getString().equals( "SRCH_UTEXT"))
                        l_elem.setMoreAttrib( " onChange=\"this.value = this.value.toUpperCase();\" ");
                    m_log.debug( "wds_srch_text( a_form, " + (l_read_only ? "true" : "false")
                                      + ", \"" + l_text
                                      + "\", \"" + l_name
                                      + "\", \"" + l_val
                                      + "\", " + (l_required ? "true" : "false")
                                      + ", " + l_size
                                      + ", " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_presentation_id).getInt()
                                      + ", " + m_presentation.getPageParameter( "AID")
                                      + ", \"" + a_prefix
                                      + "\", \"" + m_presentation.m_wds_query.col( i, mde_fields.m_scr_search_pres_filter).getString()
                                      + "\");");
                }
                else if( l_wb_widget_type_class.equals( "FLOAT"))
                {
                    m_log.debug( "mde_screen::load_form (17)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_int_size()) ? properties().max_int_size() : l_size;
                    a_form.add( l_elem = new wds_float( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_float( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "PERCENT"))
                {
                    m_log.debug( "mde_screen::load_form (17a)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_int_size()) ? properties().max_int_size() : l_size;
                    a_form.add( l_elem = new wds_percent( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_percent( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "PASSWORD"))
                {
                    m_log.debug( "mde_screen::load_form (18)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_pass( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_pass( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "TEXT"))
                {
                    m_log.debug( "mde_screen::load_form (18)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_text( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_text( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "UTEXT"))
                {
                    m_log.debug( "mde_screen::load_form (18a)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_utext( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_utext( a_form, " + (l_read_only ? "true" : "false")
                                          + ", \"" + l_text
                                          + "\", \"" + l_name
                                          + "\", \"" + l_val
                                          + "\", " + (l_required ? "true" : "false")
                                          + ", " + l_size
                                          + ", " + l_maxlength
                                          + ");");
                }
                else if( l_wb_widget_type_class.equals( "UCTEXT"))
                {
                    m_log.debug( "mde_screen::load_form (18a)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_uctext( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_uctext( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "LCTEXT"))
                {
                    m_log.debug( "mde_screen::load_form (18b)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_lctext( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_lctext( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "TEXTAREA"))
                {
                    m_log.debug( "mde_screen::load_form (18c)");
                    a_form.add( l_elem = new wds_textarea( a_form
                                                         , l_read_only
                                                         , l_text
                                                         , l_name
                                                         , l_val
                                                         , l_required
                                                         , l_size
                                                         , m_presentation.properties().textarea_rows()
                                                         , m_presentation.properties().textarea_cols()
                                                         , ""));
                    m_log.debug( "wds_textarea( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + m_presentation.properties().textarea_rows()
                                           + ", " + m_presentation.properties().textarea_cols()
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "LIKE"))
                {
                    m_log.debug( "mde_screen::load_form (19)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_like( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_like( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else if( l_wb_widget_type_class.equals( "EMAIL"))
                {
                    m_log.debug( "mde_screen::load_form (20)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_email_addr( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_email_addr( a_form, " + (l_read_only ? "true" : "false")
                                        + ", \"" + l_text
                                        + "\", \"" + l_name
                                        + "\", \"" + l_val
                                        + "\", " + (l_required ? "true" : "false")
                                        + ", " + l_size
                                        + ", " + l_maxlength
                                        + ");");
                }
                else if( l_wb_widget_type_class.equals( "UCONTAINSLIKE"))
                {
                    m_log.debug( "mde_screen::load_form (21)");
                    int l_maxlength = l_size;
                    l_size = (l_size > properties().max_text_size()) ? properties().max_text_size() : l_size;
                    a_form.add( l_elem = new wds_ucontainslike( a_form, l_read_only, l_text, l_name, l_val, l_required, l_size, l_maxlength));
                    m_log.debug( "wds_like( a_form, " + (l_read_only ? "true" : "false")
                                           + ", \"" + l_text
                                           + "\", \"" + l_name
                                           + "\", \"" + l_val
                                           + "\", " + (l_required ? "true" : "false")
                                           + ", " + l_size
                                           + ", " + l_maxlength
                                           + ");");
                }
                else
                    a_form.add( l_elem = new wds_frm_section (a_form, "** UNRECOGNIZED TYPE: " + l_wb_widget_type_class + " for " + l_name + "(" + l_text + ") is not configured properly"));

                m_log.debug( "mde_screen::load_form: help_text: " + m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).getString());
                if (l_elem != null)
                {
                    m_log.debug( "mde_screen::load_form: Setting element values");
                    //debug( "mde_screen::load_form: l_bDropControl: " + l_bDropControl);
                    //debug( "mde_screen::load_form: dep_key1_tbl_col.isNotNull(): " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_dep_key1_tbl_col).isNotNull());
                    if(    (l_bDropControl == false)
                        && (m_presentation.m_wds_query.col( i, mde_fields.m_scr_dep_key1_tbl_col).isNotNull()))
                    {
                        m_log.debug( "mde_screen::load_form: non drop dependency");
                        String l_dep_key1_tbl_col = m_presentation.m_wds_query.col( i, mde_fields.m_scr_dep_key1_tbl_col).getString().toUpperCase();
                        String l_form_element_name = l_dep_key1_tbl_col.toUpperCase();
                        m_log.debug( "mde_screen::load_form: non drop dependency 200a: " + l_dep_key1_tbl_col);
                        m_log.debug( "mde_screen::load_form: non drop dependency 200b: " + l_form_element_name);
                        if( a_prefix.length() > 0)
                            l_dep_key1_tbl_col = a_prefix + "_" + l_dep_key1_tbl_col;
                        l_dep_key1_tbl_col = l_dep_key1_tbl_col.toUpperCase();

                        m_log.debug( "mde_screen::load_form: non drop dependency 200c: " + l_dep_key1_tbl_col);
                        wds_element l_dep_val = a_form.get_element( l_dep_key1_tbl_col);
                        if( l_dep_val == null)
                            throw new wds_form_exception( "Could not find non drop dek_key1_tbl_col: " + l_dep_key1_tbl_col);
                        
                        if( l_dep_val.getMoreAttrib().equals(""))
                        {
                            m_log.debug( "mde_screen::load_form (200d): " + validation_procedure());
                            String l_on_change = " { l_b" + l_name + "Changed = true; } ";
                            String l_on_blur   = " if( l_b" + l_name + "Changed) { "
                                               + " l_b" + l_name + "Changed = false; "
                                               ;
                            if( properties().dependency_change_message())
                            l_on_blur  += " alert( 'Refreshing Page'); "
                                                  ;
                            l_on_blur  += " document.pst" + a_form.form_name() + ".action = '"
                                        + ( validation_procedure().length() > 0
                                          ? "action_input_proc_validate.jsp' + '"
                                          : "")
                                        + "?self=Y'; "
                                        //========================================
                                        + " process" + a_form.form_name() + "( this.form, true); "
                                        + "}";
                            
                            l_dep_val.setMoreAttrib( " onChange=\"" + l_on_change + "\" "
                                                   + " onBlur=\""   + l_on_blur   + "\" "
                                                   );
                                        
                            a_form.out().println( "<script language=\"JavaScript\">");
                            a_form.out().println( "<!--");
                            a_form.out().println( "var l_b" + l_name + "Changed = false;");
                            a_form.out().println( "-->");
                            a_form.out().println( "</script>");
                            
                            
                        }
                    }
                
                    //debug( "mde_screen::load_form: scr_help_text.isNotNull(): " + m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).isNotNull());
                    if (m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).isNotNull())
                    {
                        String l_help_text = m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).getString();
                        m_log.debug( "mde_screen::load_form: scr_help_text: " + l_help_text);
                        l_elem.setHelpText (l_help_text);
                    }
                    //debug( "mde_screen::load_form: wgt_virt_instruction_text.isNotNull(): " + m_presentation.m_wds_query.col( i,  mde_fields.m_wgt_virt_instruction_text).isNotNull());
                    if (m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_instruction_text).isNotNull())
                    {
                       m_log.debug( "mde_screen::load_form: widget_text A: " + l_elem.getWidgetText());
                       String  l_instruction_text    = m_presentation.m_wds_query.col( i, mde_fields.m_wgt_virt_instruction_text).getString();  // fcs
                       m_log.debug("mde_screen::load_form: instruction_text: " + l_instruction_text);
                       l_elem.setWidgetText (l_instruction_text);
                       m_log.debug( "mde_screen::load_form: widget_text B: " + l_elem.getWidgetText());
                    }
                    if (m_presentation.m_wds_query.col( i,  mde_fields.m_scr_append_flag).getString().equals( "Y"))
                        l_elem.setAppend();
                }

                //if(    (l_elem != null)
                //    && (m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).isNotNull()))
                //    l_elem.m_helpText = m_presentation.m_wds_query.col( i,  mde_fields.m_scr_help_text).getString();

                String l_loaded_val = load_value_from( a_prefix, a_request, a_vals, a_row, a_filter
                                                     //, a_fks
                                                     , l_name
                                                     , m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString()
                                                     , l_elem, i);
                
                if( l_wb_widget_type_class.equals( "SRCH_TEXT_DISP"))
                {
                    m_log.debug( "mde_screen::load_form loading wds_srch_text_disp initial value parms: " 
                                                       + l_name 
                                                       + " l_loaded_val: " 
                                                       + l_loaded_val
                                                       + " static_field_data: "
                                                       + m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString());
                    String l_init_display = "";
                    if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).isNotNull())
                        && (l_loaded_val.length() > 0))
                    {
                        String l_static_field_data = m_presentation.m_wds_query.col( i, mde_fields.m_scr_static_field_data).getString();
                        l_static_field_data = wds_utils.regex_replace( l_static_field_data, "#THIS#", wds_utils.esq( l_loaded_val));
                        m_log.debug( "mde_screen::load_form loading wds_srch_text_disp initial value sql: " + l_static_field_data);
                        l_init_display  = m_presentation.db().selectValueString( l_static_field_data);
                        m_log.debug( "mde_screen::load_form loading wds_srch_text_disp initial value display: " + l_init_display);
                        //=====================================================
                        // This upcast will not fail, becuase that is what gets
                        // instantiated for an ARCH_TEXT_DISP type.
                        //=====================================================
                        wds_srch_text_disp l_wds_srch_text_disp = (wds_srch_text_disp)l_elem;
                        l_wds_srch_text_disp.setInitialDisplay( l_init_display);
                    }
                }
            }
        } // end of field loop
        m_log.debug( "mde_screen::load_form: end of field loop");
    }

    public CDepVals setupControlDependency( wds_form    a_form
                                          , wds_hash    a_request
                                          , Vector      l_params
                                          , String      a_prefix
                                          , String      l_name
                                          , boolean     l_bKillSQLSelect
                                          , int         i
                                          )
    throws wds_form_exception
    , wds_properties_exception
    , wds_stream_exception
    {
        String l_dep_key1_tbl_col = m_presentation.m_wds_query.col( i, mde_fields.m_scr_dep_key1_tbl_col).getString().toUpperCase();
        if( l_dep_key1_tbl_col != "")
        {
            String l_form_element_name = l_dep_key1_tbl_col.toUpperCase();
            if( a_prefix.length() > 0)
                l_dep_key1_tbl_col = a_prefix + "_" + l_dep_key1_tbl_col;
            l_dep_key1_tbl_col = l_dep_key1_tbl_col.toUpperCase();

            m_log.debug( "mde_screen::setupControlDependency (130-1-b): " + l_dep_key1_tbl_col);
            wds_element l_dep_val = a_form.get_element( l_dep_key1_tbl_col);
            if( l_dep_val == null)
                throw new wds_form_exception( "Could not find drop down dek_key1_tbl_col: " + l_dep_key1_tbl_col);
            m_log.debug( "mde_screen::setupControlDependency (130-1-c): " + l_dep_val.getMoreAttrib());
            // If we didn't throw, then we got the form value...

            if( l_dep_val.getMoreAttrib().equals( ""))
            {
                m_log.debug( "mde_screen::setupControlDependency (130-1-ca): " + validation_procedure());

                String l_on_change = " { "
                            + " document.body.style.cursor = 'wait'; "
                            + " l_b" + l_name + "Changed = false; "
                            ;
                if( properties().dependency_change_message())
                l_on_change+= " alert( 'Refreshing Page'); "
                                      ;
                l_on_change+= " document.pst" + a_form.form_name() + ".action = '"
                            + ( validation_procedure().length() > 0
                              ? "action_input_proc_validate.jsp' + '"
                              : "")
                            + "?self=Y'; "
                            //========================================
                            + " process" + a_form.form_name() + "( this.form, true); "
                            + "}";

                String l_eventName = "onChange";
                if(    (l_dep_val.type() == wds_element.SRCH_TEXT_DISP_TYPE)
                    || (l_dep_val.type() == wds_element.SRCH_TEXT_TYPE))
                    l_eventName = "onBlur";
                l_dep_val.setMoreAttrib( " " + l_eventName + "=\"" + l_on_change + "\" ");
                //=============================================
                // This was the old way we handled the dependency
                // change.  It used onBlur rather then onChange.
                // Once we figured out how to get the cursor to
                // change then the onChange made more sense.
                //=============================================
                //String l_on_change = " { l_b" + l_name + "Changed = true; } ";
                //String l_on_blur   = " if( l_b" + l_name + "Changed) { "
                //                      + " l_b" + l_name + "Changed = false; "
                //                      ;
                //if( properties().dependency_change_message())
                //l_on_blur  += " alert( 'Refreshing Page'); "
                //                      ;
                //l_on_blur  += " document.pst" + a_form.form_name() + ".action = '"
                //                      + ( validation_procedure().length() > 0
                //                        ? "action_input_proc_validate.jsp' + '"
                //                        : "")
                //                      + "?self=Y'; "
                //                      //========================================
                //                      + " process" + a_form.form_name() + "( this.form, true); "
                //                      + "}";
                
                
                a_form.out().println( "<script language=\"JavaScript\">");
                a_form.out().println( "<!--");
                a_form.out().println( "var l_b" + l_name + "Changed = false;");
                a_form.out().println( "-->");
                a_form.out().println( "</script>");
            }

            // Now lets get the form element in this screen that we are dependent on...
            int l_iDepFormIndex = get_element_index( l_form_element_name);
            m_log.debug( "mde_screen::setupControlDependency (130-1-d): " + l_iDepFormIndex);

            // At this point, we have the form element, and the index of the dependent column in this array
            //String l_delim_iu_left  = m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_wgt_ui_field_delim_left).getString();
            //String l_delim_iu_right = m_presentation.m_wds_query.col( l_iDepFormIndex, mde_fields.m_wgt_ui_field_delim_right).getString();

            if( a_request != null)
            {
                m_log.debug( "mde_screen::setupControlDependency (130-1-e0)");
                //if( a_request.getParameter( l_dep_key1_tbl_col.toUpperCase()) == null)
                //    //throw new wds_form_exception( "Dependent Key " + l_dep_key1_tbl_col + " self value is not in input form");
                //    l_bKillSQLSelect = true;
                if(    (a_request.getParameter( l_dep_key1_tbl_col.toUpperCase()) == null)
                    || (a_request.getParameter( l_dep_key1_tbl_col.toUpperCase()).length() == 0))
                {
                    if( !l_dep_val.val().equals( ""))
                    {
                        m_log.debug( "mde_screen::setupControlDependency (130-1-e0b): " + l_dep_val.val());
                        l_params.add( new wds_ro_pair( "" + l_iDepFormIndex, l_dep_val.val()));
                    }
                    else
                        l_bKillSQLSelect = true;
                }
                else
                {
                    l_params.add( new wds_ro_pair( "" + l_iDepFormIndex, a_request.getParameter( l_dep_key1_tbl_col.toUpperCase())));
                    m_log.debug( "mde_screen::setupControlDependency (130-1-e01: " + a_request.getParameter( l_dep_key1_tbl_col.toUpperCase()));
                }
            }
            else if( !l_dep_val.val().equals( ""))
            {
                m_log.debug( "mde_screen::setupControlDependency (130-1-e00): " + l_dep_val.val());
                l_params.add( new wds_ro_pair( "" + l_iDepFormIndex, l_dep_val.val()));
            }
            else
                l_bKillSQLSelect = true;
        } // end of l_dep_key1_tbl_col is not null
        m_log.debug( "mde_screen::setupControlDependency (130a): " + l_params.size());
        
        return new CDepVals( a_prefix, l_name, i, l_bKillSQLSelect);
    }
    
    public int begin_idx()
    { return m_begin_idx; }

    public int end_idx()
    { return m_end_idx; }

    public mde_actions get_row_actions()
    { return m_row_actions; }

    public mde_actions get_page_actions()
    { return m_page_actions; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    private String load_value_from( String                                a_prefix
                                  , wds_hash                              a_request
                                  , wds_query                             a_vals
                                  , int                                   a_row
                                  , wds_hash                              a_filter
                                  //, wds_hash                              a_fks
                                  , String                                l_name
                                  , String                                l_fk_name
                                  , wds_element                           l_elem
                                  , int                                   i
                                  )
    throws wds_form_exception
    {
        String l_return_val = "";
        
        // The request object will take precidence over the query values.
        if( l_elem.type() != wds_element.TRANSPARENT_TYPE)
        //if(    (l_elem.type() != wds_element.HIDDEN_TYPE)
        //    && (l_elem.type() != wds_element.TRANSPARENT_TYPE))
        {
            if( a_filter != null)
            {
                m_log.debug( "mde_screen::load_value_from (19): " + l_name);
                String l_value = a_filter.get( l_name);
                if( l_value != null)
                {
                    m_log.debug( "mde_screen::load_value_from (19b): " + l_value);
                    l_return_val = l_elem.setVal( l_value);
                }
                else
                {
                    m_log.debug( "mde_screen::load_value_from (19c)");
                    l_value = a_filter.get( l_fk_name);
                    if( l_value != null)
                    {
                        m_log.debug( "mde_screen::load_value_from (19d): " + l_value);
                        l_return_val = l_elem.setVal( l_value);
                    }
                }
                //else
                //    throw new wds_form_exception( "Self loaded value " + l_name + " is not in request object");
            }
            else if(    (a_request != null)
                     && (a_prefix.length() > 0)) // I am going to ignore the request object if this is of zero length.  This would signify a search screen.
            {
                m_log.debug( "mde_screen::load_value_from (20): " + l_name);
                String l_value = a_request.getParameter( l_name);
                if( l_value == null)
                    throw new wds_form_exception( "Self loaded value " + l_name + " is not in request object");
                m_log.debug( "mde_screen::load_value_from (20c): " + l_value);
                l_return_val = l_elem.setVal( l_value);
            }
            else if( a_vals != null)
            {
                m_log.debug( "mde_screen::load_value_from (21): " + l_name);
                String l_nm = m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString();
                m_log.debug( "mde_screen::load_value_from (21a): " + l_nm);
                wds_col l_col = a_vals.col( a_row, l_nm);
                m_log.debug( "mde_screen::load_value_from (21b): " + (l_col.isNull() ? "true" : "false"));
                l_return_val = l_elem.setVal( l_col.getString());
                l_elem.setLoadedValue( l_col.getString());
                m_log.debug( "mde_screen::load_value_from (21c): " + l_col.getString());
            }
            //else if( a_fks != null)
            //{
            //    m_log.debug( "mde_screen::load_value_from (22a): " + l_name);
            //    if( a_fks.exists( m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString()))
            //    {
            //        m_log.debug( "mde_screen::load_value_from (22b): " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString());
            //        // We found the FK in the hash table.
            //        l_return_val = l_elem.setVal( a_fks.get( m_presentation.m_wds_query.col( i, mde_fields.m_scr_element_name).getString()));
            //    }
            //    else if(    (m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).isNotNull())
            //             && (a_fks.exists( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString())))
            //    {
            //        m_log.debug( "mde_screen::load_value_from (22c): " + m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString());
            //        l_return_val = l_elem.setVal( a_fks.get( m_presentation.m_wds_query.col( i, mde_fields.m_scr_foreign_key_name).getString()));
            //    }
            //}
        }

        return l_return_val;
    }

    public wds_query get_wds_group_query()
    throws java.sql.SQLException
    , wds_stream_exception
    {
        m_log.debug( "mde_screen::get_wds_group_query:enter");
        if( m_wds_group_query == null)
            m_log.debug( "mde_screen::get_wds_group_query:a");
        m_wds_group_query = m_group.getQuery( m_presentation.db());
        
        return m_wds_group_query;
    }

    //==========================================================================
    // member data
    //==========================================================================
    private static String m_obj_sql = "select a.wg_screen_id as a_wg_screen_id"
                                    + ", a.client as a_client"
                                    + ", a.generic_screen_id as a_generic_screen_id"
                                    + ", a.description as a_description"
                                    + ", a.cmnt_text as a_cmnt_text"
                                    + ", a.instr_text as a_instr_text"
                                    + ", a.alternate_file as a_alternate_file"
                                    + ", a.alternate_p_file as a_alternate_p_file"
                                    + ", a.update_only_flag as a_update_only_flag"
                                    + ", a.multi_row_block_flag as a_multi_row_block_flag"
                                    + ", a.action_procedure as a_action_procedure"
                                    + ", a.action_num_parms as a_action_num_parms"
                                    + ", a.active_flag as a_active_flag"
                                    + ", a.created_by as a_created_by"
                                    + ", a.creation_date as a_creation_date"
                                    + ", a.last_updated_by as a_last_updated_by"
                                    + ", a.validation_procedure as a_validation_procedure"
                                    + ", a.maintenance_procedure as a_maintenance_procedure"
                                    + ", a.last_updated_date as a_last_updated_date"
                                    + ", a.multi_row_num_rows as a_multi_row_num_rows "
                                    + ", a.multi_row_order_by as a_multi_row_order_by "
                                    + ", a.set_session_vars as a_set_session_vars "
                                    + ", a.alternate_grid_proc as a_alternate_grid_proc "
                                    + ", a.alternate_grid_xlt as a_alternate_grid_xlt "
                                    + ", a.grid_filter as a_grid_filter "
                                    + ", a.alternate_grid_num_parms as a_alternate_grid_num_parms "
                                    + "from wg_screens a "
                                    + "where a.wg_screen_id="
                                    ;

    private mde_presentation m_presentation;
    private int              m_begin_idx;
    private int              m_end_idx;
    private wds_query        m_data;
    private int              m_wg_screen_id;
    private String           m_selected_sql;
    private mde_actions      m_row_actions        = null;
    private mde_actions      m_page_actions       = null;
    private boolean          m_bPrimarySeqDefined = false;
    private boolean          m_bRowColDefined     = false;
    private final String     m_aliases            = "bcdefghijklmnopqrstuvwxyz";

    //private final int        m_textarea_rows      = 5;
    //private final int        m_textarea_cols      = 50;

    private mde_validation_group  m_group           = null;
    private wds_query             m_wds_group_query = null;
}
