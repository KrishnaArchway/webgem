package com.wds.xml;

import org.w3c.dom.*;

public class wds_xml_element extends wds_xml_node
{
	public wds_xml_element( Element a_element)
	{
		super( a_element);
		m_element = a_element;
	}
    
    public void setAttribute( String a_name, String a_value)
    {
        m_element.setAttribute( a_name, a_value);
    }

    public Node appendChild( wds_xml_element a_elem)
    { return m_element.appendChild( (Node)a_elem.getElement()); }
    
    public Node appendChild( Element a_elem)
    { return m_element.appendChild( (Node)a_elem); }
    
    public void changeTextContent( String a_newContent)
    throws wds_xml_exception
    {
        try
        {
            NodeList l_list = m_element.getChildNodes();
            if( l_list.getLength() != 1)
                throw new wds_xml_exception ("** UNEXPECTED: wds_xml_element::changeTextContent( \"" + a_newContent + "\"): is called on a node that does not have one child node.");
            Text l_text = (Text)l_list.item( 0);
            l_text.setNodeValue( a_newContent);
            //m_element.replaceChild( l_text)
            //l_text.replaceWholeText( a_newContent);
        }
        catch( Exception e)
        {
            throw new wds_xml_exception ("** UNEXPECTED: wds_xml_element::changeTextContent( \"" + a_newContent + "\"): " + e.getMessage());
        }
    }

	public wds_xml_element( wds_xml_node a_wds_xml_node)
	{
		super( a_wds_xml_node);
		m_element = (Element)a_wds_xml_node.getNode();
	}

	public wds_xml_element( Node a_node)
	{
		super( a_node);
		m_element = (Element)a_node;
	}

    public String getAttribute( String a_name)
    {
    	return this.m_element.getAttribute( a_name);
    }

    public boolean hasChldren()
	{
		return m_element.hasChildNodes();
	}
    
    public Element getElement()
    { return m_element; }
	
	private Element m_element;
}
