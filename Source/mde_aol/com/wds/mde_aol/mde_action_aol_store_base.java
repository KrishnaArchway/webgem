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
public class mde_action_aol_store_base
extends mde_action_custom_base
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
    public mde_action_aol_store_base( HttpSession          a_session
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

    public void execute()
    throws wds_xml_session_exception
    , wds_xml_exception
    , wds_xml_properties_exception
    , wds_properties_exception
    , wds_stream_exception
    , wds_form_exception
    , SQLException
    , ParserConfigurationException
    , SAXException
    , IOException
    , ClassNotFoundException
    , mde_select_exception
    {
        Exception l_main_exception = null;
        try
        {
            super.execute(); // This will allow derriving class to enchance
        }
        catch( Exception e)
        { l_main_exception = e; }
        finally
        {
            if( l_main_exception != null)
                throw new wds_form_exception( l_main_exception.getMessage());
        }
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
        throw new mde_grid_exception ("** UNEXPECTED: You need to derrive mde_action_aol_store_base::execute_action");
    }
    
    //public wds_xml_query update_changed_rows( String a_cached_query, wds_query l_ChangedRows, wds_query l_query)
    //throws wds_matrix_exception
    //, wds_stream_exception
    //, ParserConfigurationException
    //, wds_xml_exception
    //, IOException
    //{
    //    return update_changed_rows( a_cached_query, l_ChangedRows, l_query, 2);
    //}

    public wds_xml_query update_changed_rows( String    a_cached_query
                                            , wds_query l_ChangedRows
                                            , wds_query l_query
                                            , int       a_iIndexCol1
                                            , int       a_iIndexCol2
                                            , int       a_iIndexCol3
                                            )
    throws wds_matrix_exception
    , wds_stream_exception
    , ParserConfigurationException
    , wds_xml_exception
    , IOException
    {
        if( m_page.isDebug()) m_out.println( "maasb::update_changed_rows: enter");
        //=================================================
        // Add Changed Rows on the last page.
        //=================================================
        wds_xml_query l_query_xml = null;
        if( l_ChangedRows.num_rows() > 0)
        {
            if( l_query == null)
                throw new wds_matrix_exception ("** UNEXPECTED: l_query cannot be null at this point");

            Hashtable l_hash = null;
            if(    (a_iIndexCol2 == -1)
                && (a_iIndexCol3 == -1))
                l_hash = l_query.indexByID( a_iIndexCol1);
            else if( a_iIndexCol3 == -1)
                l_hash = l_query.indexByID( a_iIndexCol1, a_iIndexCol2);
            else
                l_hash = l_query.indexByID( a_iIndexCol1, a_iIndexCol2, a_iIndexCol3);

            for( int l_new_row_idx = 0; l_new_row_idx < l_ChangedRows.num_rows(); ++l_new_row_idx)
            {
                if( m_page.isDebug()) m_out.println( "Changed Row Index: " + l_new_row_idx + "<br/>");
                Vector l_chg_vec_row = l_ChangedRows.row( l_new_row_idx);
                String l_chg_key     = ((wds_col)l_chg_vec_row.get( a_iIndexCol1)).getString()
                                     + ( (a_iIndexCol2 == -1)
                                       ? ""
                                       : ( "|"
                                         + ((wds_col)l_chg_vec_row.get( a_iIndexCol2)).getString()
                                         + ( (a_iIndexCol3 == -1)
                                           ? ""
                                           :   "|"
                                             + ((wds_col)l_chg_vec_row.get( a_iIndexCol3)).getString()
                                           )
                                         )
                                       )
                                     ;
                if( m_page.isDebug()) m_out.println( "Look for Key: " + l_chg_key + "<br/>");
                Vector l_csh_vec_row = (Vector)l_hash.get( l_chg_key);
                if( l_csh_vec_row != null)
                {
                    if( m_page.isDebug()) m_out.println( "Row Found!<br/>");
                    if( m_page.isDebug()) m_out.println( "Changed Row Index<br/>");
                    // This was already cached changed.  We must change this.
                    for( int l_chg_col_idx = 0; l_chg_col_idx < l_chg_vec_row.size(); ++l_chg_col_idx)
                        if(    (l_chg_col_idx != a_iIndexCol1)
                            && (l_chg_col_idx != a_iIndexCol2)
                            && (    (a_iIndexCol3 == -1)
                                 || (l_chg_col_idx != a_iIndexCol3)))
                            ((wds_col)l_csh_vec_row.get( l_chg_col_idx)).changeValue
                                (((wds_col)l_chg_vec_row.get( l_chg_col_idx)).getString());
                }
                else
                {
                    if( m_page.isDebug()) m_out.println( "Adding New Row<br/>");
                    l_query.addRow( l_chg_vec_row);
                }
            }

            if( m_page.isDebug())
            {
                m_out.println( "<h4>FINAL CACHED " + a_cached_query + "</h4>");
                l_query.dump( m_out);
            }

            l_query_xml = new wds_xml_query( l_query);
        }
        else
            l_query_xml = new wds_xml_query( l_query);
        
        // In either case, we need to track the changes.
        m_page.session().cacheQuery( a_cached_query, l_query_xml);
        m_page.writeSession();

        return l_query_xml;
    }

    //=======================================================================
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    // PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROTECTED  PROT
    //=======================================================================
    protected final String g_base_cached_criteria                 = "cached_criteria";
    protected final String g_base_cached_bps                      = "cached_bps";
    protected final String g_current                         = "current";
    protected final String g_future                          = "future";
    

    //=========================================================================
    // private member data
    //=========================================================================
    protected void add_xml_query( Element       l_new_root
                              , String        a_cache_name
                              , wds_xml_query a_wds_xml_query
                              , wds_xml_doc   l_composite
                              , int           a_index_col1
                              )
    throws wds_xml_exception
    , wds_stream_exception
    {
        add_xml_query( l_new_root, a_cache_name, a_wds_xml_query, l_composite, a_index_col1, -1, -1);
    }

    protected void add_xml_query( Element       l_new_root
                              , String        a_cache_name
                              , wds_xml_query a_wds_xml_query
                              , wds_xml_doc   l_composite
                              , int           a_index_col1
                              , int           a_index_col2
                              )
    throws wds_xml_exception
    , wds_stream_exception
    {
        add_xml_query( l_new_root, a_cache_name, a_wds_xml_query, l_composite, a_index_col1, a_index_col2, -1);
    }

    protected void add_xml_query( Element       l_new_root
                              , String        a_cache_name
                              , wds_xml_query a_wds_xml_query
                              , wds_xml_doc   l_composite
                              , int           a_index_col1
                              , int           a_index_col2
                              , int           a_index_col3
                              )
    throws wds_xml_exception
    , wds_stream_exception
    {
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 1<br/>");
        Element l_query_node5   = l_composite.createElement( a_cache_name);
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 2<br/>");
        Element l_query5 = (Element)l_composite.importNode( (Node)a_wds_xml_query.get_wds_xml_doc().getDocumentElement(), true);
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 3<br/>");
        
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 4<br/>");
        if(    (a_index_col2 == -1)
            && (a_index_col3 == -1))
        {
            //if( m_page.isDebug()) m_out.println( "add_xml_query : 5<br/>");
            makeColsAttributes( l_query5, a_index_col1); // This is a way to "index" in makeColsAttributes
        }        
        else if( a_index_col3 == -1)
        {
            //if( m_page.isDebug()) m_out.println( "add_xml_query : 6<br/>");
            makeColsAttributes( l_query5, a_index_col1, a_index_col2); // This is a way to "index" in makeColsAttributes
        }        
        else
        {
            //if( m_page.isDebug()) m_out.println( "add_xml_query : 7<br/>");
            makeColsAttributes( l_query5, a_index_col1, a_index_col2, a_index_col3); // This is a way to "index" in makeColsAttributes
        }        
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 8<br/>");
        l_query_node5.appendChild( l_query5);
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 9<br/>");
        l_new_root.appendChild( l_query_node5);
        //if( m_page.isDebug()) m_out.println( "add_xml_query : 10<br/>");
    }

    protected void makeColsAttributes( Element l_query2, int l_iPK1_col)
    throws wds_stream_exception
    {
        NodeList l_query2_children = l_query2.getChildNodes();
        Element l_scheduled_cols = (Element)l_query2_children.item( 0);
        Element l_node_pk1  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK1_col);

        String l_col1_name = getTextContent( l_node_pk1);
        
        Element l_scheduled_rows = (Element)l_query2_children.item( 1);
        NodeList l_each_row = l_scheduled_rows.getChildNodes();
        for( int i = 0; i < l_each_row.getLength(); ++i)
        {
            Element l_row = (Element)l_each_row.item( i);
            Element l_rowcol_pk1  = (Element)l_row.getChildNodes().item( l_iPK1_col);
        
            String l_rowcol1_value = getTextContent( l_rowcol_pk1);
            
            l_row.setAttribute( l_col1_name, l_rowcol1_value);
        }
    }
    
    protected void makeColsAttributes( Element l_query2, int l_iPK1_col, int l_iPK2_col)
    throws wds_stream_exception
    {
        NodeList l_query2_children = l_query2.getChildNodes();
        Element l_scheduled_cols = (Element)l_query2_children.item( 0);
        Element l_node_pk1  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK1_col);
        Element l_node_pk2  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK2_col);

        String l_col1_name = getTextContent( l_node_pk1);
        String l_col2_name = getTextContent( l_node_pk2);
        
        Element l_scheduled_rows = (Element)l_query2_children.item( 1);
        NodeList l_each_row = l_scheduled_rows.getChildNodes();
        for( int i = 0; i < l_each_row.getLength(); ++i)
        {
            Element l_row = (Element)l_each_row.item( i);
            Element l_rowcol_pk1  = (Element)l_row.getChildNodes().item( l_iPK1_col);
            Element l_rowcol_pk2  = (Element)l_row.getChildNodes().item( l_iPK2_col);
        
            String l_rowcol1_value = getTextContent( l_rowcol_pk1);
            String l_rowcol2_value = getTextContent( l_rowcol_pk2);
            
            l_row.setAttribute( l_col1_name, l_rowcol1_value);
            l_row.setAttribute( l_col2_name, l_rowcol2_value);
        }
    }
    
    protected void makeColsAttributes( Element l_query2, int l_iPK1_col, int l_iPK2_col, int l_iPK3_col)
    throws wds_stream_exception
    {
        NodeList l_query2_children = l_query2.getChildNodes();
        Element l_scheduled_cols = (Element)l_query2_children.item( 0);
        Element l_node_pk1  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK1_col);
        Element l_node_pk2  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK2_col);
        Element l_node_pk3  = (Element)l_scheduled_cols.getChildNodes().item( l_iPK3_col);

        String l_col1_name = getTextContent( l_node_pk1);
        String l_col2_name = getTextContent( l_node_pk2);
        String l_col3_name = getTextContent( l_node_pk3);
        
        Element l_scheduled_rows = (Element)l_query2_children.item( 1);
        NodeList l_each_row = l_scheduled_rows.getChildNodes();
        for( int i = 0; i < l_each_row.getLength(); ++i)
        {
            Element l_row = (Element)l_each_row.item( i);
            Element l_rowcol_pk1  = (Element)l_row.getChildNodes().item( l_iPK1_col);
            Element l_rowcol_pk2  = (Element)l_row.getChildNodes().item( l_iPK2_col);
            Element l_rowcol_pk3  = (Element)l_row.getChildNodes().item( l_iPK3_col);
        
            String l_rowcol1_value = getTextContent( l_rowcol_pk1);
            String l_rowcol2_value = getTextContent( l_rowcol_pk2);
            String l_rowcol3_value = getTextContent( l_rowcol_pk3);
            
            l_row.setAttribute( l_col1_name, l_rowcol1_value);
            l_row.setAttribute( l_col2_name, l_rowcol2_value);
            l_row.setAttribute( l_col3_name, l_rowcol3_value);
        }
    }
    
    private String getTextContent( Element a_elem)
    throws wds_stream_exception
    {
        //return a_elem.getTextContent();
        
        NodeList l_nl = a_elem.getChildNodes();
        if( l_nl.getLength() != 1)
            throw new wds_stream_exception ("** UNEXPECTED: mde_action_aol_store_attributes_base::getTextContent( Expected Text Child)");
            
        Text l_text = (Text)l_nl.item( 0);
        return l_text.getNodeValue();
    }
}
