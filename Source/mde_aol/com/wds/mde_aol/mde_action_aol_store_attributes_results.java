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
public class mde_action_aol_store_attributes_results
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
    public mde_action_aol_store_attributes_results( HttpSession          a_session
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

    private void create_composite_doc()
    throws wds_stream_exception
    , ParserConfigurationException
    , wds_xml_exception
    , wds_xml_session_parm_exception
    , SAXException
    , SQLException
    , IOException
    {
        //=====================================================================
        // New Root for document
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 101: " + m_now.elapsed() + "</h4>");
        wds_stream l_doc_str    = new wds_sstream ();
        l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><bp_page_data/>");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 102: " + m_now.elapsed() + "</h4>");
        l_composite = new wds_xml_doc( l_doc_str);
        Element l_new_root      = l_composite.getDocumentElement();
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 103: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "debug",      (m_page.isDebug() ? "1" : "0"));
        l_new_root.setAttribute( "page_size",  "" + l_iPageSize);
        l_new_root.setAttribute( "num_rows",   "" + l_iNumRows);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 104: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "bps_shown",  "" + m_bps.num_rows());
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 105: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "category_datatype", ( m_cat_values.col( 0, 1).getString().equals( "Y")
                                                      ? "LIST"
                                                      : m_cat_values.col( 0, 2).getString()));
        
        //=====================================================================
        // Create a copy of the child attributes for input
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 106: " + m_now.elapsed() + "</h4>");
        Element l_query_node    = l_composite.createElement( "bps");
        wds_xml_query l_bps_matrix_qry = new wds_xml_query (m_bps);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 107: " + m_now.elapsed() + "</h4>");
        Element l_query1 = (Element)l_composite.importNode( (Node)l_bps_matrix_qry.get_wds_xml_doc().getDocumentElement(), true);
        makeColsAttributes( l_query1, 0, 7); // This is a way to "index" in makeColsAttributes
        l_query_node.appendChild( l_query1);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 108: " + m_now.elapsed() + "</h4>");
        l_new_root.appendChild( l_query_node);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the child attributes for input
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9a: " + m_now.elapsed() + "</h4>");
        wds_xml_query l_scheduled_values_xml_qry = new wds_xml_query (m_scheduled_values_qry);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9b: " + m_now.elapsed() + "</h4>");
        add_xml_query( l_new_root, "scheduled_values", l_scheduled_values_xml_qry, l_composite, 0, 3);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9c: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the child attributes for input
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9d: " + m_now.elapsed() + "</h4>");
        wds_xml_query l_bpart_attributes_xml_qry = new wds_xml_query (m_bpart_attributes_qry);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9e: " + m_now.elapsed() + "</h4>");
        add_xml_query( l_new_root, "bpart_attributes", l_bpart_attributes_xml_qry, l_composite, 5, 1);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9f: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the valid_values for input
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9g: " + m_now.elapsed() + "</h4>");
        wds_xml_query l_valid_values_xml_qry = new wds_xml_query (m_valid_values_qry);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9h: " + m_now.elapsed() + "</h4>");
        add_xml_query( l_new_root, "valid_values", l_valid_values_xml_qry, l_composite, 0);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9i: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Create a copy of the changed values
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9j: " + m_now.elapsed() + "</h4>");
        if( l_chg_value.num_rows() > 0)
            add_xml_query( l_new_root, g_chg_value_name, l_chg_value_xml, l_composite, 0, 1, 3);
        else
            l_new_root.setAttribute( "no_value_chages", "Y");
            
        //=====================================================================
        // Create a copy of the scheduled changed values
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9k: " + m_now.elapsed() + "</h4>");
        if( l_sch_chg_value.num_rows() > 0)
            add_xml_query( l_new_root, g_sch_chg_value_name, l_sch_chg_value_xml, l_composite, 0, 1, 3);
        else
            l_new_root.setAttribute( "no_sch_value_chages", "Y");

        //=====================================================================
        // Create a copy of the effective date changed values
        //=====================================================================
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9l: " + m_now.elapsed() + "</h4>");
        if( l_chg_effd.num_rows() > 0)
            add_xml_query( l_new_root, g_chg_effd_name, l_chg_effd_xml, l_composite, 1, 3);
        else
            l_new_root.setAttribute( "no_effd_chages", "Y");

        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 9m: " + m_now.elapsed() + "</h4>");
        
        //=====================================================================
        // Add the data node on the bottom
        //=====================================================================
        Element       l_data       = l_composite.createElement( "data");
        Element       l_prof_name  = l_composite.createElement( "category_name");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 120: " + m_now.elapsed() + "</h4>");
        CDATASection  l_cdat      = l_composite.createCDATASection( m_cat_values.col( 0, 0).getString());
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 121: " + m_now.elapsed() + "</h4>");
        l_prof_name.appendChild( l_cdat);
        l_data.appendChild( l_prof_name);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 122: " + m_now.elapsed() + "</h4>");
        l_new_root.appendChild( l_data);

        //=====================================================================
        // Inline if becuase of request from email (Joe Baird: 11/15/2005)
        //
        //  I know this is ugly, but: on the Store Attributes page, if the
        // selected attribute has a multiple flag of "Y" , but the
        // category_description (parent record) is "COMMON ATTRIBUTES", treat it as
        // though the multiple_flag is "N".  Basically, this means that the "2005
        // Test Cells" will have the "multiple" functionality available, but the
        // "FREQUENCY" attribute will not.  Sorry about the confusion on this.
        //=====================================================================
        l_new_root.setAttribute( "select_multiple_flag", ( m_cat_values.col( 0, 3).getString().equals( "COMMON ATTRIBUTES")
                                                         ? "N"
                                                         : m_cat_values.col( 0, 1).getString()));
      //l_new_root.setAttribute( "select_multiple_flag", m_cat_values.col( 0, 1).getString());
        l_new_root.setAttribute( "data_type",            m_cat_values.col( 0, 2).getString());
        
        //=====================================================================
        // Propagate the following form varaibles...
        //=====================================================================
        l_new_root.setAttribute( "ATTRIBUTE_ID", m_page.getParameterString( "ATTRIBUTE_ID"));
        l_new_root.setAttribute( "PARTNER_ID", m_page.getParameterString( "PARTNER_ID"));
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 123: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "STATE_ID",   m_page.getParameterString( "STATE_ID"));
        l_new_root.setAttribute( "SORT_BY",    m_page.getParameterString( "SORT_BY"));
        l_new_root.setAttribute( "STATUS",     m_page.getParameterString( "STATUS"));
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 124: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "MORE",       m_bps.more() ? "Y" : "N");
        l_new_root.setAttribute( "START_ROW",  "" + l_iStartRow);
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 125: " + m_now.elapsed() + "</h4>");
        l_new_root.setAttribute( "END_BEFORE", "" + l_iEndBefore);
        l_new_root.setAttribute( "TOTAL_NUM_BPS", "" + m_bps.iRecordCount());
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 122: " + m_now.elapsed() + "</h4>");
        
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 126: " + m_now.elapsed() + "</h4>");
        if( m_page.isDebug()) l_composite.dump( m_out, "Composit XML Document");
        if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 127: " + m_now.elapsed() + "</h4>");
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
            m_out.println( "<div class=\"screen-description\">AOL Store Attribute Updates - Update</div>");

            if( m_page.parameterExists( "changes_applied"))
                m_out.println( "<div class=\"changes-applied-text\">CHANGES APPLIED</div>");

            m_ATTRIBUTE_ID = m_page.getParameterString( "ATTRIBUTE_ID");
            m_log.debug( "mde_action_aol_store_attributes_search:execute_page (begin).");
            if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint 0: " + m_now.elapsed() + "</h4>");

            if( m_page.parameterExists( "START_ROW"))
                l_iStartRow = m_page.getParameterInt( "START_ROW");
            if( m_page.parameterExists( "END_BEFORE"))
                l_iEndBefore = m_page.getParameterInt( "END_BEFORE");

            //=============================================================================
            // Get the five input matrix
            //=============================================================================
            if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_results: CP1</h2>");
            get_matrix_data();
            if( m_bps.num_rows() > 0)
            {
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_results: CP2</h2>");
                get_matrix_changes();
            
                //if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_results: CP3</h2>");
                //adjust_matrix();

                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_results: CP4</h2>");
                create_composite_doc();
                if( m_page.isDebug()) m_out.println( "<h2>mde_action_aol_store_attributes_results: CP5</h2>");
                String l_xlt_file = properties().http_base() + "/xlt/action_custom_store_attributes.xlt";
                if( m_page.isDebug()) m_out.println( "<pre>" + l_xlt_file + "</pre>");
                l_composite.transform( l_xlt_file, m_out.getWriter());
                if( m_page.isDebug()) m_out.println( "<h4>Time Checkpoint Last: " + m_now.elapsed() + "</h4>");

                if( m_page.isDebug()) m_out.println( "<p>End</p>");
            }
            else
                m_out.println( "<h2>No Data Found</h2>");
        }
        catch( Exception e)
        { l_main_exception = e; }
        if( l_main_exception != null)
            throw new wds_form_exception (l_main_exception.getMessage());
    }

    private wds_query     l_super_matrix              = null;
    private wds_xml_doc   l_composite                 = null;
}
