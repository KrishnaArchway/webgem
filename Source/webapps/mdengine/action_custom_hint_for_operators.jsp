<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*" %>
<%
	mde_custom_page l_db   = null;
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out, " multi_form=\"Y\" ");
	try 
	{		
		// customize the page with style sheet.
		output.println("<style type='text/css'>form {margin:0px} textarea {width:100%;} table{width:100%}</style>");
					
		//=============================================================================
	  // Page Header
    //=============================================================================
		wds_xml_parm_page curPage = new wds_xml_parm_page (session, request, output, "Show Data");
    curPage.isDebug();
	  if( curPage.isDebug()) curPage.dump( output);
    	l_db = new mde_custom_page (curPage, output);
	 	if( curPage.isDebug()) output.println( "<h3>Screen Title</h3>");
	 	// print header
	  output.println("<div class=\"screen-description\">Hint for Operators</div>");
	  output.println("<div style='margin-left:3px'>");
 	  output.println("<table border=0 style=\"height: 625; width: 950\" ><tr><td>");
		output.println("<div class=\"four-to-five-cols-box\" style=\"height:625; width: 950\">");
	  output.println("<span class=\"form-matrix\"><table cellspacing=\"0\"><tr>");
    output.println("<th>Operator</th><th>Description</th><th>Example</th></tr>");
    output.println("<tr><td>starts with</td><td>Find all the records where the value starts with the criteria given.</td><td>Company starts with \"ABS\". <br>Search results return: \"ABS Supplier\", \"Absolute Solutions\".</td></tr>");
    output.println("<tr><td>ends with</td><td>Find all the records where the value ends with the criteria given.</td><td>Company ends with \"INC\".<br>Search results return: \"ACME INC\", \"In Sinc\".</td></tr>");
    output.println("<tr><td>equals</td><td>Find all the records where the value exactly matches the criteria given.</td><td>State Code equals \"MI\".<br>Search results return: All business partners with a Michigan State.</td></tr>");
    output.println("<tr><td>not equals</td><td>Find all the records where the value does not match the criteria given.</td><td>State Code not equals \"MI\".<br>Search results return: All business partner with a State other than Michigan.</td></tr>");
    output.println("<tr><td>contains</td><td>Find all the records where the value contains all the words specified in the criteria given and in the same sequence.</td><td>User Reporting Level contains \"OWNER\".<br>Search results return: \"INVENTORY OWNER\", \"OWNER - SALES MERCHANDISE\", \"NY OWNER - DISPLAYS\".<br>Note: Punctuation and special characters are replaced with wild cards.</td></tr>");
    output.println("<tr><td>does not contain</td><td>Find all the records where the value does not contain all the words specified in the criteria given and in the same sequence.</td><td>User Reporting Level does not contain \"OWNER\".<br>Search results return: \"SALES AND MARKETING\", \"OWN BUSINESS\".<br>Note: Punctuation and special characters are replaced with wild cards.</td></tr>");
    output.println("<tr><td>is empty</td><td>Find all the records with no value.</td><td>Company is empty.<br>Search results return: All business partners that do not have a value in the company field.</td></tr>");
    output.println("<tr><td>is not empty</td><td>Find all the records with any value.</td><td>Company is not empty.<br>Search results return: All business partners that have a value specificied in the company field.</td></tr>");
    output.println("<tr><td>less than</td><td>find all records with a value less than the criteria entered.</td><td>Available Quantity less than \"100\".<br>Search results return: All items with available quantity less than 100.</td></tr>");
    output.println("<tr><td>less than equals</td><td>find all records with a value less than or equal to the criteria entered.</td><td>Available Quantity less than equals \"100\".<br>Search results return: All items with available quantity less than or equal to 100.</td></tr>");
    output.println("<tr><td>greater than</td><td>find all records with a value greater than the criteria entered.</td><td>Available Quantity greater than \"100\".<br>Search results return: All items with available quantity greater than 100.</td></tr>");
    output.println("<tr><td>greater than equals</td><td>find all records with a value greater than or equal to the criteria entered.</td><td>Available Quantity greater than equals \"100\". <br>Search results return: All items with available quantity greater than or equal to 100.</td></tr>");
    output.println("<tr><td>includes</td><td>Find all the records where the value exactly matches one of the criteria given.</td><td>State Code includes \"MI\",\"NJ\",\"OH\". <br> Search results return: All business partners with state Michigan or New Jersy or Ohio.</td></tr>");
    output.println("<tr><td>does not include</td><td>Find all the records where the value does not match any of the criteria given.</td><td>State Code does not include \"MI\",\"NJ\",\"OH\". <br> Search results return: All business partners with state other than Michigan, New Jersy, Ohio.</td></tr>");
    output.println("<tr><td>between</td><td>Find all records with a value within the given range of values.</td><td>Order Date between \"01/01/2007\" AND \"02/01/2007\". <br> Search results return: All orders created between 01/01/2007 and 02/01/2007.</td></tr>");
		output.println("<tr><td colspan=\"3\">Note: Searches are NOT case sensitive. Each column with search criteria entered will be evaluated with an \"AND\" condition. <br> Example: State Code equals \"MI\" AND Company starts with \"ACME\". </td></tr>");
		output.println("</table></span></div>");
	  output.println("</td></tr></table>");
	  output.println("</div>");
     
	  curPage.bottom();
	  output.add_skin(curPage.session());
	} catch(wds_xml_session_exception e) {
	    output.println("<h2>Session Terminated</h2>");
	    wds_html_page.clientSideTimedRedirect(output, mde_action_base.m_logon_page, 2);
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h2>wds_xml_session_exception</h2>");
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
	    output.add_skin();
	} catch(Exception e) {
		output.println("<h2>System Error</h2>");
	    output.println("<div class=\"known-exception-text\">"
	                 + (e.getMessage() == null ? "Contact Your System Administrator" : e.getMessage())
	                 + "</div>");
	    if(wds_properties.GetProperties().show_unknown_exceptions()) {
	        output.println("<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
	        output.println("<pre>");
	        output.dumpStackTrace(e);
	        output.println("</pre>");
	    }
	    output.add_skin();
	    wds_properties.GetProperties().process_exception_email(e, "action_custom_action_view");
	} 
	finally
	{
    	if( l_db != null)
        	l_db.close();
	}
%>
