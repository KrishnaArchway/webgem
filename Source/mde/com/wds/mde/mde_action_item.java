package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;

/**
 * This class acts as a screen action item.  If it is active, it will
 * map into an HTML link (anchor tak) around the link_text that will
 * be either on the page, or tied to a specific record in a grid of
 * tables.
 */
public class mde_action_item
{
    public mde_action_item( String a_wg_screen_action_id
                          , String a_wg_screen_id
                          , String a_wg_presentation_id
                          , String a_appear_on_form_seq
                          , String a_appear_on_grid_seq
                          , String a_action_method
                          , String a_link_text
                          , String a_action_button_text
                          , String a_action_success_text
                          , String a_row_level_action_flag
                          , String a_url)
    {
        m_wg_screen_action_id   = a_wg_screen_action_id;
        m_wg_screen_id          = a_wg_screen_id;
        m_wg_presentation_id    = a_wg_presentation_id;
        m_appear_on_form_seq    = a_appear_on_form_seq;
        m_appear_on_grid_seq    = a_appear_on_grid_seq;
        m_action_method         = a_action_method;
        m_link_text             = a_link_text;
        m_action_button_text    = a_action_button_text;
        m_action_success_text   = a_action_success_text;
        m_row_level_action_flag = a_row_level_action_flag;
        m_url                   = a_url;
    }

    public String wg_screen_action_id()
    { return m_wg_screen_action_id; }

    public String wg_screen_id()
    { return m_wg_screen_id; }

    public String wg_presentation_id()
    { return m_wg_presentation_id; }

    public String appear_on_form_seq()
    { return m_appear_on_form_seq; }

    public String appear_on_grid_seq()
    { return m_appear_on_grid_seq; }

    public String action_method()
    { return m_action_method; }

    public String link_text()
    { return m_link_text; }

    public String action_button_text()
    { return m_action_button_text; }

    public String action_success_text()
    { return m_action_success_text; }

    public String row_level_action_flag()
    { return m_row_level_action_flag; }

    public String URL()
    { return m_url; }

    private String m_wg_screen_action_id;
    private String m_wg_screen_id;
    private String m_wg_presentation_id;
    private String m_appear_on_form_seq;
    private String m_appear_on_grid_seq;
    private String m_action_method;
    private String m_link_text;
    private String m_action_button_text;
    private String m_action_success_text;
    private String m_row_level_action_flag;
    private String m_url;
}
