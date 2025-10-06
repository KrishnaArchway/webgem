package com.wds.mde_aol;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import com.wds.html.*;
import com.wds.xml.*;
import com.wds.mde.*;
import java.util.*;

// Servlet Stuff
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.jsp.JspWriter;

// Exceptions
import java.sql.SQLException;
import java.io.IOException;
import java.lang.ClassNotFoundException;
import org.xml.sax.SAXException;
import javax.xml.parsers.ParserConfigurationException;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;
import org.apache.log4j.Logger;
import org.w3c.dom.*;

/**
 * This action is used to add a record to the database for the table
 * that the screen is maintaining.  The request will generate an HTML
 * form that will collect the data for the insert and call a reponse
 * page to do the actual insert.
 *
 * @see com.wds.mde.mde_presentation
 * @see com.wds.mde.mde_screen
 */
public class mde_action_aol_store_attributes_save
extends mde_action_aol_store_attributes_data
// implements mde_action_interface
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
     */
    public mde_action_aol_store_attributes_save( HttpSession          a_session
                                             , HttpServletRequest   a_request
                                             , HttpServletResponse  a_response
                                             , JspWriter            a_out)
    throws wds_properties_exception
    {
        super( a_session
             , a_request
             , a_response
             , a_out);
    }

    public void execute_action()
    throws SQLException
    , wds_oracle_exception
    , ParserConfigurationException
    , wds_stream_exception
    , wds_properties_exception
    , IOException
    , wds_xml_session_exception
    , wds_xml_session_parm_exception
    , wds_xml_exception
    , wds_pairs_exception
    , wds_formating_exception
    , wds_form_exception
    , mde_select_exception
    , SAXException
    , TransformerConfigurationException
    , mde_grid_exception
    , TransformerException
    {
        Exception l_main_exception = null;
        try
        {
            get_attribute_info();

            //=============================================================================
            // Screen Title
            //=============================================================================
            m_out.println( "<div class=\"screen-description\">AOL Store Attributes Updates - Save</div>");

            m_log.debug( "mde_action_aol_store_attributes_save::execute_page (begin).");
            m_ATTRIBUTE_ID = m_page.getParameterString( "ATTRIBUTE_ID");
            if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0: " + m_now.elapsed() + "</h4>");

            if( m_page.parameterExists( "apply_all"))
            {
                apply_all();
                results_displayed();
            }
            else
            {
                if( m_page.parameterExists( "START_ROW"))
                    l_iStartRow = m_page.getParameterInt( "START_ROW");
                if( m_page.parameterExists( "END_BEFORE"))
                    l_iEndBefore = m_page.getParameterInt( "END_BEFORE");

                //=============================================================================
                // Get the changes updated.
                //=============================================================================
                if( m_page.isDebug()) m_out.println( "<h2>Caling get_matrix_data</h2>");
                get_matrix_data();
                if( m_bps.num_rows() > 0)
                {
                    if( m_page.isDebug()) m_out.println( "<h2>Caling get_matrix_changes</h2>");
                    get_matrix_changes();

                    //throw new wds_form_exception ("NEED TO WRITE SAVE ROUTING FOR ATTRIBUTES");
                    
                    //=============================================================================
                    // Do the save routine here.
                    //=============================================================================
                    if( m_page.isDebug()) m_out.println( "<h2>Applying Changes</h2>");
                    
                    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0: " + m_now.elapsed() + "</h4>");
                    m_sp6 = new wds_oracle_sp ( m_db.get_base_connection()
                                              , "frmAOLUpdateStoreAttributes.save_changes"
                                              ,   1
                                                + l_chg_value_cols.size()
                                                + l_chg_value_cols.size()
                                                + l_chg_value_cols.size()
                                                + 2
                                              );
                    
                    if( m_page.isDebug())
                    {
                        m_out.println( "<h2>l_chg_value arg</h2>");
                        l_chg_value.dump( m_out);
                        m_out.println( "<h2>l_sch_chg_value arg</h2>");
                        l_sch_chg_value.dump( m_out);
                        m_out.println( "<h2>l_chg_effd arg</h2>");
                        l_chg_effd.dump( m_out);
                    }
                                      m_sp6.setString( m_page.getParameterString( "ATTRIBUTE_ID"));            
                                      m_sp6.setMatrix( l_chg_value);
                                      m_sp6.setMatrix( l_sch_chg_value);
                                      m_sp6.setMatrix( l_chg_effd);
                    int l_iIdxCode6 = m_sp6.setOutInt();
                    int l_iIdxMsg6  = m_sp6.setOutString();
                    
                    
                    if( m_page.isDebug()) m_out.println( "<pre>" + m_sp6.exec_str() + "</pre>");
                    m_sp6.execute();
                    if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 1: " + m_now.elapsed() + "</h4>");
                    
                    int    l_iSQLCode6 = m_sp6.getOutInt(    l_iIdxCode6);
                    String l_SQLMsg6   = m_sp6.getOutString( l_iIdxMsg6);
                    
                    if( m_page.isDebug()) m_out.println( "<h2>SQL Returns: (" + l_iSQLCode6 + ":" + l_SQLMsg6 + ")</h2>");
                    
                    if( l_iSQLCode6 == -20000)
                        m_out.println( "<div class=\"changes-applied-text\">" + l_SQLMsg6 + "</div>");
                    else if( l_iSQLCode6 != 0)
                        throw new wds_matrix_exception ( "** Unexpected Error: " + l_iSQLCode6 + ") " + l_SQLMsg6);
                    else
                    {
                        results_displayed();
                    
                        //=========================================================================
                        // Get Rid of all of the persistent change data.
                        //=========================================================================
                        if( m_page.isDebug()) m_out.println( "<h3>removedCachedQueries( false)</h3>");
                        removedCachedQueries( false);
                        if( m_page.isDebug()) m_out.println( "<p>End</p>");
                    }
                }
                else
                    m_out.println( "<h2>No Data Found</h2>");
            }
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
            if( m_sp6 != null)
                m_sp6.closeStmt();
        }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }
    
    //=========================================================================
    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  
    //=========================================================================
    //=========================================================================
    private void results_displayed()
    throws wds_stream_exception
    , wds_xml_session_parm_exception
    {
        m_out.println( "<h4>Changes Written</h4>");
        if( m_skip_results)
        {
            m_out.println( "<script language=\"JavaScript\">");
            m_out.println( "function onPageLoad()");
            m_out.println( "{");
            m_out.println( "    main_form.submit();");
            m_out.println( "}");
            m_out.println( "</script>");
        }
        m_out.println( "<form name=\"main_form\" action=\"action_custom_store_attributes_p.jsp\" method=\"POST\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"PARTNER_ID\"   value=\"" + m_page.getParameterString( "PARTNER_ID") + "\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"STATE_ID\"     value=\"" + m_page.getParameterString( "STATE_ID")   + "\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"SORT_BY\"      value=\"" + m_page.getParameterString( "SORT_BY")    + "\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"STATUS\"       value=\"" + m_page.getParameterString( "STATUS")     + "\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"ATTRIBUTE_ID\" value=\"" + m_page.getParameterString( "ATTRIBUTE_ID") + "\">");
        m_out.println( "<input type=\"HIDDEN\" name=\"changes_applied\" value=\"Y\">");
        if( m_skip_results)
            m_out.println( "<p>Please wait a moment while forwarding to the search results page....</p>");
        else
            m_out.println( "<input class=\"form-button\" type=\"submit\" name=\"second_page\" value=\"Search Page\">");
        m_out.println( "</form>");
    }
    
    private wds_oracle_sp   m_sp6                         = null;
    private boolean         m_skip_results                = true;
}
