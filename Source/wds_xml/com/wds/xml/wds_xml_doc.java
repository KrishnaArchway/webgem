package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import org.apache.log4j.Logger;
import com.wds.utils.*;

import java.io.ByteArrayInputStream;
import java.io.StringReader;
import java.io.Reader;
import java.io.Writer;
import java.io.IOException;
import java.io.Writer;

import java.util.Vector;

import BlowfishJ.BinConverter;

import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilder;
import org.w3c.dom.*;

import org.xml.sax.SAXException;
import org.apache.xml.serialize.OutputFormat;
import org.apache.xml.serialize.XMLSerializer;
import java.io.StringWriter;
import java.io.IOException;
import javax.xml.parsers.ParserConfigurationException;

import javax.xml.transform.TransformerFactory;
import javax.xml.transform.Transformer;
import javax.xml.transform.stream.StreamSource;
import javax.xml.transform.stream.StreamResult;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;


/**
 * This class will wrap the org.w3g.com Node interface implementation
 * that we are using from Xerces for an XML node class.
 */
public class wds_xml_doc extends wds_logging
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
     * Initialize the logger.
     */
    public wds_xml_doc()
    throws ParserConfigurationException
    {
        super( "com.wds.xml.wds_xml_doc (1)");
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_doc = l_docb.newDocument();
    }

    public wds_xml_doc( wds_xml_doc a_doc)
    throws ParserConfigurationException
    , SAXException
    , IOException
    {
        super( "com.wds.xml.wds_xml_doc (1)");
        wds_dateobj l_now = new wds_dateobj ();

        //DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        //DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        //m_doc = l_docb.newDocument();
        //m_doc.appendChild( a_doc.cloneNode( true));

        ByteArrayInputStream l_bais = new ByteArrayInputStream (a_doc.getString().getBytes());
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_log.debug( "wds_xml_doc: document recreation time: " + l_now.milliseconds());
        m_doc = l_docb.parse( l_bais);
    }
    
    public Node appendChild( wds_xml_element a_elem)
    { return m_doc.appendChild( a_elem.getElement()); }

    public Node appendChild( Node a_newChild)
    { return m_doc.appendChild( a_newChild); }

    public wds_xml_doc( String a_uri)
    throws ParserConfigurationException
    , SAXException
    , IOException
    , java.lang.IllegalArgumentException
    {
        super( "com.wds.xml.wds_xml_doc (1a)");
        m_log.debug( "wds_xml_doc::wds_xml_doc: a_url: " + a_uri);
        wds_dateobj l_now = new wds_dateobj ();

        m_log.debug( "wds_xml_doc::wds_xml_doc: cp1 ");
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        m_log.debug( "wds_xml_doc::wds_xml_doc: cp2 ");
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_log.debug( "wds_xml_doc::wds_xml_doc: cp3 ");
        m_doc = l_docb.parse( a_uri);
        m_log.debug( "wds_xml_doc: document parsing time: " + l_now.milliseconds());
    }

    public wds_xml_doc( Document a_doc)
    {
        super( "com.wds.xml.wds_xml_doc (2)");
        m_doc = a_doc;
    }

    public wds_xml_doc( wds_stream a_str)
    throws ParserConfigurationException
    , SAXException
    , IOException
    {
        super( "com.wds.xml.wds_xml_doc (3)");
        ByteArrayInputStream   l_bais = new ByteArrayInputStream (a_str.str().getBytes());
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_doc = l_docb.parse( l_bais);
    }

    public wds_xml_doc( ByteArrayInputStream a_bais)
    throws ParserConfigurationException
    , SAXException
    , IOException
    {
        super( "com.wds.xml.wds_xml_doc (4)");
        DocumentBuilderFactory l_dbf  = org.apache.xerces.jaxp.DocumentBuilderFactoryImpl.newInstance();
        DocumentBuilder        l_docb = l_dbf.newDocumentBuilder();
        m_doc = l_docb.parse( a_bais);
    }

    //==========================================================================
    // methods
    //==========================================================================
    public Node cloneNode( boolean a_deep)
    { return m_doc.cloneNode( a_deep); }

    public Node importNode( Node a_node, boolean a_deep)
    { return m_doc.importNode( a_node, a_deep); }

    public void transform( String a_xlt_file, Writer w)
    throws IOException
    , TransformerConfigurationException
    , TransformerException
    , ParserConfigurationException
    {
        StringReader l_sr = new StringReader( getString());
        StreamSource l_doc_stream = new StreamSource( l_sr);

        TransformerFactory l_tfact = TransformerFactory.newInstance();
        // creating a net transformer, xsltTransformer, from the factory
        // and using xsl stylesheet that we passed into the servlet.
        javax.xml.transform.Transformer l_transf = l_tfact.newTransformer (new StreamSource(a_xlt_file));

        // using the xsltTransformer to take the input XML file
        // and transform it and return it to the browser.
        l_transf.transform  (l_doc_stream, new StreamResult( w));
    }

    public String getString()
    throws ParserConfigurationException
    , IOException
    {
        OutputFormat l_of = new OutputFormat (m_doc);
        StringWriter l_sw = new StringWriter();
        XMLSerializer l_xmls = new XMLSerializer( l_sw, l_of);
        l_xmls.serialize( m_doc);
        return l_sw.toString();
    }

    public Element createElement( String a_name)
    { return m_doc.createElement( a_name); }

    public Text createTextNode( String a_name)
    { return m_doc.createTextNode( a_name); }

    public CDATASection createCDATASection( String a_name)
    { return m_doc.createCDATASection( a_name); }

    public Document getDocument()
    { return m_doc; }
    
    public Element getDocumentElement()
    {
        return m_doc.getDocumentElement();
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

    public wds_stream dump( wds_stream a_out)
    throws wds_stream_exception
    { return dump( a_out, ""); }
    
    public wds_stream dump( wds_stream a_out, String a_title)
    throws wds_stream_exception
    {
        a_out.println( "<h4>Document: " + a_title + "</h4>");
        try
        {
            htmlXmlOut( a_out);
        }
        catch( Exception e)
        {
            throw new wds_stream_exception( e.getMessage());
        }
        return a_out;
    }

    public static wds_xml_doc bindQueries( Vector l_queries, Vector l_tag_names)
    throws wds_matrix_exception
    , wds_stream_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    {
        return bindQueries( l_queries, l_tag_names, "composite_matrix");
    }

    public static wds_xml_doc bindQueries( Vector l_queries, Vector l_tag_names, String l_mainNodeName)
    throws wds_matrix_exception
    , wds_stream_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    {
        //debug( "wds_xml_doc::bindQueries");
        if(    (l_queries.size() == 0)
            || (l_tag_names.size() == 0))
            throw new wds_matrix_exception( "** UNEXPECTED: In wds_xml_doc::bindQueries, both Vectors must not be zero length");

        if( l_queries.size() != l_tag_names.size())
            throw new wds_matrix_exception( "** UNEXPECTED: In wds_xml_doc::bindQueries, both Vectors must be the same length");

        //=====================================================================
        // Create a new XML document.  Make the root node "composite_matrix"
        //=====================================================================
        //debug( "wds_xml_doc::bindQueries: create composite document");
        wds_sstream l_doc_str = new wds_sstream ();
        l_doc_str.println( "<?xml version=\"1.0\" encoding=\"UTF-8\"?><" + l_mainNodeName + "/>");
        wds_xml_doc l_composite = new wds_xml_doc( l_doc_str);
        Element l_new_root = l_composite.getDocumentElement();
        
        for( int i = 0; i < l_queries.size(); ++i)
        {
            //debug( "wds_xml_doc::bindQueries: processing query " + i);
            wds_xml_query l_xml_query = new wds_xml_query ((wds_query)l_queries.get( i));
            
            Element l_matrix_element = l_composite.createElement( (String)l_tag_names.get( i));
            Element l_query = (Element)l_composite.importNode( (Node)l_xml_query.getDocumentElement(), true);
            l_matrix_element.appendChild( l_query);
            l_new_root.appendChild( l_matrix_element);
        }
        
        return l_composite;
    }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    public Document  m_doc;
}
