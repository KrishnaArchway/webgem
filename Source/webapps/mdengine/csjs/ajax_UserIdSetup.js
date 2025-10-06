var selectedValue;

function loadIframe(requestedURL) {
	parent.document.getElementById("mainframe").src = requestedURL; 
}

function checkUserId(strUserId)
{
	xmlHttp=GetXmlHttpObject();
	if (xmlHttp==null)
	 {
		 alert ("Browser does not support HTTP Request")
		 return
	 }	

	var url="action_custom_userid_request.jsp?USER_ID="+strUserId;
	
	xmlHttp.onreadystatechange	=	populateUserId;	
	xmlHttp.open("GET",url,true);	
	xmlHttp.send(null);
}

function populateUserId()
{
	if (xmlHttp.readyState==4 || xmlHttp.readyState=="complete")
	 { 
		var showdata = xmlHttp.responseText; 		  
		var record = showdata.split("~");
		if(trimAll(record[0])== "TRUE")
		 {
			alert('User Id with the same name already exists.');
			return;
		 }
		 else
		 {
			validateForm('NEW');
		 }
			 
	 } //xmlHttp
}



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


/*****************************************************************************************/
function submit_Form() 
{	
	if(document.main.ACTIVEFALG.value == '-null-' || document.main.ACTIVEFALG.value == '-NULL-')
	{
		alert('Please select Active Flag.');
		return false;
	}
	else
	{
		document.pstmain.ACTION.value = "NEW";
		if(document.main.ACTIVEFALG.value == 'N')
		{
			if(confirm('Deactivation will delete all Clients, Default Clients, Jobs, Responsibilities, and Reporting levels assigned to this user.  Do You want to procced?'))
			{
			  document.pstmain.action = "action_custom_user_maintenance_edit_new_request_p.jsp";
			  processmain(); 			
			}
		}
		else
		{
		  document.pstmain.action = "action_custom_user_maintenance_edit_new_request_p.jsp";
		  processmain(); 			
		}
	}
}

function resetPass() 
{	
  document.pstmain.ACTION.value = "RESET";
  document.pstmain.action = "action_custom_user_maintenance_edit_new_request_p.jsp";
  processmain(); 			
}

function setSelectedValue(strObj) 
{
	document.pstmain.DEFAULT_CLIENT_SELECTED.value = strObj.options[strObj.selectedIndex].value
	alert(document.pstmain.DEFAULT_CLIENT_SELECTED.value);;
}

function getData() 
{		
	var strValue = document.pstmain.RELOAD.value;	
	if(strValue == 'YES')
	{
		var intClientCount = document.pstmain.CLIENTCOUNT.value;
		document.pstmain.CLIENTS.value='';
		for(i=0;i<intClientCount;i++)
		{
			var cbName = eval('document.main.cb_CLIENTS_'+i);
			var cbId = eval('document.main.cb_CLIENTS_id_'+i);
			if(cbName.checked)
				document.pstmain.CLIENTS.value = document.pstmain.CLIENTS.value + cbId.value+'|';
		}
		document.pstmain.action = "action_custom_user_maintenance_edit_new_request.jsp";
		document.pstmain.RELOAD.value="NO";
		//processmain(); 				
		document.pstmain.submit();
	}
}


function setData() 
{		
	document.pstmain.RELOAD.value		=	'YES';		
}