var _request;
var _url;
var _cache = new Array();
var _lastTypeTime;
var _waitTime = 250;
var _tempDivObj;
var _destDivObj;
var _errorMsg;
var _errorFieldName;

function setupDynaRequest() { 
	// in your jsp page, you should have a hidden div with id "tempDiv";
	_tempDivObj = document.getElementById("tempDiv");	
	_request = getRequest();
}

/*
 * Get _request object.
 */
function getRequest() {
	if (window.XMLHttpRequest) { // Non-IE browsers
	   	_request = new XMLHttpRequest();
   	} else if (window.ActiveXObject) { // IE
   		_request = new ActiveXObject("Microsoft.XMLHTTP");
	} else {
		alert("_request is null.");
	}
}

/*
 * This method is for sending _request to server.
 */ 
function sendRequest(url) { 
   	if (window.XMLHttpRequest) { // Non-IE browsers
      	_request = new XMLHttpRequest();
   		_request.onreadystatechange = callback;
   		try {
       		_request.open("GET", url, true);
   		} catch (e) {
      		alert(e);
   		}
				
   		_request.send(null);
   	} else if (window.ActiveXObject) { // IE
   		_request = new ActiveXObject("Microsoft.XMLHTTP");
   		if (_request) {
      		_request.onreadystatechange = callback;
      		_request.open("GET", url, true);
       		_request.send();
  		} 
	}  
}

/*
 * This method handle the callback from server.
 */
function callback() {  
	if(_request.readyState == 4) {
		if(_request.status == 200) { 
			beforeResponse(url);
				
			if(hasError(_request.responseText)) {
				processError(_request.responseText);
				return;
			}
								
			// delete old value.
			sentUrl = document.getElementById("_sentUrl");  
			if(sentUrl && sentUrl.parentNode) {
				sentUrl.parentNode.removeChild(sentUrl);
			}			 
			displayHtml(_request.responseText);

			sentUrl = document.getElementById("_sentUrl");  
			if(sentUrl) {
				_cache[sentUrl.value] = _request.responseText;
			} else {
				_cache[_url] = _request.responseText;
			}

			onResponse(url);
		}
	}
}

/*
 * This method is responsible for displaying html.
 */	
function displayHtml(html) {  
	if(html && html.length > 0 && html != "EMPTY_RESULT") { 
		// first remove the old _destDivID input
		_destDivObj = document.getElementById("_destArrLen");
		if(_destDivObj && _destDivObj.parentNode) {
		    var iintLen = _destDivOb.value;
		    for(var i=0; i<iintLen; i++)
		    {
		    	_destDivArrObj = document.getElementById("_destArr"+i);
		    	if(_destDivArrObj && _destDivArrObj.parentNode)
		    		_destDivArrObj.parentNode.removeChild(_destDivArrObj);
		    }
			_destDivObj.parentNode.removeChild(_destDivObj);
		}
		_tempDivObj.innerHTML = html;
		var iintLen = document.getElementById("_destArrLen").value;
		for(var i=0; i<iintLen; i++)
		{
			destID = document.getElementById("_destArr"+i).value;
			_destObj = document.getElementById(destID);
			_destObj.innerHTML = document.getElementById("_destVal"+i).value;
			_destObj.style.display = "block";
		}
		_tempDivObj.innerHTML = "";
	} 
}

/*
 * This function gives a chance to do other stuff after the response comes back. 
 * If you want to do so, you need to override it in jsp file.
 */
function onResponse(url) {  
}

/*
 * This function gives a chance to do other stuff before the response handling.
 */
function beforeResponse(url) {  
}

/**
 * Get parameter value from dest div html. the parameter format is 
 * $parameterName + "_START" + $parameterValue + &parameterName + "_END"
 */
function getParamFromDestDivHtml(name) {
	startIndex = _destDivObj.innerHTML.indexOf(name + "_START");
	endIndex = _destDivObj.innerHTML.indexOf(name + "_END");
		
	return _destDivObj.innerHTML.substring(startIndex + (name.length + 6), endIndex);	
}

function getParamValueFromDestDivHtml(paramName) {
	_html = _destDivObj.innerHTML;
	
	_start = _html.indexOf("START_" + paramName);
	_end = _html.indexOf("END_" + paramName);
	
	if(_start >= 0 && _end >= 0) {
		return _html.substring(_start + paramName.length, _end);
	}
}

function hasError(html) {
	_start = html.indexOf("<ERROR>");
	_end = html.indexOf("</ERROR>");
	
	if(_start >= 0 && _end >= 0) {
		_errorMsg = getErrorMsg(html);
		_errorFieldName = getErrorFieldName(html);
		
		return true;
	}	
	
	return false;
}

/*
 * process error.
 */
function processError(html) {
}

function getErrorMsg(html) {
	return getTagContent(html, "ERROR");
}

function getErrorFieldName(html) {
	return getTagContent(html, "ERRORFIELDNAME");
}

function getTagContent(html, tagName) {
	_start = html.indexOf("<" + tagName + ">");
	_end = html.indexOf("</" + tagName + ">");
	
	errorFieldName = html.substring(_start + tagName.length + 2, _end);
	
	return errorFieldName;	
}
 