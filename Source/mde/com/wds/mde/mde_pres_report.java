package com.wds.mde;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.html.*;
import com.wds.utils.*;
import com.wds.xml.*;
import java.util.Vector;
import java.util.Hashtable;
import javax.xml.parsers.ParserConfigurationException;
import org.w3c.dom.*;
import org.xml.sax.SAXException;
import java.io.IOException;
import java.sql.SQLException;
import javax.servlet.http.HttpServletRequest;
import java.util.Enumeration;


/**
 * This class is used to encapsulate the transformation required needed
 * to transform a wds_query based wds_xmnl_doc object into the XML document
 * needed to present an HTML report.
 *
 * Please note that this object does not product HTML, but instead, an
 * XML document that can then be transformed with a action_grid_request.xlt
 * stylesheet.
 *
 * It is possible that this may be handled with and XSLT stylesheet
 * directly, but at the time this object was created, we did not know
 * if it was enough.
 */
public class mde_pres_report extends wds_logging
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
     * The constructor takes the presentation that the transformation will be
     * applied to, and the select results as an XML document.
     */
    public mde_pres_report( mde_presentation a_mde_presentation
                          , wds_xml_doc      a_select_results)
    throws SQLException
    , wds_stream_exception
    {
        super( "com.wds.mde.mde_pres_report");
        m_wg_presentation_id = a_mde_presentation.wg_presentation_id();
        m_wds_query          = a_mde_presentation.get_wds_query();
        m_select_results     = a_select_results;
    }

    /**
     * This is a less parameter overload of the getGridXML function.  Refer to that for
     * more information.
     */
    public wds_xml_doc getGridXML( mde_screen a_scrn, String a_filter, String a_AID, String a_FK)
    throws ParserConfigurationException
    , SAXException
    , IOException
    , mde_grid_exception
    , wds_pairs_exception
    , wds_stream_exception
    , wds_properties_exception
    {
        return getGridXML( a_scrn, a_filter, a_AID, a_FK, "", "", "", "", "");
    }
    
    /**
     * This will create append request values to the end of a document.
     */
    public static Element appendRequestValues( wds_xml_doc         a_doc
                                             , HttpServletRequest  a_request
                                             , String              a_filter)
    {
        Element l_parms = a_doc.createElement( "request");
                    
        Enumeration l_enum = a_request.getParameterNames();
        while( l_enum.hasMoreElements())
        {
            String l_arg_name  = (String)l_enum.nextElement();
            
            if(    (a_filter.length() == 0)
                || (l_arg_name.indexOf( a_filter) == -1)
              )
            {
                String l_arg_value = a_request.getParameter( l_arg_name);
                
                Element l_parm  = a_doc.createElement( "parm");
                Element l_name  = a_doc.createElement( "name");
                Element l_value = a_doc.createElement( "value");

                Text    l_name_text  = a_doc.createTextNode( l_arg_name);
                Text    l_value_text = a_doc.createTextNode( l_arg_value);
                
                l_name.appendChild(  l_name_text);
                l_value.appendChild( l_value_text);
                
                l_parm.appendChild( l_name);
                l_parm.appendChild( l_value);
                
                l_parms.appendChild( l_parm);
            }
        }
        
        Element l_rep_root = a_doc.getDocumentElement();
        l_rep_root.appendChild( l_parms);

        return l_parms;
    }
    
    
    /**
     * This is the grid transformation function.  This produces an XML document that can
     * then directly be translated by action_grid_request.xlt, or some similar HTML grid
     * presentation stylesheet.
     */
    public wds_xml_doc getGridXML( mde_screen a_scrn
                                 , String a_filter
                                 , String a_AID
                                 , String a_FK
                                 , String a_FLDNAME
                                 , String a_FRMNAME
                                 , String a_FILTERNAMES
                                 , String a_FILTERVALUES
                                 , String a_skin_dir
                                 )
    throws ParserConfigurationException
    , SAXException
    , IOException
    , mde_grid_exception
    , wds_pairs_exception
    , wds_stream_exception
    , wds_properties_exception
    {
        m_log.debug( "mde_pres_report::getGridXML");
        wds_dateobj l_now = new wds_dateobj ();
        wds_xml_doc l_new_doc = new wds_xml_doc( m_select_results);
        //debug( "mde_pres_report::getGridXML: Checkpoint 1: " + l_now.milliseconds());
        Element l_root = (Element)l_new_doc.getDocumentElement();
        //if( a_R.length() > 0)
        //l_root.setAttribute( "passedr", "" + a_R);
        if( a_FK.length() > 0)
        l_root.setAttribute( "fk",      a_FK);
        if( a_AID.length() > 0)
        l_root.setAttribute( "aid", "" + a_AID);
        if( a_filter.length() > 0)
        l_root.setAttribute( "filter", "" + a_filter);
        l_root.setAttribute( "pid", "" + m_wg_presentation_id);
        l_root.setAttribute( "mainpid", properties().menu_presentation_id());
        if( a_FLDNAME.length() > 0)
        l_root.setAttribute( "fldname", a_FLDNAME);
        if( a_FRMNAME.length() > 0)
        l_root.setAttribute( "frmname", a_FRMNAME);
        if( a_FILTERNAMES.length() > 0)
        l_root.setAttribute( "filternames", a_FILTERNAMES);
        if( a_FILTERVALUES.length() > 0)
        l_root.setAttribute( "filtervalues", a_FILTERVALUES);
        if( a_skin_dir.length() > 0)
        l_root.setAttribute( "skindir", a_skin_dir);
        NodeList l_main_nodes = l_root.getChildNodes();
        Node l_cols = l_main_nodes.item( 0);
        NodeList l_col_nodes = l_cols.getChildNodes();

        l_root.setAttribute( "nomn_upload_url", properties().nomn_upload_url());
        //debug( "mde_pres_report::getGridXML: Checkpoint 2: " + l_now.milliseconds());
        //debug( "mde_pres_report::getGridXML: Check Columns: " + l_col_nodes.getLength() + ". " + m_wds_query.num_rows());

        int l_iGridSeqCount = l_col_nodes.getLength();
        Vector l_sidx = a_scrn.sort_all_seq( mde_fields.m_scr_show_on_grid_seq);
        m_log.debug( "mde_pres_report::getGridXML: CP 2a: " + l_iGridSeqCount);
        for( int l_si = 0; l_si < l_sidx.size(); ++l_si)
        {
            int i = ((Integer)l_sidx.get( l_si)).intValue();
            m_log.debug( "mde_pres_report::getGridXML: l_sidx[ " + l_si + "]: " + i);
        }
        //=====================================================================
        // This loop will add attribute information to the rowset needed
        // by the final translation XLT document.
        //=====================================================================
        for( int z = a_scrn.end_idx() - 1; z >= a_scrn.begin_idx(); --z)
        {
            m_log.debug( "mde_pres_report::getGridXML: z: " + z);
            int i = ((Integer)l_sidx.get( z - a_scrn.begin_idx())).intValue();
            m_log.debug( "mde_pres_report::getGridXML: i: " + i);
            if(    (m_wds_query.col( i, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                || (m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNotNull()))
            {
                --l_iGridSeqCount;
                m_log.debug( "mde_pres_report::getGridXML: iter: " + l_iGridSeqCount + ". " + i);
                Element l_col = (Element)l_col_nodes.item( l_iGridSeqCount);
                m_log.debug( "mde_pres_report::getGridXML: vals: " + l_iGridSeqCount + ". " + i);
                l_col.setAttribute( "colname", m_wds_query.col( i, mde_fields.m_scr_element_name).getString());
                l_col.setAttribute( "widget",  m_wds_query.col( i, mde_fields.m_wgt_virt_widget_class).getString());
                l_col.setAttribute( "hidden"
                                  , ( m_wds_query.col( i, mde_fields.m_scr_show_on_grid_seq).isNull()
                                    ? "true"
                                    : "false")); // removeChild( l_col);
                Node l_text = l_col.getFirstChild();
                m_log.debug( "mde_pres_report::getGridXML: old_text: " + l_text.getNodeValue());
                l_text.setNodeValue( m_wds_query.col( i, mde_fields.m_scr_field_label).getString());
            }
        }
        m_log.debug( "mde_pres_report::getGridXML: final: l_iGridSeqCount: " + l_iGridSeqCount);

        m_log.debug( "mde_pres_report::getGridXML: Checkpoint 4: " + l_now.milliseconds());
        m_log.debug( "mde_pres_report::getGridXML: Check Rows");
        m_log.debug( "mde_pres_report::getGridXML: Getting the root of them main nodes");
        
        Node l_rows = l_main_nodes.item( 1);
        NodeList l_row_nodes = l_rows.getChildNodes();

        //=====================================================================
        // This loop will
        // 1) Make inserts into SDROP values
        // 2) Accumulate the primary key for each row on the grid
        //=====================================================================
        //m_log.debug( "mde_pres_report::getGridXML: looping on");
        for( int i = 0; i < l_row_nodes.getLength(); ++i)
        {
            Element l_row = (Element)l_row_nodes.item( i);
            NodeList l_row_cols = l_row.getChildNodes();
            //debug( "mde_pres_report::getGridXML: Check Row Col: " + i);
            String l_pks = "";
            int l_iThisGridSeq = l_col_nodes.getLength();
            //debug( "mde_pres_report::getGridXML: l_iThisGridSeq: " + l_iThisGridSeq);
            for( int z = a_scrn.end_idx() - 1; z >= a_scrn.begin_idx(); --z)
            {
                
                //debug( "mde_pres_report::getGridXML: checking loc: " + (z - a_scrn.begin_idx()));
                int j = ((Integer)l_sidx.get( z - a_scrn.begin_idx())).intValue();
                //debug( "mde_pres_report::getGridXML: j : " + j);
                if(    (m_wds_query.col( j, mde_fields.m_scr_table_col_flag).getString().equals( "Y"))
                    || (m_wds_query.col( j, mde_fields.m_scr_show_on_grid_seq).isNotNull()))
                {
                    Element l_col = (Element)l_row_cols.item( --l_iThisGridSeq);
                    //debug( "mde_pres_report::getGridXML: l_iThisGridSeq adj: " + l_iThisGridSeq);
                    //debug( "mde_pres_report::getGridXML: RowCol: " + m_wds_query.col( j, mde_fields.m_scr_element_name).getString());
                    //debug( "mde_pres_report::getGridXML: ElementName: " + l_col.getNodeName());
                    //debug( "mde_pres_report::getGridXML: Checking Row Col: (" + i + "|" + l_iThisGridSeq + "), " + j);

                    if( m_wds_query.col( j, mde_fields.m_wgt_virt_widget_class).getString().equals( "SDROP"))
                    {
                        NodeList l_tmpList = l_col.getChildNodes();
                        if( l_tmpList.getLength() > 1)
                            throw new mde_grid_exception( "Data Node z=" + z + " j=" + j + " : (" + m_wds_query.col( j, mde_fields.m_scr_element_name).getString() + ") has more then one child.  It has " + l_tmpList.getLength());
                        if( l_tmpList.getLength() == 1)
                        {
                            Node l_dataNode    = l_tmpList.item( 0);
                            if( m_wds_query.col( j, mde_fields.m_scr_static_field_data).isNull())
                                throw new mde_grid_exception( "No Static Data for SDROP widget item " + m_wds_query.col( j, mde_fields.m_scr_element_name).getString());
                            wds_hash l_list = new wds_hash ();
                            //debug( "mde_pres_report::getGridXML: call to load_delim.");
                            l_list.load_delim( m_wds_query.col( j, mde_fields.m_scr_static_field_data).getString());
                            //debug( "mde_pres_report::getGridXML: sdrop reset: " + l_dataNode.getNodeValue());
                            //debug( "mde_pres_report::getGridXML: sdrop reset2: " + l_list.get( l_dataNode.getNodeValue()));
                            l_dataNode.setNodeValue( l_list.get( l_dataNode.getNodeValue()));
                        }
                    }
                    if( m_wds_query.col( j, mde_fields.m_scr_primary_key_seq).isNotNull())
                    {
                        //debug( "mde_pres_report::getGridXML: pk_seq");
                        if( l_pks.length() != 0)
                            l_pks += "|";
                        //debug( "mde_pres_report::getGridXML: l_pks: " + l_pks);

                        if( !l_col.hasChildNodes())
                            throw new mde_grid_exception( "Data Node z=" + z + " j=" + j + " : (" + m_wds_query.col( j, mde_fields.m_scr_element_name).getString() + ") has the primary key set and does not have an expected value.");

                        String l_value = (l_col.getChildNodes()).item( 0).getNodeValue();
                        //debug( "mde_pres_report::getGridXML: l_value: " + l_value);
                        l_pks += m_wds_query.col( j, mde_fields.m_scr_element_name).getString() + "=" + l_value;
                        //debug( "mde_pres_report::getGridXML: l_pks(2): " + l_pks);
                    }
                }
            }
            //if( l_pks != null)
            //    m_log.debug( "mde_pres_report::getGridXML: l_pks: " + l_pks);

            l_row.setAttribute( "pk", a_FLDNAME.length() > 0
                                    ? l_pks
                                    : wds_utils.encrypt( l_pks));
        }
        //debug( "mde_pres_report::getGridXML: Checkpoint 5: " + l_now.milliseconds());

        Element l_eleRowActions       = l_new_doc.createElement( "row_actions");
        for( int l_row = 0; l_row < a_scrn.get_row_actions().num_rows(); ++l_row)
        {
            Element l_eleRowAction       = l_new_doc.createElement( "action");
            mde_action_item l_item = a_scrn.get_row_actions().get_action_item( l_row);
            l_eleRowAction.setAttribute( "aid",     l_item.wg_screen_action_id());
            l_eleRowAction.setAttribute( "pres_id", l_item.wg_presentation_id());
            l_eleRowAction.setAttribute( "seq",     l_item.appear_on_grid_seq());
            l_eleRowAction.setAttribute( "href",    l_item.action_method());
            l_eleRowAction.setAttribute( "url",     l_item.URL());
            l_eleRowAction.setAttribute( "link",    l_item.link_text());
            if( a_FK.length() > 0)
            l_eleRowAction.setAttribute( "fk",      a_FK);
            l_eleRowActions.appendChild( l_eleRowAction);
        }
        l_root.appendChild( l_eleRowActions);

        Element l_elePageActions       = l_new_doc.createElement( "page_actions");
        for( int l_page = 0; l_page < a_scrn.get_page_actions().num_rows(); ++l_page)
        {
            Element l_elePageAction       = l_new_doc.createElement( "action");
            mde_action_item l_item = a_scrn.get_page_actions().get_action_item( l_page);
            l_elePageAction.setAttribute( "aid",     l_item.wg_screen_action_id());
            l_elePageAction.setAttribute( "pres_id", l_item.wg_presentation_id());
            l_elePageAction.setAttribute( "seq",     l_item.appear_on_grid_seq());
            l_elePageAction.setAttribute( "href",    l_item.action_method());
            l_elePageAction.setAttribute( "url",     l_item.URL());
            l_elePageAction.setAttribute( "link",    l_item.link_text());
            l_elePageActions.appendChild( l_elePageAction);
        }
        l_root.appendChild( l_elePageActions);

        return l_new_doc;
    }

    /**
     * This function will dump out all of the information related to the grid
     * that is related to information being displayed in "debug" mode.
     */
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        if( m_actions != null)
        {
            a_out.println( "<h4>mde_pres_report fro m_wg_presentation_id = " + m_wg_presentation_id + "</h4>");
            m_actions.dump( a_out);
        }
        else
            a_out.println( "<h4>mde_pres_report [getGridXML has not been called]");
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private mde_actions  m_actions            = null;
    private int          m_wg_presentation_id = 0;
    private wds_query    m_wds_query          = null;
    private wds_xml_doc  m_select_results     = null;
}
