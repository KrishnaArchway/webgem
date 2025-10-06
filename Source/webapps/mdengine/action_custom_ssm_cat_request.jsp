<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.*
,java.io.*
,java.io.FileInputStream
,java.io.FileOutputStream
,java.io.*" %> 

<%
	wds_xml_properties.initialize(getServletConfig());
	mde_skinstream output = new mde_skinstream (out);
	wds_oracle_sp sp = null;	
	mde_custom_page custPage = null;
		
	try 
	{
		wds_xml_vect_page curPage = new wds_xml_vect_page (session, request, output, "Show Data");		
		custPage					=		new mde_custom_page (curPage, output);
		
		response.setContentType ( "text/html" );
		response.setHeader ( "Cache-Control" , "no-cache" );

		String[]	strDiscriptorParam	=		new String[]{"EGEM_PROD.AWC_STAGING_DATA_TYPE","EGEM_PROD.AWC_STAGING_DATA_ARRAY"};	
		
		String		strURL				=		"";	
		String		errorMsg			=		"";
		
		ArrayList	a_list				=		new ArrayList();
		Vector		l_category_value_lov =		new Vector();
		String		catId				 =	request.getParameter("catId");
		String		elName				 =	request.getParameter("elName");

		String		catValueId		=	"";
		String		catValueDesc	=	"";
		String		returnResult	=	"";


		sp = new wds_oracle_sp(custPage.get_base_connection(), "FRMSSM_CATEGORY.GROUPS_CATEGORY_LOV",4,false);		
		sp.setInt(Integer.parseInt(catId));			//1    	Category ID
		int l_iIdxCur5 = sp.setOutCursor();			//2    	REF_CURSOR
		sp.setOutString();							//3		ERROR_CODE
		sp.setOutString();							//4		ERROR_MSG
		sp.execute();		
		String errorCode4	= sp.getOutString(3);
		String errorMsg4	= sp.getOutString(4);
				
		wds_query l_sp_query = sp.getQuery();
		sp.closeStmt();

		for( int j = 0; j < l_sp_query.num_rows(); ++j)
		{			
			catValueId		=	l_sp_query.col( j, 0).getString()+"|"+catValueId;
			catValueDesc	=	l_sp_query.col( j, 1).getString()+"|"+catValueDesc;
		}							

		out.println(catValueId+"~"+catValueDesc);		
		curPage.bottom();
	    output.add_skin(curPage.session());

	} 
	catch(wds_xml_session_exception e) 
	{
	   	e.printStackTrace();			
	} 
	catch(Exception e) 
	{ 
		e.printStackTrace();	    		
	} 
	finally 
	{
	    if(sp != null) 
		{
	        sp.closeStmt();
		}		
	    if(custPage != null) 
		{
	        custPage.close();
		}		
	}
%>
 