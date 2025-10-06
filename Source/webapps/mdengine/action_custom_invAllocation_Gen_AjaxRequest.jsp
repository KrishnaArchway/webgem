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

		String		strURL				=		"";	
		String		errorMsg			=		"";
		
		String		catValueId		=	"XX";
		String		catValueDesc	=	"XX";
		String		returnResult	=	"";

		
		String 		action				=	request.getParameter("action");	
		
		String		type				=	"";
		String		client				=	"";
		String		invId				=	"";
		String		catVal				=	"";
		
		if(action.equals("BPVALUE"))
		{
			type		=	request.getParameter("type");
			client		=	request.getParameter("client");
		
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRM_INVENTORY_ALLOCATION.BP_BPCAT_LOV",5,false);		
			sp.setString(client);						//1    	Client ID
			sp.setString(type);							//2    	type
			int l_iIdxCur5 = sp.setOutCursor();			//3    	REF_CURSOR
			sp.setOutString();							//4		ERROR_CODE
			sp.setOutString();							//5		ERROR_MSG
			sp.execute();	
			
			String errorCode4	= sp.getOutString(4);
			String errorMsg4	= sp.getOutString(5);
					
			wds_query l_sp_query = sp.getQuery();
			sp.closeStmt();

			for( int j = 0; j < l_sp_query.num_rows(); ++j)
			{		
				if(j==0)
					catValueId		=	l_sp_query.col( j, 0).getString()+"^"+l_sp_query.col( j, 1).getString();
				else
					catValueId		=	catValueId+"|"+l_sp_query.col( j, 0).getString()+"^"+l_sp_query.col( j, 1).getString();	
			}							
		}
		else if(action.equals("BPDETAILS"))
		{
			type		=	request.getParameter("type");
			client		=	request.getParameter("client");
			invId		=	request.getParameter("invId");
			catVal	=	request.getParameter("catValue");
			
			sp = new wds_oracle_sp(custPage.get_base_connection(), "FRM_INVENTORY_ALLOCATION.BP_DETAIL_LOV",7,false);		
			sp.setString(client);						//1    	Client ID
			sp.setString(type);							//2    	type
			sp.setString(invId);						//3    	invId
			sp.setString(catVal);						//4    	catVal			
			int l_iIdxCur5 = sp.setOutCursor();			//5    	REF_CURSOR
			sp.setOutString();							//6		ERROR_CODE
			sp.setOutString();							//7		ERROR_MSG
			sp.execute();	
			
			String errorCode4	= sp.getOutString(6);
			String errorMsg4	= sp.getOutString(7);
					
			wds_query l_sp_query = sp.getQuery(0,0,l_iIdxCur5);
			sp.closeStmt();
			if(l_sp_query.num_rows() == 0)
			{
				catValueId		=	"0"+"^"+"0"+"^"+"0"+"^"+"0"+"^"+"0"+"^"+"Y"+"^"+"0"+"^"+"0"+"^"+"0"+"^"+"0";
			}
			for( int i = 0; i < l_sp_query.num_rows(); ++i)
			{
			
				catValueId		=	l_sp_query.col(i,0).getString()+"^"+	//exception_name
									l_sp_query.col(i,1).getString()+"^"+	//quantity_allocated
									l_sp_query.col(i,2).getString()+"^"+	//inv_allocation_id
									l_sp_query.col(i,3).getString()+"^"+	//inventory_id
									l_sp_query.col(i,4).getString()+"^"+	//shp_qty
									l_sp_query.col(i,5).getString()+"^"+	//valid_flag
									l_sp_query.col(i,6).getString()+"^"+	//unshipped_qty
									l_sp_query.col(i,7).getString()+"^"+	//net_qty
									l_sp_query.col(i,8).getString()+"^"+	//exception_value_name
									l_sp_query.col(i,9).getString();		//exception_value
			}
			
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
 