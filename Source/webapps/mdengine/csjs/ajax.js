//=============================================================================
// (class) function wds_ajax ( p_callbackFunction)
//
// This class is used for AJAX communication with the server.
// It will be expecting an XML document as a response
//
//=============================================================================
// Example of usage:
//=============================================================================
//
// function callback1 ( p_Document)
// {
//     if (l_wds_ajax.processResults( l_wds_ajax))
//     {
//         var l_root = l_wds_ajax.m_xmlhttp.responseXML.documentElement;
//         ...
//     }
// }
// 
// var l_wds_ajax = new wds_ajax( callback1);
// 
// function callWebService()
// {
//     l_wds_ajax.loadXMLDoc( 'http://158.60.140.193:89/mdengine_dave/web_services/test.jsp');
// }
//
//=============================================================================
function wds_ajax ( p_callbackFunction)
{
    this.m_xmlhttp  = null;
    this.m_callback = p_callbackFunction;

    //=========================================================================
    // function processResults( a_this)
    //=========================================================================
    wds_ajax.prototype.processResults = function processResults ()
    {
        //alert( 'in wds_ajax.processResults');
        if (this.m_xmlhttp.readyState == 4)
        {
            //=====================================================================
            // if "OK"
            //=====================================================================
            if (this.m_xmlhttp.status == 200)
                return true;
            else
            {
                alert("Problem retrieving XML data.  Status: " + this.m_xmlhttp.status);
            }
        }

        return false;
    }

    //=========================================================================
    // function loadXMLDoc( a_url)
    //=========================================================================
    wds_ajax.prototype.loadXMLDoc = function loadXMLDoc(a_url)
    {
        //alert( 'in wds_ajax.loadXMLDoc: ' + a_url);

        //=========================================================================
        // code for Mozilla, etc.
        //=========================================================================
        if (window.XMLHttpRequest)
            this.m_xmlhttp = new XMLHttpRequest()

        //=========================================================================
        // code for IE
        //=========================================================================
        else if (window.ActiveXObject)
            this.m_xmlhttp = new ActiveXObject("Microsoft.XMLHTTP")

        if (this.m_xmlhttp == null)
        {
            alert("Your browser does not support XMLHTTP.");
            return null;
        }

        this.m_xmlhttp.onreadystatechange = this.m_callback;
        this.m_xmlhttp.open( "GET", a_url, true);
        this.m_xmlhttp.send( null);
    }
}
