package com.wds.xml;


import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.sql.SQLException;
import java.util.Enumeration;
import java.util.Hashtable;
import java.util.Iterator;
import java.util.List;
import java.util.TreeMap;
import java.util.Vector;

import javax.servlet.http.HttpServletRequest;
import javax.xml.parsers.ParserConfigurationException;

import oracle.sql.CLOB;

import org.apache.commons.fileupload.DiskFileUpload;
import org.apache.commons.fileupload.FileItem;
import org.apache.commons.fileupload.FileUpload;
import org.apache.commons.fileupload.FileUploadException;
import org.xml.sax.SAXException;

import com.wds.html.wds_form;
import com.wds.html.wds_form_exception;
import com.wds.html.wds_html_page;
import com.wds.utils.wds_dateobj;
import com.wds.utils.wds_mail;
import com.wds.utils.wds_mail_exception;
import com.wds.utils.wds_oracle_sql;
import com.wds.utils.wds_properties_exception;
import com.wds.utils.wds_query;
import com.wds.utils.wds_sstream;
import com.wds.utils.wds_stream;
import com.wds.utils.wds_stream_exception;
import com.wds.utils.wds_utils;

public class wds_xml_vect_page
extends wds_xml_page
{
    public wds_xml_vect_page( javax.servlet.http.HttpSession          a_session
                            , javax.servlet.http.HttpServletRequest   a_request
                            , wds_stream                              a_out
                            , String                                  a_title)
    throws wds_stream_exception
    , ParserConfigurationException
    , SAXException
    , IOException
    , wds_xml_session_exception
    , wds_xml_exception
    , wds_properties_exception
    , SQLException
    {
        super( a_session
             , a_request
             , a_out
             , a_title);
    }

    public Vector newEmptyVector( Vector a_vect)
    {
        m_log.debug( "wds_xml_vect_page::newEmptyVector( \"" + a_vect.size() + "\") enter");
        Vector l_new_vect = new Vector ();
        String l_blank_str = "";
        for( int i = 0; i < a_vect.size(); ++i)
            l_new_vect.add( l_blank_str);
        return l_new_vect;
    }

    public Enumeration getParameterEnum()
    {
        Enumeration l_enum = ( m_nameValues == null
                             ? m_request.getParameterNames()
                             : m_nameValues.keys()
                             );
        return l_enum;
    }

    /**
     * This is used to get the KEYS of the elements whose names begin with
     * <a_key>KEY.  It will then make an array (Vector) of the values whos
     * boxes are checked.
     */
    public Vector getCBKeyArray( String a_key)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getCBKeyArray( \"" + a_key + "\") enter");
        String      l_key  = a_key.toUpperCase();
        Vector      l_vect = new Vector ();
        Enumeration l_enum = ( m_nameValues == null
                             ? m_request.getParameterNames()
                             : m_nameValues.keys()
                             );

        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            if(    (l_arg_name.length() > l_key.length())
                && (l_arg_name.substring( 0, l_key.length()).equals( l_key))
              )
            {
                if( getParameterString( l_arg_name).equals( "Y"))
                {
                    String l_key_value = l_arg_name.substring( l_key.length(), l_arg_name.length());
                    m_log.debug( "wds_xml_vect_page::getCBKeyArray: val[ " + l_vect.size() + "]: " + l_arg_name + " => " + l_key_value);
                    l_vect.add( l_key_value);
                }
            }
        }

        return l_vect;
    }

    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\") enter");
        return getParameterArray( a_key, "", "");
    }

    /**
     * This class will take a getParameterString and do a regular expression
     * split on it, and return the results in a Vector.
     */
    public Vector getParameterREArray( String a_name, String l_regExp)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterREArray( \"" + a_name + "\", \"" + l_regExp + "\") enter");
        return wds_utils.regExpSplit( getParameterString( a_name), l_regExp);
    }

    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key, String l_null_def)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\", \"" + l_null_def + "\") enter");
        return getParameterArray( a_key, l_null_def, "");
    }

    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getParameterArray( String a_key, String l_null_def, String l_null_rep)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterArray( \"" + a_key + "\", \"" + l_null_def + "\", \"" + l_null_rep + "\") enter");
        String      l_key = a_key.toUpperCase();
        Vector      l_vect = new Vector ();

        // First, we need to sort the keyed values...
        TreeMap     l_TreeMap = new TreeMap ();
        Enumeration l_enum    = ( m_nameValues == null
                                ? m_request.getParameterNames()
                                : m_nameValues.keys()
                                );
        while( l_enum.hasMoreElements())
        {
            String l_arg_name = (String)l_enum.nextElement();
            if(    (l_arg_name.length() > l_key.length())
                && (l_arg_name.substring( 0, l_key.length()).equals( l_key))
              )
            {
                String l_str_arg_int = l_arg_name.substring( l_key.length(), l_arg_name.length());
                // This is necessary so the text will sort correctly when added
                // to the TreeMap container.
                l_str_arg_int = leadingZerosStr( l_str_arg_int, 6);
                l_TreeMap.put( (Object)l_str_arg_int, (Object)getParameterString( l_arg_name));
            }
        }

        Iterator l_i = l_TreeMap.keySet().iterator();
        int l_iCount = 0;
        while( l_i.hasNext())
        {
            String l_idx = (String)l_i.next();
            String l_arg_val = (String)l_TreeMap.get( l_idx);
            if( l_arg_val.equals( l_null_def)) // This is intentionally a 'Do Nothing' for
                l_arg_val = l_null_rep;        //   the l_arg_val if it is a blank string.
            m_log.debug( "wds_xml_vect_page::getParameterArray: val[ " + (l_iCount++) + "]: " + l_idx + " => " + l_arg_val);
            l_vect.add( (Object)l_arg_val);
        }

        return l_vect;
    }

    /**
     * Return empty string if there is no varaible existing
     */
    public String getParameterStringNullable( String a_parm)
    throws wds_xml_session_parm_exception
    {
        if( !parameterExists( a_parm))
        {
            m_log.debug( "wds_xml_vect_page::getParameterStringNullable: return empty string.");
            return "";
        }
        m_log.debug( "wds_xml_vect_page::getParameterString: return: " + getParameterString( a_parm) + ".");
        return getParameterString( a_parm);
    }

    /**
     * We are derriving from the wds_xml_page's version so we can
     * go to the m_nameValues Hashtable instead if we have to.
     */
    public String getParameterString( String a_parm)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterString( \"" + a_parm + "\") enter");
        if( m_nameValues != null)
        {
            if( !m_nameValues.containsKey( a_parm))
                throw new wds_xml_session_parm_exception( "parameter '" + a_parm + "' was not defined in m_nameValues hashtable.  Bad call to wds_xml_vect_page::getParameterString");
            return (String)m_nameValues.get( a_parm);
        }

        m_log.debug("wds_xml_vect_page::getParameterString: begin with a_parm: " + a_parm + ".");
        if( m_request.getParameter( a_parm) == null)
            throw new wds_xml_session_parm_exception( "parameter '" + a_parm + "' was not defined.  Bad call to wds_xml_vect_page::getParameterString");
        m_log.debug( "wds_xml_vect_page::getParameterString: return: " + m_request.getParameter( a_parm) + ".");
        return m_request.getParameter( a_parm);
    }

    public boolean getParameterExists( String a_parm)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getParameterExists \"" + a_parm + "\") enter");
        if( m_nameValues != null)
        {
            if( m_nameValues.containsKey( a_parm))
                return true;
        }
        return false;
    }

    /**
     * This will initialize a page variable as follows:
     *
     * 1) A refreshed page
     * 2) A query column (if one exists)
     */
    public String getPageString( String a_parm, wds_query a_query, String a_default)
    throws wds_xml_session_parm_exception
    {
        if( parameterExists( "self"))
            return getParameterString( a_parm);
        else if( a_query.col_exists( a_parm))
            return a_query.col( 0, a_parm).getString();

        return "";
    }

    public String getParameterButton( String a_parm)
    throws wds_xml_session_parm_exception
    {
        String l_button = getParameterString( a_parm);
        if( l_button.equals( "save_exit"))
            l_button = "save";
        return l_button;
    }

    public static void process_error( wds_stream l_out, int l_iSQLCode, String l_SQLMsg)
    throws wds_stream_exception
    {
        process_error( l_out, l_iSQLCode, l_SQLMsg, "Back", "javascript:history.go( -1)");
    }

    public static void process_error( wds_stream l_out, int l_iSQLCode, String l_SQLMsg, String l_buttonText, String l_buttonJS)
    throws wds_stream_exception
    {
        if( l_iSQLCode == 0)
             return;

        format_message( l_out, l_iSQLCode, l_SQLMsg, "known-exception-text");
        l_out.println( "<input class=\"form-button\" type=\"button\" value=\"" + l_buttonText + "\" onClick=\"" + l_buttonJS + "\"/>&nbsp;&nbsp;");
    }

    public static void format_message( wds_stream l_out, int l_iSQLCode, String l_SQLMsg, String a_class)
    throws wds_stream_exception
    {

        if(l_SQLMsg != null && l_SQLMsg.trim().length() > 0)
        {
            l_out.println( "<div class=\"" + a_class + "\">");
            if(l_SQLMsg.indexOf( "|") != -1)
            {
               Vector l_messages = wds_utils.split( l_SQLMsg, "|");
               l_out.println( "<ul>");
               l_out.println( "<li>" + wds_utils.join( l_messages, "</li><li>") + "</li>");
               l_out.println( "</ul>");
            }
            else
               l_out.println( l_SQLMsg);
            l_out.println( "</div>");
       }

    }

    /**
     * This function will potentially split two integers in a string
     * that are separated with an underscore '_' character.
     */
    public static String leadingZerosStr( String a_data, int a_size)
    {
        int l_iPosition = 0;
        if( (l_iPosition = a_data.indexOf( "_")) != -1)
            return leadingZeros( a_data.substring( 0, l_iPosition), a_size)
                 + "_"
                 + leadingZeros( a_data.substring( l_iPosition + 1, a_data.length()), a_size);

        return leadingZeros( a_data, a_size);
    }

    /**
     * This function will add leading zeros to a string to make the string
     * a_size in width.  It will not do anything if the a_data.length() is
     * greater then the size specified.  It will only append up to the number
     * of zeros in l_zero defined in the function.
     */
    public static String leadingZeros( String a_data, int a_size)
    {
        if(    (a_data.length() == a_size)
            || (a_data.length() > a_size))
            return a_data;

        if( a_size - a_data.length() > m_zeros.length())
            return m_zeros + a_data;

        return m_zeros.substring( 0, a_size - a_data.length()) + a_data;
    }

    /**
     * This class will filter through the HttpServletRequest object looking
     * form form variables that start with a_key.  This indicate a
     * group or vector of form elements.
     */
    public Vector getSplitArray( String a_data)
    throws wds_xml_session_parm_exception
    {
        m_log.debug( "wds_xml_vect_page::getSplitArray( \"" + a_data + "\") enter");
        Vector l_vect = wds_utils.split( getParameterString( a_data), "|");
        return l_vect;
    }

    public void dump( wds_stream l_out)
    throws wds_stream_exception
    {
        if( m_nameValues != null)
        {
            l_out.println( "<h4>wds_xml_vect_page: Using Multiform Hash</h4>");
            wds_utils.dumpHashHtml( m_nameValues, l_out, "Request Object");
        }
        else
        {
            l_out.println( "<h4>wds_xml_vect_page: Using Request Object</h4>");
            wds_html_page.printParameters( m_session, m_request, l_out);
        }
        super.dump( l_out);
    }

    public Hashtable  getFilePaths()
    { return m_filePaths; }

    
    public String saveClobToFile(String fileName, String filePath,CLOB oClob) throws IOException, FileNotFoundException, FileUploadException, Exception, wds_form_exception, wds_mail_exception 
	{
		m_log.debug("wds_xml_vect_page::saveClobToFile() enter");
		
		wds_dateobj l_dateobj = new wds_dateobj();
		String l_file_name = fileName;
        Vector l_vec = wds_utils.split( l_file_name, ".");
        String l_fn = (String)l_vec.get(0);
        String l_ext  = wds_utils.rightMost( l_file_name, ".").toLowerCase();
        
        l_file_name = l_fn+"_"+l_dateobj.milliseconds()+ '.' + l_ext;
        
		String desFile = filePath+ File.separator + l_file_name;
		
		
		InputStream  clobInputStream  = null;
		byte[] textBuffer;
		int    chunkSize;
	    int    bytesRead = 0;
		try 
		{

			File outputTextFile2 = new File(desFile);
	        FileOutputStream    outputFileOutputStream = new FileOutputStream(outputTextFile2);
	        clobInputStream = oClob.getAsciiStream();
			chunkSize = oClob.getChunkSize();
	        textBuffer = new byte[chunkSize];
			 
			while ((bytesRead = clobInputStream.read(textBuffer)) != -1) 
			{
				outputFileOutputStream.write(textBuffer, 0, bytesRead);
			}

			outputFileOutputStream.close();
			clobInputStream.close();

		} 
		catch (Exception ex) 
		{
			ex.printStackTrace();
		} finally 
		{
			
		}
		return l_file_name;
	}
    
    
	public Hashtable getUploadedFileData(HttpServletRequest a_request, String a_valid_extensions) throws IOException, FileNotFoundException, FileUploadException, Exception, wds_form_exception, wds_mail_exception 
	{
		m_log.debug("wds_xml_vect_page::getUploadedFileData() enter");
		
		m_nameValues = new Hashtable();
		m_filePaths = new Hashtable();
		
		ByteArrayInputStream ius = null;
		FileInputStream fin = null;

		try 
		{

			m_log.debug("================================1");
			wds_dateobj l_dateobj = new wds_dateobj();
			
			FileUpload l_FileUpload = new FileUpload();		
			
			boolean l_isMultipart = l_FileUpload.isMultipartContent(a_request);			
						
			DiskFileUpload l_upload = new DiskFileUpload();
			
			List l_items = l_upload.parseRequest(a_request);
			Iterator l_iter = l_items.iterator();
			
			while (l_iter.hasNext()) 
			{
				FileItem l_item 	= 	(FileItem) l_iter.next();
				String l_name 		= 	l_item.getFieldName();
				String l_value 		= 	"";
				
				if (l_item.isFormField()) 
				{
					m_log.debug("wds_scml_vect_page::getUploadedFileData: its a field:" + l_name);
					l_value = l_item.getString();

				} 
				else if (l_item.getName().length() > 0) 
				{					
					m_log.debug("wds_scml_vect_page::getUploadedFileData: its a file: " + l_item.getName());
				
					byte conetnt[] = l_item.get();					 
					String fileData = new String(conetnt);
					
					String l_file_name 	= 	l_item.getName();					
	                l_value = l_file_name;
	                	                
					m_nameValues.put("FILE_DATA", fileData);
					
					if (!wds_mail.isInMimeTypeList(l_file_name, a_valid_extensions))
						throw new wds_form_exception("The file " + l_file_name + " does not have a valid extension.  It must be either " + wds_mail.enumeratedPrintableMimeTypeList(a_valid_extensions)	+ ".");
				}
				m_nameValues.put(l_name, l_value);
			}

		} 
		catch (Exception ex) 
		{
			ex.printStackTrace();
		} finally 
		{
			
		}

		return m_nameValues;

	}
    
    
    
    public Hashtable saveFiles( HttpServletRequest a_request
                              , String             a_upload_dir
                              , String             a_valid_extensions)
    throws IOException
    , FileNotFoundException
    , FileUploadException
    , Exception
    , wds_form_exception
    , wds_mail_exception
    {
        m_log.debug( "wds_xml_vect_page::saveFiles() enter");
        m_nameValues = new Hashtable();
        m_filePaths  = new Hashtable();
        wds_dateobj l_dateobj = new wds_dateobj();
        FileUpload l_FileUpload = new FileUpload();
        boolean l_isMultipart   = l_FileUpload.isMultipartContent( a_request);
        
        //=====================================================================
        // Create a new file upload handler
        //=====================================================================
        m_log.debug( "wds_scml_vect_page::saveFiles: s,l_isMultipart: " + l_isMultipart);
        DiskFileUpload l_upload = new DiskFileUpload();
        //=====================================================================
        // Parse the request
        //=====================================================================
        List l_items = l_upload.parseRequest( a_request); // give u the list of items in the form
        Iterator l_iter = l_items.iterator();
        while( l_iter.hasNext())
        {
            FileItem l_item = (FileItem)l_iter.next();            
            String l_name = l_item.getFieldName();
            String l_value = "";
            if (l_item.isFormField())
            {
                m_log.debug( "wds_scml_vect_page::saveFiles: its a field:"+ l_name);//it is a simple field
                l_value = l_item.getString();
            }
            else if (l_item.getName().length() > 0)
            {
                m_log.debug( "wds_scml_vect_page::saveFiles: its a file: " + l_item.getName());
               
                //=============================================================
                // Make the server side file name
                //=============================================================
                String l_file_name = l_item.getName();
                Vector l_vec = wds_utils.split( l_file_name, ".");
                String l_fn = (String)l_vec.get(0);
                String l_ext  = wds_utils.rightMost( l_file_name, ".").toLowerCase();
                l_file_name = l_fn + '.' + l_ext;
                
                
                int l_iPosition = 0;
                if( (l_iPosition = l_file_name.indexOf( "\\")) != -1)
                    l_file_name = wds_utils.rightMost( l_file_name, "\\");
                
                if( (l_iPosition = l_file_name.indexOf( "/")) != -1)
                    l_file_name = wds_utils.rightMost( l_file_name, "/");
                //l_file_name = "" + l_dateobj.milliseconds() + "_" + l_file_name;
                m_log.debug( "wds_scml_vect_page::saveFiles: final filename: " + l_file_name);

                //=============================================================
                // The final destination path of the file.
                //=============================================================
               
				
				String l_destPath = a_upload_dir
                                  + File.separator
                                  + l_file_name
                                  ;
                
				m_log.debug( "wds_scml_vect_page::saveFiles: l_destPath: " + l_destPath);
                //m_log.debug( "wds_scml_vect_page::saveFiles: getReadPath: " + getServletContext().getRealPath( "/"));// this will give u the path upto ROOT folder..if u want to put inside ur own forlder u can give the location inside the quotes

                //=============================================================
                // Write the file to disk
                //=============================================================
                File l_tosave = new File( l_destPath);

                try { l_item.write( l_tosave); }
                catch ( Exception e ) { throw new wds_form_exception( "The destination path is not valid."); }

                m_log.debug( "wds_scml_vect_page::saveFiles: file saved!");

                l_value = l_file_name;
                
                m_filePaths.put( l_value, l_destPath);
                if( !wds_mail.isInMimeTypeList( l_file_name, a_valid_extensions))
                    throw new wds_form_exception( "The file "
                                                + l_file_name
                                                + " does not have a valid extension.  It must be either "
                                                + wds_mail.enumeratedPrintableMimeTypeList( a_valid_extensions)
                                                + ".");
            }

            m_nameValues.put( l_name, l_value);
        }

        return m_nameValues;
    }

	public static void copyFile(File source, File dest) throws IOException 
	{
		
		if(source.exists())
		{
			if(!dest.exists()) {
				dest.createNewFile();
			}
			
			InputStream in = null;
			OutputStream out = null;
			try {
				in =  new FileInputStream(source);
				out = new FileOutputStream(dest);

				// Transfer bytes from in to out
				byte[] buf = new byte[1024];
				int len;
				while ((len = in.read(buf)) > 0) {
					out.write(buf, 0, len);
				}
			}catch(Exception e){
				m_log.error(e);
			}
			finally {
				in.close();
				out.close();
			}
		}
	}


    public void moveFilesAndRename( wds_oracle_sql a_exec
                                  , String         l_SQLMsg
                                  , String         l_mode
                                  , wds_stream     l_out)
    throws wds_stream_exception
    , wds_properties_exception
    , SQLException
    , wds_mail_exception
    , IOException
    {
    	if( isDebug()) l_out.println( "<p>mode: " + l_mode+"</p>");
        moveFilesAndRename( a_exec
                          , l_SQLMsg
                          , l_mode
                          , l_out
                          , "ASNI"); // This was first imlemented for ASN_IMAGES table only.
    }

    public void moveFilesAndRename( wds_oracle_sql a_exec
                                  , String         l_SQLMsg
                                  , String         l_mode
                                  , wds_stream     l_out
                                  , String         l_email_type_code)
    throws wds_stream_exception
    , wds_properties_exception
    , SQLException
    , wds_mail_exception
    , IOException
    {
    	if( isDebug()) l_out.println( "<p>mode: " + l_mode.equals( "edit") + "</p>");
        if( l_mode.equals( "edit")? l_SQLMsg != null : getFilePaths().size() > 0)
        {
            Vector l_ids = wds_utils.split( l_SQLMsg, "|");
            boolean l_bapp = false;
            if( l_mode.equals( "edit")? l_SQLMsg != null : l_ids.size() == getFilePaths().size())
            {
                for( int i = 0; i < l_ids.size(); ++i)
                {
                	String l_str = "";
                    //String l_fileName = a_exec.selectValueString( "select image_name "
                    //                                            + "from " + (l_mode.equals( "edit") ? "images" : "asn_images") + " "
                    //                                            + "where " + (l_mode.equals( "edit") ? "image_id" : "asn_image_id") + "=" + (String)l_ids.get( i));
                    if (l_mode.equals( "edit"))
						l_str = "select asn_image_id||substr(image_name,instr(image_name,'.')) as image_name "
							  + "from asn_images "
							  + "where asn_image_id = frmASNMainPage.get_asn_image_id("+ (String)l_ids.get( i) +")";

					else
                    	l_str = "select image_name from asn_images where asn_image_id =" + (String)l_ids.get( i);
					
					String l_fileName =  a_exec.selectValueString(l_str);
					
                    if( isDebug()) l_out.println( "<p>Image name SQL: " + a_exec.sql() + "</p>");
                    // File (or directory) to be moved
                    //String l_srcFileName = properties().upload_dir() + File.separator + l_fileName;
					
					
                    String l_srcFileName = l_mode.equals( "edit")
                    					 ? properties().asn_upload_dir() + File.separator + l_fileName
                    					 : properties().upload_dir() + File.separator + l_fileName;
                    
					String l_dstDirName  = l_mode.equals( "edit")
                                         ? properties().nomn_upload_dir()
                                         : properties().asn_upload_dir();
                    
					
					
                    File file = new File( l_srcFileName);
                    File dir  = new File( l_dstDirName);
                   
					String l_newFileName = (String)l_ids.get( i) + "." + wds_utils.rightMost( file.getName(), ".");
                    String l_newFilePath = l_dstDirName + File.separator + l_newFileName;
                    
					
					if( isDebug()) l_out.println( "<p>image directory: " +properties().approved_image_dir() + "</p>");
                    if( isDebug()) l_out.println( "<p>doc directory: " +properties().approved_docs_dir() + "</p>");
					
					if (l_mode.equals("edit"))
					{
						String l_ext = wds_utils.rightMost( file.getName(), ".");
						String l_appDirName = properties().approved_image_dir();
						
						
            			if( (!l_ext.toUpperCase().equals( "JPG"))
                			&& (!l_ext.toUpperCase().equals( "GIF"))
                			&& (!l_ext.toUpperCase().equals( "BMP")))
							{
								l_appDirName = properties().approved_docs_dir();
								
								String docPath = (l_dstDirName).substring(0,l_dstDirName.lastIndexOf("/"));
								docPath = docPath+"/pdf";
								dir = new File( docPath); 
							}
								
						
						if( isDebug()) l_out.println( "<p>approve directory: " + l_appDirName + "</p>");
						
                    	File appdir = new File(l_appDirName);
                    	String l_newappFilePath = l_appDirName + File.separator + l_newFileName;
                    	
						
						//Added by shrinivas to remove the null pointer exception
							/*File dest = new File(appdir,l_newFileName);
							File source = new File(dir, l_newFileName);
							*/
							File source = file;
                    		File dest = new File(appdir, l_newFileName);
						//ends


						m_log.info("call copyFile("+source+" , "+dest+")");
                    											 
						if( isDebug())
                    		 l_out.println( "<p>Before Copy1... "
                               			 + 	source
                                            + " to "
                                            + dest
                                            + "</p>"
                                            );
											
						copyFile(source, dest);
						
						
						l_bapp = true;
						file = dest;	
						
						
						
                    if( isDebug())
                        l_out.println( "<p>Copy "
                        			 + l_newFilePath
                                     + l_newFileName
                                     + " to "
                                     + l_newappFilePath
                                     + "</p>"
                                     );
                    }
					
					boolean l_bSuccess = false;
					//l_bSuccess = file.renameTo( new File (dir, l_newFileName));		
					if (!l_mode.equals("edit"))
					{
						l_bSuccess = file.renameTo( new File (dir, l_newFileName));		
					}	
					else
					{
						
						copyFile(file,new File (dir, l_newFileName));
					}
						
					
                    if( isDebug())
                        l_out.println( "<p>Renamed "
                                     + l_srcFileName
                                     + " to "
                                     + l_newFilePath
                                     + " with success "
                                     + (l_bSuccess ? "YES" : "NO")
                                     + "</p>"
                                     );
                    
					if( l_bSuccess && !l_mode.equals( "edit"))
                    {
                        wds_stream l_bdy = new wds_sstream ();
                        if( l_mode.equals( "edit"))
                        l_bdy.println( "IMAGES entry: IMAGE_ID: " + (String)l_ids.get( i));
                        else
                        l_bdy.println( "ASN_IMAGES entry: ASN_IMAGE_ID: " + (String)l_ids.get( i));
                        l_bdy.println( "Uploaded Filename: " + l_fileName);
                        l_bdy.println( "Current File: " + l_newFilePath);

                        wds_query l_email_info = a_exec.select( "select email_from "
                                                              + ", email_to "
                                                              + ", subject "
                                                              + "from client_email "
                                                              + "where client = '1' "
                                                              + "and email_type_code = '" + l_email_type_code + "' ");
															  
						
                        if( l_email_info.num_rows() != 1)
                            throw new wds_mail_exception ( "** UNEXPECTED: No single entry in the client_email table "
                                                         + "for email_type_code = '" + l_email_type_code
                                                         + "' and client = '1'.  " + l_email_info.num_rows() + " rows found.");

                        wds_query l_image_info = a_exec.select( l_mode.equals( "edit")
                                                              ? "select b.stock_number"
                                                                + ", a.image_id "
                                                                + ", decode( a.image_type, 'P', 'Pod', 'E', 'Efulfillment', 'T', 'Thumbnail', '**UNRECOGNIZED') as image_type "
                                                                + ", a.sequence_number "
                                                                + "from images a "
                                                                + ", nomenclature b "
                                                                + "where a.nomenclature_id = b.nomenclature_id "
                                                                + "and a.image_id = '" + (String)l_ids.get( i) + "' "
                                                              : "select b.stock_number "
                                                                + ", a.asn_image_id "
                                                                + ", decode( a.pod_efulfillment, 'P', 'Pod', 'E', 'Efulfillment', 'T', 'Thumbnail', '**UNRECOGNIZED') "
                                                                + ", a.image_number "
                                                                + "from asn_images a "
                                                                + ", asn_nomenclature b "
                                                                + "where a.asn_nomenclature_id = b.asn_nomenclature_id "
                                                                + "and a.asn_image_id = '" + (String)l_ids.get( i) + "' "
                                                              );
                        if( l_image_info.num_rows() != 1)
                            throw new wds_mail_exception ( "** UNEXPECTED: No single entry in the "
                                                         + (l_mode.equals( "edit") ? "ASN_IMAGES " : "IMAGES ")
                                                         + " table for "
                                                         + (l_mode.equals( "edit") ? "ASN_IMAGE_ID " : "IMAGE_ID ")
                                                         + " = "
                                                         + "'" + (String)l_ids.get( i) + "'"
                                                         );

                        l_bdy.println( "SKU: " + l_image_info.col( 0, 0).getString());
                        //l_bdy.println( ( l_mode.equals( "edit")
                        //               ? "IMAGE_ID "
                        //               : "ASN_IMAGE_ID ")
                        //             + l_image_info.col( 0, 1).getString());
                        l_bdy.println( "Image Type: " + l_image_info.col( 0, 2).getString());
                        l_bdy.println( "Image Number: " + l_image_info.col( 0, 3).getString());

                        if( isDebug())
                        {
                            l_out.println( "<h4>Email</h4>");
                            l_out.println( "<span class=\"table-dump\">");
                            l_out.println( "<table cellspacing=\"0\">");
                            l_out.println( "<tr><th>SMTP Host:</th><td>"  + properties().smtp_host()                + "</td></tr>");
                            l_out.println( "<tr><th>SMTP Port:</th><td>"  + properties().smtp_port()                + "</td></tr>");
                            l_out.println( "<tr><th>From:</th><td>"       + l_email_info.col( 0, 0).getString()     + "</td></tr>");
                            l_out.println( "<tr><th>Sending To:</th><td>" + l_email_info.col( 0, 1).getString()     + "</td></tr>");
                            l_out.println( "<tr><th>Subject:</th><td>"    + l_email_info.col( 0, 2).getString()     + "</td></tr>");
                            l_out.println( "<tr><th colspan=\"2\">Body</th></tr>");
                            l_out.println( "<tr><td colspan=\"2\"><pre>" + l_bdy.str() + "</pre></td></tr>");
                            l_out.println( "</table>");
                            l_out.println( "</span>");
                        }

                        Vector l_attachments = new Vector ();
                        l_attachments.add( l_newFilePath);

                        wds_mail l_wds_mail = new wds_mail ();
                        l_wds_mail.sendAttachements
                        ( properties().smtp_host()
                        , properties().smtp_port()
                        , l_email_info.col( 0, 0).getString() // error_email_from()
                        , l_email_info.col( 0, 0).getString() // error_email_from()
                        , l_email_info.col( 0, 1).getString() // asn_images_email_to()
                        , l_email_info.col( 0, 2).getString() + " SKU " + l_image_info.col( 0, 0).getString() // asn_images_email_subject()
                        , l_bdy.str()
                        , l_attachments);
                    }  //
                }	   // end of for

                	if( l_mode.equals( "edit") && l_bapp){
                		wds_stream l_bdy = new wds_sstream ();

                		l_bdy.println("Automatic email when images and files are approved to kick off the ROBO job to move images and files to all GM environments.");

                        if( isDebug())
                        {
                            l_out.println( "<h4>ROBO Email</h4>");
                            l_out.println( "<span class=\"table-dump\">");
                            l_out.println( "<table cellspacing=\"0\">");
                            l_out.println( "<tr><th>SMTP Host:</th><td>"  + properties().smtp_host()                + "</td></tr>");
                            l_out.println( "<tr><th>SMTP Port:</th><td>"  + properties().smtp_port()                + "</td></tr>");
                            l_out.println( "<tr><th>From:</th><td>"       + properties().robo_image_email_from()    + "</td></tr>");
                            l_out.println( "<tr><th>Sending To:</th><td>" + properties().robo_image_email_to()      + "</td></tr>");
                            l_out.println( "<tr><th>Subject:</th><td>"    + properties().robo_image_email_subject() + "</td></tr>");
                            l_out.println( "<tr><th colspan=\"2\">Body</th></tr>");
                            l_out.println( "<tr><td colspan=\"2\"><pre>" + l_bdy.str() + "</pre></td></tr>");
                            l_out.println( "</table>");
                            l_out.println( "</span>");
                        }

                		Vector l_attachments = new Vector ();

                      // Nick JH 3-21-07:  Commented out the robo email; as this will be done with a CRON job now.
                      // wds_mail l_wds_mail = new wds_mail ();
                      //       l_wds_mail.sendAttachements
                      //  ( properties().smtp_host()
                      //  , properties().smtp_port()
                      //  , properties().robo_image_email_from() // error_email_from()
                      //  , properties().robo_image_email_from() // error_email_from()
                      //  , properties().robo_image_email_to() // asn_images_email_to()
                      //  , properties().robo_image_email_subject()
                      //  , l_bdy.str()
                      //  , l_attachments);
                	}

            }		   // end of if( l_mode.equals( "edit")? true : l_ids.size() == getFilePaths().size())
            else if (isDebug())
                l_out.println( "<h4>IDS and Files Uploaded Differ: dis: " + l_ids.size() + " files: " + getFilePaths().size() + "</h4>");
        }  // end of if( l_mode.equals( "edit")? true : getFilePaths().size() > 0)
    }

    public void passControl( wds_stream l_out, String l_msg, String l_bc_url)
    throws wds_stream_exception
    , UnsupportedEncodingException
    {
        l_out.println( "<h3>" + l_msg + "</h3><p>Redirecting to search screen.</p>");

        String l_url = l_bc_url
                     + "&" + wds_form.m_save_msg_parm_name + "="
                     + wds_utils.escape( l_msg);
        if( isDebug())
            l_out.println( "<a href=\"" + l_url + "\">" + l_url + "</a>");
        else
            wds_html_page.clientSideTimedRedirect( l_out, l_url, 0);
    }

    protected            Hashtable  m_filePaths  = null;
    protected            Hashtable  m_nameValues = null;
    private static final String     m_zeros      = "0000000000000000000000000000000000000000";
}
