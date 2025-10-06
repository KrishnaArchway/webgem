
var strCatId;
var strClientId;
var strEmail;
var strBPId;

function validateData()
{	
	strClientId	=	document.pstmain.CLIENT.value;
	strCatId	=	document.pstmain.CATALOGID.value;
	
	
	document.pstmain.EMAIL.value = document.main.EMAIL.value;

	strEmail	=	document.pstmain.EMAIL.value;
	strBPId		=	document.pstmain.BP_ID.value;

	
	if(document.pstmain.CLIENT.value == "" || strClientId == "-null-")
	{
		alert('Please select Client');
		document.main.CLIENT.focus();
		return false;
	}
	
	if(strCatId == "-null-" || strCatId=='')
	{
		alert('Please select Catalog');
		document.main.CATALOGID.focus();
		return false;
	}
	
	if(isAllBlank(strEmail))
	{
		alert('Please enter valid Email Address');
		document.main.EMAIL.focus();
		return false;
	}
	else
	{
		if(!validateEmail(strEmail))
		{
			alert('Not a valid Email Address');
			document.main.EMAIL.focus();
			return false;
		}
	}


	return true;
}


function submitReport1()
{ 
	if(validateData())
	{
		
		var url="action_custom_columbia_cat_rep_ajax_req.jsp"; //?clientId="+strClientId+"&catId="+strCatId+"&email="+strEmail+"&bpid="+strBPId;		
		document.pstmain.action=url;
		document.pstmain.submit();
	}

}


function submitReport()
{ 
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	
	
	
	if(validateData())
	{
		
		var url="action_custom_columbia_cat_rep_ajax_req.jsp?clientId="+strClientId+"&catId="+strCatId+"&email="+strEmail+"&bpid="+strBPId;	
		
		xmlHttp.open("POST",url,true);
		xmlHttp.onreadystatechange	=	submitReportValues;
		//xmlHttp.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
		xmlHttp.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
		//xmlHttp.setRequestHeader('X-Requested-With', 'XMLHttpRequest');
		//xmlHttp.send(data);
		xmlHttp.send(null);
	}

}

function submitReportValues() 
{ 
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		var showdata = xmlHttp.responseText; 
		var record = showdata.split("~");
		

		record[0] = record[0].replace(/^\s+|\s+$/g, '');

		if(record[0] == 'Submitted')
		{	
			alert("Your request is being submitted succesfully.");
		}
		else
		{
			alert("Error occured while submitting your request.");
		}
		
		
 } //xmlHttp
}//stateChanged


function GetXmlHttpObject() 
{
	var xmlHttp=null;
	
	if (window.ActiveXObject) 
	{ 
		xmlHttp = new ActiveXObject("Microsoft.XMLHTTP"); 
	} 
	else if (window.XMLHttpRequest) 
	{ 
		xmlHttp = new XMLHttpRequest(); 
	} 
	return xmlHttp;
}

