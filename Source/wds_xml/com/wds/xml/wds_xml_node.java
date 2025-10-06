package com.wds.xml;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_logging;
import com.wds.utils.wds_stream;
import com.wds.utils.wds_sstream;
import com.wds.utils.wds_stream_exception;

import BlowfishJ.BinConverter;

import java.io.Writer;

import java.util.Vector;

import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.transform.TransformerConfigurationException;
import javax.xml.transform.TransformerException;

import org.w3c.dom.*;

/**
 * This class will wrap the org.w3g.com Node interface implementation
 * that we are using from Xerces for an XML node class.
 */
public class wds_xml_node extends wds_logging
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
    public wds_xml_node( Node a_node)
    {
        super( "com.wds.xml.wds_xml_node");
        m_node = a_node;
    }
    
    public wds_xml_node( wds_xml_node a_node)
    {
        super( "com.wds.xml.wds_xml_node");
        m_node = a_node.m_node;
    }

    public Node getNode()
    { return m_node; }

    public NodeList getChildNodes()
    { return m_node.getChildNodes(); }
    
    public Node appendChild( wds_xml_node a_node)
    { return m_node.appendChild( a_node.getNode()); }
    
    public Node appendChild( Node a_node)
    { return m_node.appendChild( a_node); }
    
	public Vector getChildNodesVector()
	{
		m_log.debug( "wds_xml_nod::getChildNodes: For: " + m_node.getNodeName());
		NodeList l_items = m_node.getChildNodes();
		Vector l_vec = new Vector ();
		m_log.debug( "wds_xml_nod::getChildNodes: Num: " + l_items.getLength());
		for( int i = 0; i < l_items.getLength(); ++i)
		{
			Node l_node = l_items.item( i);
			m_log.debug( "wds_xml_nod::getChildNodes: Num: " + i + " Val: " + l_node.getNodeName() + " Type: " + l_node.getNodeType());
			l_vec.add( new wds_xml_node(l_node));
		}
		
		return l_vec;
	}

	public Vector getChildElementsVector()
	{
		m_log.debug( "wds_xml_nod::getChildElements: For: " + m_node.getNodeName());
		NodeList l_items = m_node.getChildNodes();
		Vector l_vec = new Vector ();
		m_log.debug( "wds_xml_nod::getChildElements: Num: " + l_items.getLength());
		for( int i = 0; i < l_items.getLength(); ++i)
		{
			Node l_node = l_items.item( i);
			if( l_node.getNodeType() == Node.ELEMENT_NODE)
			{
				m_log.debug( "wds_xml_nod::getChildElements: Num: " + i + " Val: " + l_node.getNodeName());
				l_vec.add( new wds_xml_element(new wds_xml_node( l_node)));
			}
		}
		
		return l_vec;
	}

    public void removeChildren()
    throws DOMException
    {
        NodeList l_children = m_node.getChildNodes();
        for( int i = l_children.getLength() - 1; i >= 0; --i)
        {
            Node l_child = l_children.item( i);
            m_node.removeChild( l_child);
        }
    }

    //==========================================================================
    // methods
    //==========================================================================
    public String getStringType()
    {
        if( m_strType == null)
        {
            switch( m_node.getNodeType())
            {
                case ( Node.ATTRIBUTE_NODE ) :               m_strType = "ATTRIBUTE_NODE";                  break;
                case ( Node.CDATA_SECTION_NODE ) :           m_strType = "CDATA_SECTION_NODE";              break;
                case ( Node.COMMENT_NODE ) :                 m_strType = "COMMENT_NODE";                    break;
                case ( Node.DOCUMENT_FRAGMENT_NODE ) :       m_strType = "DOCUMENT_FRAGMENT_NODE";          break;
                case ( Node.DOCUMENT_NODE ) :                m_strType = "DOCUMENT_NODE";                   break;
                case ( Node.DOCUMENT_TYPE_NODE ) :           m_strType = "DOCUMENT_TYPE_NODE";              break;
                case ( Node.ELEMENT_NODE ) :                 m_strType = "ELEMENT_NODE";                    break;
                case ( Node.ENTITY_NODE ) :                  m_strType = "ENTITY_NODE";                     break;
                case ( Node.ENTITY_REFERENCE_NODE ) :        m_strType = "ENTITY_REFERENCE_NODE";           break;
                case ( Node.NOTATION_NODE ) :                m_strType = "NOTATION_NODE";                   break;
                case ( Node.PROCESSING_INSTRUCTION_NODE ) :  m_strType = "PROCESSING_INSTRUCTION_NODE";     break;
                case ( Node.TEXT_NODE ) :                    m_strType = "TEXT_NODE";                       break;
                default: m_strType = "[UNRECOGNIZED NODE TYPE]";
            }

            //short l_sType= m_node.getNodeType();
            //m_strType = "[UNRECOGNIZED NODE TYPE]";
            //if( l_sType == m_node.ATTRIBUTE_NODE )
            //    m_strType = "ATTRIBUTE_NODE";
            //else if( l_sType == m_node.CDATA_SECTION_NODE )
            //    m_strType = "CDATA_SECTION_NODE";
            //else if( l_sType == m_node.COMMENT_NODE )
            //    m_strType = "COMMENT_NODE";
            //else if( l_sType == m_node.DOCUMENT_FRAGMENT_NODE )
            //    m_strType = "DOCUMENT_FRAGMENT_NODE";
            //else if( l_sType == m_node.DOCUMENT_NODE )
            //    m_strType = "DOCUMENT_NODE";
            //else if( l_sType == m_node.DOCUMENT_TYPE_NODE )
            //    m_strType = "DOCUMENT_TYPE_NODE";
            //else if( l_sType == m_node.ELEMENT_NODE )
            //    m_strType = "ELEMENT_NODE";
            //else if( l_sType == m_node.ENTITY_NODE )
            //    m_strType = "ENTITY_NODE";
            //else if( l_sType == m_node.ENTITY_REFERENCE_NODE )
            //    m_strType = "ENTITY_REFERENCE_NODE";
            //else if( l_sType == m_node.NOTATION_NODE )
            //    m_strType = "NOTATION_NODE";
            //else if( l_sType == m_node.PROCESSING_INSTRUCTION_NODE )
            //    m_strType = "PROCESSING_INSTRUCTION_NODE";
            //else if( l_sType == m_node.TEXT_NODE )
            //    m_strType = "TEXT_NODE";
        }
        return m_strType;
    }

    //public wds_stream dump()
    //throws wds_stream_exception
    //{
    //    wds_sstream l_wos = new wds_sstream();
    //    return dump( l_wos);
    //}

    public wds_stream dump( wds_stream a_out, int a_level)
    throws wds_stream_exception
    {
        a_out.println( "<table border=\"1\" cellpadding=\"0\">");
        a_out.println( "<tr><th colspan=\"2\">Level " + a_level + "</th></tr>");
        a_out.println( "<tr><th>getNodeType</th><td>" + getStringType() + "</td></tr>");
        a_out.println( "<tr><th>getNodeName</th><td>" + (m_node.getNodeName() == null ? "NULL" : m_node.getNodeName()) + "</td></tr>");
        String l_value = m_node.getNodeValue();
        a_out.println( "<tr><th>getNodeValue</th><td>" + (l_value == null ? "NULL" : BinConverter.bytesToBinHex( l_value.getBytes())) + "</td></tr>");
        a_out.println( "<tr><th>getNodeValue</th><td>" + (l_value == null ? "NULL" : l_value) + "</td></tr>");
        a_out.println( "</table>");
        return a_out;
    }

    public boolean isWhitespace()
    { return isWhitespace( m_node.getNodeValue()); }

    public boolean isNotWhitespace()
    { return ! isWhitespace( m_node.getNodeValue()); }

    public static boolean isWhitespace( String l_str)
    {
        if( l_str == null)
            return false; // This is empty... Not whitespace!
        byte[] l_data = l_str.getBytes();
        for( int i = 0; i < l_str.length(); i++)
            if(    (l_data[ i] != ' ')
                && (l_data[ i] != '\t')
                && (l_data[ i] != '\r')
                && (l_data[ i] != '\n'))
                return false;
        return true;
    }

    //public Node getNode()
    //{ return m_node; }

    //==========================================================================
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    // private  private  private  private  private  private  private  private  p
    //==========================================================================

    //==========================================================================
    // member data
    //==========================================================================
    private Node   m_node;
    private String m_strType = null;
}
