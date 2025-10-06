package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.*;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilder;
import java.io.IOException;
import java.io.Writer;
import javax.xml.parsers.ParserConfigurationException;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.util.Vector;
import org.w3c.dom.*;
import org.xml.sax.SAXException;

import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

/*
 * This class us used to give a data structure to a arbitrary java.sql.ResultSet
 * JDBC query return, and to give it a persistent random access data structure.
 */
 public class wds_xml_query extends wds_logging
{
    //==========================================================================
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    // public  public  public  public  public  public  public  public  public  p
    //==========================================================================
    public wds_xml_query ( ResultSet a_rs)
    throws wds_stream_exception
    , SQLException
    , ParserConfigurationException
    {
        super( "com.wds.xml.wds_xml_query");
        init_ResultSet( a_rs, 0, 0);
    }

    public wds_xml_query ( ResultSet a_rs, int a_start_row, int a_end_before)
    throws wds_stream_exception
    , SQLException
    , ParserConfigurationException
    {
        super( "com.wds.xml.wds_xml_query");
        init_ResultSet( a_rs, a_start_row, a_end_before);
    }

    /**
     * This create a query from node that is the root of a query, or a wds_xml_query node.
     * It may be embedded in session data.
     */
    public wds_xml_query ( Element a_element)
    throws wds_stream_exception
    , SQLException
    , ParserConfigurationException
    , SAXException
    , IOException
    {
        super( "com.wds.xml::wds_xml_query (Element)");

        m_log.debug( "com.wds.xml::wds_xml_query (Element): Element Name" + a_element.getNodeName());

        m_log.debug( "com.wds.xml::wds_xml_query (Element): CP0");
        wds_stream l_wdss = new wds_sstream ();

        l_wdss.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><wds_xml_query/>");

        // Kind of creating in reverse...
        m_wds_xml_doc = new wds_xml_doc (l_wdss);
        m_doc         = m_wds_xml_doc.getDocument();

        m_log.debug( "com.wds.xml::wds_xml_query (Element): CP1");
        Element l_root = m_wds_xml_doc.getDocumentElement();
        String l_total_size = a_element.getAttribute( "total_size");
        l_root.setAttribute( "total_size", l_total_size);
        
        m_log.debug( "com.wds.xml::wds_xml_query (Element): CP2");
        NodeList l_children = a_element.getChildNodes();
        m_log.debug( "com.wds.xml::wds_xml_query (Element): CP3");
        //for( int i = l_children.getLength() - 1; i >= 0; --i)
        for( int i = 0; i < l_children.getLength(); ++i)
        {
            m_log.debug( "com.wds.xml::wds_xml_query (Element): CP4");
            Element l_item = (Element)l_children.item( i);
            
            Element l_root_node = (Element)m_wds_xml_doc.importNode( (Node)l_item, true);
            m_log.debug( "com.wds.xml::wds_xml_query (Element): CP5");
            l_root.appendChild( l_root_node);
            m_log.debug( "com.wds.xml::wds_xml_query (Element): CP6");
        }
    }

    private void init_ResultSet ( ResultSet a_rs, int a_start_row, int a_end_before)
    throws wds_stream_exception
    , SQLException
    , ParserConfigurationException
    {
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_doc                         = l_docb.newDocument();
        m_wds_xml_doc = new wds_xml_doc( m_doc);

        Element l_eleRoot    = m_doc.createElement( "wds_xml_query");
        Element l_eleColumns = m_doc.createElement( "cols");
        ResultSetMetaData l_rsmd = a_rs.getMetaData();
        l_eleColumns.setAttribute( "count", "" + l_rsmd.getColumnCount());
        for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
        {
            Text    l_txtCol  = m_doc.createTextNode( l_rsmd.getColumnName( i));
            Element l_eleCol  = m_doc.createElement( "col");
            l_eleCol.appendChild( l_txtCol);
            l_eleColumns.appendChild( l_eleCol);
        }
        l_eleRoot.appendChild( l_eleColumns);

        Element l_eleRows = m_doc.createElement( "rows");
        int l_iRowCount = 0;
        int l_iPosition = 0;
        while( a_rs.next())
        {
            if( l_iRowCount >= a_start_row)
            {
                Element l_eleRow = m_doc.createElement( "row");
                l_eleRow.setAttribute( "pos", ("" + l_iPosition++));
                for( int i = 1; i <= l_rsmd.getColumnCount(); i++)
                {
                    String l_str = a_rs.getString( i);
                    Text l_txtCol;
                    if( a_rs.wasNull())
                        l_txtCol  = m_doc.createTextNode( "");
                    else
                        l_txtCol  = m_doc.createTextNode( l_str);
                    Element l_eleCol  = m_doc.createElement( "col");
                    l_eleCol.appendChild( l_txtCol);
                    l_eleRow.appendChild( l_eleCol);
                }
                l_eleRows.appendChild( l_eleRow);
            }
            l_iRowCount++;
            if( l_iRowCount == a_end_before)
                break;
        }
        l_eleRows.setAttribute( "count",     "" + l_iRowCount);
        l_eleRows.setAttribute( "startrow",  "" + a_start_row);
        l_eleRows.setAttribute( "endbefore", "" + a_end_before);
        l_eleRows.setAttribute( "more",      (a_rs.next() == true ? "true" : "false"));
        l_eleRoot.appendChild( l_eleRows);
        m_doc.appendChild( l_eleRoot);
    }

    /*
     * This will convert a result set into an XML packet.
     */
    public wds_xml_query ( wds_query a_query)
    throws ParserConfigurationException
    {
        super( "com.wds.xml.wds_xml_query (wds_query)");
        init_wds_query( a_query, new Vector());
    }

    /*
     * This will convert a result set into an XML packet.
     */
    public wds_xml_query ( wds_query a_query, Vector a_attr)
    throws ParserConfigurationException
    {
        super( "com.wds.xml.wds_xml_query (wds_query, Vector)");
        init_wds_query( a_query, a_attr);
    }

    public Element getDocumentElement()
    {
        return m_doc.getDocumentElement();
    }

    /**
     * Add the attributes on this document.
     */
    public void addAttribute( String a_name, String a_value)
    {
        Element l_eleRoot    = m_doc.getDocumentElement();
        //=====================================================================
        // Add the Attributes to the document node.
        //=====================================================================
        l_eleRoot.setAttribute( a_name, a_value);
    }
    
    /*
     * Add the attributes on this document.
     */
    public void addAttributes( Vector a_attr)
    {
        Element l_eleRoot    = m_doc.getDocumentElement();

        //=====================================================================
        // Add the Attributes to the document node.
        //=====================================================================
        for( int a = 0; a < a_attr.size(); ++a)
        {
            wds_ro_pair l_pair = (wds_ro_pair)a_attr.get( a);
            l_eleRoot.setAttribute( l_pair.first(), l_pair.second());
        }
        //l_eleRoot.setAttribute( "total_size", "" + a_query.iRecordCount());
    }
    
    /*
     * This will convert a result set into an XML packet.
     */
    public void init_wds_query ( wds_query a_query, Vector a_attr)
    throws ParserConfigurationException
    {
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_doc                         = l_docb.newDocument();
        m_wds_xml_doc = new wds_xml_doc( m_doc);

        int l_num_rows = a_query.num_rows();
        int l_num_cols = a_query.num_cols();

        Element l_eleRoot    = m_doc.createElement( "wds_xml_query");

        //=====================================================================
        // Add the Attributes to the document node.
        //=====================================================================
        for( int a = 0; a < a_attr.size(); ++a)
        {
            wds_ro_pair l_pair = (wds_ro_pair)a_attr.get( a);
            l_eleRoot.setAttribute( l_pair.first(), l_pair.second());
        }
        l_eleRoot.setAttribute( "total_size", "" + a_query.iRecordCount());

        Element l_eleColumns = m_doc.createElement( "cols");
        l_eleColumns.setAttribute( "count", "" + l_num_cols);
        for( int i = 0; i < l_num_cols; ++i)
        {
            //debug( "initq: " + i);
            String  l_strName = a_query.colName( i);
            Text    l_txtCol  = m_doc.createTextNode( l_strName);
            Element l_eleCol  = m_doc.createElement( "col");
            l_eleCol.appendChild( l_txtCol);
            l_eleColumns.appendChild( l_eleCol);
        }
        l_eleRoot.appendChild( l_eleColumns);

        Element l_eleRows = m_doc.createElement( "rows");
        l_eleRows.setAttribute( "count",     "" + l_num_rows);
        l_eleRows.setAttribute( "startrow",  "" + a_query.start_row());
        l_eleRows.setAttribute( "endbefore", "" + a_query.end_before());
        l_eleRows.setAttribute( "more",      (a_query.more() ? "true" : "false"));
        for( int i = 0; i < l_num_rows; ++i)
        {
            //debug( "initq(2): " + i);
            Element l_eleRow = m_doc.createElement( "row");
            l_eleRow.setAttribute( "pos", ("" + i));
            for( int j = 0; j < l_num_cols; ++j)
            {
                //debug( "initq(3): " + i + ":" + j);
                Text l_txtCol;
                //debug( "initq(3a): ");
                wds_col l_col = (wds_col)a_query.col( i, j);
                //debug( "initq(3b): " + i);
                Element l_eleCol  = m_doc.createElement( "col");
                if( l_col.isNull())
                {
                    //debug( "initq(3d): " + i);
                    l_txtCol  = m_doc.createTextNode( "");
                }
                else if(    (l_col.getString().length() > 0)
                         && (l_col.getString().getBytes()[ 0] == 0))
                {
                    //debug( "initq(3d): " + i);
                    l_txtCol  = m_doc.createTextNode( "");
                    l_eleCol.setAttribute( "hasnull", "true");
                }
                else
                {
                    //debug( "initq(4): " + l_col.getString());
                    //debug( "initq(4A): " + BlowfishJ.BinConverter.bytesToBinHex( l_col.getString().getBytes()));
                    l_txtCol  = m_doc.createTextNode( l_col.getString());
                }
                l_eleCol.appendChild( l_txtCol);
                l_eleRow.appendChild( l_eleCol);
            }
            l_eleRows.appendChild( l_eleRow);
        }
        l_eleRoot.appendChild( l_eleRows);
        m_doc.appendChild( l_eleRoot);
    }

    public Element createElement( String s)
    { return m_doc.createElement( s); }

    public Text createCDATASection( String s)
    { return m_doc.createCDATASection( s); }

    /*
     * This will return the document in a string.  The XML in this string
     * will not contain any whitespace that is not actual text node information.
     * There will be no formatting whitespace in it.
     */
    public String getString()
    throws ParserConfigurationException
    , IOException
    {
        return m_wds_xml_doc.getString();
        //OutputFormat l_of = new OutputFormat (m_doc);
        //StringWriter l_sw = new StringWriter();
        //XMLSerializer l_xmls = new XMLSerializer( l_sw, l_of);
        //l_xmls.serialize( m_doc);
        //return l_sw.toString();
    }

    public void htmlXmlOut( wds_stream a_wos)
    throws ParserConfigurationException
    , wds_stream_exception
    , IOException
    {
        wds_htmlstream l_hstr = new wds_htmlstream();
        l_hstr.print( getString());
        a_wos.print( "<p>" + l_hstr.str() + "</p>");
    }

    /*
     * This will dump an XHTML presentable traversal of the document.
     */
    public void dump( wds_stream a_out, String a_str)
    throws wds_stream_exception
    {
        m_wds_xml_doc.dump( a_out, a_str);
    }

    /*
     * This will dump an XHTML presentable traversal of the document.
     */
    public void dump( wds_stream a_out)
    throws wds_stream_exception
    {
        m_wds_xml_doc.dump( a_out, "wds_xml_query::dump");
    }

    public wds_xml_doc get_wds_xml_doc()
    throws wds_xml_exception
    {
        if( m_wds_xml_doc == null)
            throw new wds_xml_exception ("m_wds_xml_doc is null in wds_xml_query");

        return m_wds_xml_doc;
    }
    
    public wds_query get_wds_query ()
    throws wds_matrix_exception
    {
        m_log.debug( "wds_xml_query::get_wds_query: enter");
        Element  l_root       = m_doc.getDocumentElement();
        NodeList l_main_nodes = l_root.getChildNodes();
        Element  l_colsElem   = (Element)l_main_nodes.item( 0);
        NodeList l_cols       = l_colsElem.getChildNodes();
        Element  l_rowsElem   = (Element)l_main_nodes.item( 1);
        NodeList l_rows       = l_rowsElem.getChildNodes();
        
        int      l_iNumCols   = Integer.parseInt( l_colsElem.getAttribute( "count"));
        int      l_iNumRows   = Integer.parseInt( l_rowsElem.getAttribute( "count"));
        int      l_iEndBefore = Integer.parseInt( l_rowsElem.getAttribute( "endbefore"));
        int      l_iStartRow  = Integer.parseInt( l_rowsElem.getAttribute( "startrow"));
        boolean  l_bMore      = l_rowsElem.getAttribute( "more").equals( "true");
        int      l_cidx       = 0;
        
        if( l_cols.getLength() != l_iNumCols)
            throw new wds_matrix_exception ("wds_xml_query::get_wds_query: Number of columns in XML Packet "
                                           + l_cols.getLength()
                                           + " is not equal to the cols/@count attribute "
                                           + l_iNumCols
                                           );

        if( l_rows.getLength() != l_iNumRows)
            throw new wds_matrix_exception ("wds_xml_query::get_wds_query: Number of rows in XML Packet "
                                           + l_rows.getLength()
                                           + " is not equal to the rows/@count attribute "
                                           + l_iNumRows
                                           );

        m_log.debug( "wds_xml_query::get_wds_query: l_iNumCols   : " + l_iNumCols   );
        m_log.debug( "wds_xml_query::get_wds_query: l_iNumRows   : " + l_iNumRows   );
        m_log.debug( "wds_xml_query::get_wds_query: l_iEndBefore : " + l_iEndBefore );
        m_log.debug( "wds_xml_query::get_wds_query: l_iStartRow  : " + l_iStartRow  );
        m_log.debug( "wds_xml_query::get_wds_query: l_bMore      : " + l_bMore      );

        Vector   l_colNames   = new Vector ();        
        for( l_cidx = 0; l_cidx < l_iNumCols; ++l_cidx)
        {
            m_log.debug( "wds_xml_query::get_wds_query: loop 1: l_cidx: " + l_cidx);
            Element l_colName = (Element)l_cols.item( l_cidx);
            Text    l_nameText = (Text)l_colName.getChildNodes().item( 0);
            m_log.debug( "wds_xml_query::get_wds_query: value (1) : " + l_nameText.getNodeValue());
            l_colNames.add( l_nameText.getNodeValue());
        }
        
        wds_query l_query = new wds_query (l_colNames, l_iNumRows);
        
        for( int l_ridx = 0; l_ridx < l_iNumRows; ++l_ridx)
        {
            m_log.debug( "wds_xml_query::get_wds_query: loop: l_ridx: " + l_ridx);
            Element l_row  = (Element)l_rows.item( l_ridx);
            int     l_iPos = Integer.parseInt( l_row.getAttribute( "pos"));
            m_log.debug( "wds_xml_query::get_wds_query: loop: cmp: " + l_ridx + ":" + l_iPos);
            if( l_ridx != l_iPos)
                throw new wds_matrix_exception ("wds_xml_query::get_wds_query: On Row "
                                               + l_ridx
                                               + " the pos attribute ("
                                               + l_iPos
                                               + ") does not match the position"
                                               );
            NodeList l_rowCols = l_row.getChildNodes();
            for( l_cidx = 0; l_cidx < l_iNumCols; ++l_cidx)
            {
                m_log.debug( "wds_xml_query::get_wds_query: loop (2): l_cidx: " + l_cidx);
                Element l_rowCol = (Element)l_rowCols.item( l_cidx);
                Text    l_colVal = (Text)l_rowCol.getChildNodes().item( 0); // l_colVal may be null...
                m_log.debug( "wds_xml_query::get_wds_query: loop (2): value: " + (l_colVal == null ? "" : l_colVal.getNodeValue()));
                m_log.debug( "wds_xml_query::get_wds_query: loop (2): setting position: " + l_ridx + ", " + l_cidx);
                l_query.col( l_ridx, l_cidx).changeValue( (l_colVal == null ? "" : l_colVal.getNodeValue()));
            }
        }
        m_log.debug( "wds_xml_query::get_wds_query: leave");

        return l_query;
    }

    public void transform( String a_xlt_file, Writer w)
    throws IOException
    , TransformerConfigurationException
    , TransformerException
    , ParserConfigurationException
    , wds_xml_exception
    {
        if( m_wds_xml_doc == null)
            throw new wds_xml_exception ("m_wds_xml_doc is null in wds_xml_query");

        m_wds_xml_doc.transform( a_xlt_file, w);
    }

    //==========================================================================
    // memthods
    //==========================================================================

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private Document     m_doc         = null;
    private wds_xml_doc  m_wds_xml_doc = null;
}
