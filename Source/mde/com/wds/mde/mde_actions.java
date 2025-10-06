package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;
import com.wds.xml.*;

import java.sql.SQLException;


/**
 * This is a list of actions for a page.
 *
 * @see mde_action
 */
public class mde_actions extends wds_logging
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
     * Create a new presentation given a presentation id.  If this presentation has
     * multiple screens associated with it, then will all be returned.
     */
    public mde_actions( mde_presentation a_pres
                      , int              a_wg_screen_id
                      , boolean          a_bRowLevel)
    throws wds_stream_exception
    , SQLException
    {
        super( "com.wds.mde.mde_actions (2)");
        m_wg_screen_id        = a_wg_screen_id;
        m_pres                = a_pres;
        m_wg_screen_action_id = 0;
        m_bRowLevel           = a_bRowLevel;
        m_wds_query           = m_pres.db().select( get_query_all());
    }

    /**
     * Create a new presentation given a presentation id.  If this presentation has
     * multiple screens associated with it, then will all be returned.
     */
    public mde_actions( mde_presentation a_pres
                      , int              a_wg_screen_action_id)
    throws wds_stream_exception
    , SQLException
    {
        super( "com.wds.mde.mde_actions (2)");
        m_wg_screen_id        = 0;
        m_pres                = a_pres;
        m_wg_screen_action_id = a_wg_screen_action_id;
        m_bRowLevel           = true; // not used in query
        m_wds_query           = m_pres.db().select( get_query_all());
    }

    public mde_action_item get_action_item( int a_row)
    throws wds_pairs_exception
    {
        m_log.debug( "mde_action_item:mde_action_item: " + a_row + " num_rows: " + m_wds_query.num_rows());
        //m_log.debug( "WG_SCREEN_ACTION_ID: "   + m_wds_query.col( a_row, "WG_SCREEN_ACTION_ID"   ).getNullableString());
        //m_log.debug( "WG_SCREEN_ID: "          + m_wds_query.col( a_row, "WG_SCREEN_ID"          ).getNullableString());
        //m_log.debug( "WG_PRESENTATION_ID: "    + m_wds_query.col( a_row, "WG_PRESENTATION_ID"    ).getNullableString());
        //m_log.debug( "APPEAR_ON_FORM_SEQ: "    + m_wds_query.col( a_row, "APPEAR_ON_FORM_SEQ"    ).getNullableString());
        //m_log.debug( "APPEAR_ON_GRID_SEQ: "    + m_wds_query.col( a_row, "APPEAR_ON_GRID_SEQ"    ).getNullableString());
        //m_log.debug( "ACTION_METHOD: "         + m_wds_query.col( a_row, "ACTION_METHOD"         ).getNullableString());
        //m_log.debug( "LINK_TEXT: "             + m_wds_query.col( a_row, "LINK_TEXT"             ).getNullableString());
        //m_log.debug( "ACTION_BUTTON_TEXT: "    + m_wds_query.col( a_row, "ACTION_BUTTON_TEXT"    ).getNullableString());
        //m_log.debug( "ACTION_SUCCESS_TEXT: "   + m_wds_query.col( a_row, "ACTION_SUCCESS_TEXT"   ).getNullableString());
        //m_log.debug( "ROW_LEVEL_ACTION_FLAG: " + m_wds_query.col( a_row, "ROW_LEVEL_ACTION_FLAG" ).getNullableString());
        //m_log.debug( "URL: "                   + m_wds_query.col( a_row, "URL"                   ).getNullableString());
        return new mde_action_item
        ( m_wds_query.col( a_row, "WG_SCREEN_ACTION_ID").getNullableString()
        , m_wds_query.col( a_row, "WG_SCREEN_ID").getNullableString()
        , m_wds_query.col( a_row, "WG_PRESENTATION_ID").getNullableString()
        , m_wds_query.col( a_row, "APPEAR_ON_FORM_SEQ").getNullableString()
        , m_wds_query.col( a_row, "APPEAR_ON_GRID_SEQ").getNullableString()
        , m_wds_query.col( a_row, "ACTION_METHOD").getNullableString()
        , m_wds_query.col( a_row, "LINK_TEXT").getNullableString()
        , m_wds_query.col( a_row, "ACTION_BUTTON_TEXT").getNullableString()
        , m_wds_query.col( a_row, "ACTION_SUCCESS_TEXT").getNullableString()
        , m_wds_query.col( a_row, "ROW_LEVEL_ACTION_FLAG").getNullableString()
        , m_wds_query.col( a_row, "URL").getNullableString()
        );
    }

    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        m_wds_query.dump( a_out);
    }

    public int num_rows()
    { return m_wds_query.num_rows(); }

    public void generate_html( wds_stream l_wos, wds_xml_page l_page, int l_PRES_ID, String l_filter)
    throws wds_stream_exception
    , wds_pairs_exception
    , wds_xml_session_parm_exception
    {
        if( num_rows() > 0)
        {
            l_wos.println( "<div class=\"breadcrumb-links\">");
            for( int i = 0; i < num_rows(); ++i)
            {
                mde_action_item l_act = get_action_item( i);
                if( l_act.URL().length() != 0)
                {
                    m_log.debug("mde_action_item::URL length > 0");
                    m_log.debug("mde_action_item::anchor as printed: '<a href=\"HTTP://" + l_act.URL() + "\">'");
                    l_wos.print( "<a href=\"" + l_act.URL() + "\">");
                }
                else
                {
                    l_wos.print( "<a href=\"" + l_act.action_method() + ".jsp"
                                            //+ "?PRES_ID=" + l_PRES_ID
                                              + "?PRES_ID=" + l_act.wg_presentation_id()
                                              //+ "&R=" + l_page.get_return_page( "")
                                              );
                    if( l_page.getParameter( "AID").length() > 0)
                        l_wos.print( "&AID=" + l_page.getParameter( "AID"));
                    if( l_filter.length() > 0)
                        l_wos.print( "&FK=" + l_filter);
                    l_wos.print( "&CAID=" + l_act.wg_screen_action_id());
                    l_wos.print( "\">");
                }
                l_wos.print( l_act.link_text()
                           + "</a>"
                           + "&nbsp;&nbsp;"
                           );
            }
            l_wos.println( "</div>");
        }
    }

    //==========================================================================
    // methods
    //==========================================================================
    /*
     * This is the main query for getting the presentation data.  This will return
     * everything.  It is used for testing.
     */
    private int               m_wg_screen_id;
    private int               m_wg_screen_action_id;
    private mde_presentation  m_pres;
    private wds_query         m_wds_query;
    private boolean           m_bRowLevel;

    private String get_query_all()
    {
        String l_sql = "select a.wg_screen_action_id"
                     + ", a.wg_screen_id"
                     + ", a.wg_presentation_id"
                     + ", b.action_method"
                     + ", a.link_text"
                     + ", a.appear_on_form_seq"
                     + ", a.appear_on_grid_seq"
                     + ", a.action_button_text"
                     + ", a.action_success_text "
                     + ", a.row_level_action_flag "
                     + ", a.url "
                     + "from wg_screen_actions a "
                     + "    ,wg_actions b "
                     + "where a.active_flag='Y' "
                     + "  and a.wg_action_id = b.wg_action_id "
                     ;

        if( m_wg_screen_action_id != 0)
            l_sql += "and a.wg_screen_action_id = " + m_wg_screen_action_id + " ";
        else if( m_wg_screen_id != 0)
            l_sql += "and wg_screen_id = " + m_wg_screen_id + " "
                   + "and row_level_action_flag='"
                   + ( m_bRowLevel == true
                     ? "Y"
                     : "N")
                   + "' "
                   + "order by appear_on_grid_seq ";

        return l_sql;
    }
}
