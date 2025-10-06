<%@ page import="com.wds.html.*
,com.wds.utils.*
,com.wds.xml.*
,com.wds.mde.*
,java.util.Vector
,java.io.*" %>
<script >
<!--
//<!--
//
// Ultimate client-side JavaScript client sniff. Version 3.03
// (C) Netscape Communications 1999-2001.  Permission granted to reuse and distribute.
// Revised 17 May 99 to add is_nav5up and is_ie5up (see below).
// Revised 20 Dec 00 to add is_gecko and change is_nav5up to is_nav6up
//                      also added support for IE5.5 Opera4&5 HotJava3 AOLTV
// Revised 22 Feb 01 to correct Javascript Detection for IE 5.x, Opera 4, 
//                      correct Opera 5 detection
//                      add support for winME and win2k
//                      synch with browser-type-oo.js
// Revised 26 Mar 01 to correct Opera detection
// Revised 02 Oct 01 to add IE6 detection

// Everything you always wanted to know about your JavaScript client
// but were afraid to ask. Creates "is_" variables indicating:
// (1) browser vendor:
//     is_nav, is_ie, is_opera, is_hotjava, is_webtv, is_TVNavigator, is_AOLTV
// (2) browser version number:
//     is_major (integer indicating major version number: 2, 3, 4 ...)
//     is_minor (float   indicating full  version number: 2.02, 3.01, 4.04 ...)
// (3) browser vendor AND major version number
//     is_nav2, is_nav3, is_nav4, is_nav4up, is_nav6, is_nav6up, is_gecko, is_ie3,
//     is_ie4, is_ie4up, is_ie5, is_ie5up, is_ie5_5, is_ie5_5up, is_ie6, is_ie6up, is_hotjava3, is_hotjava3up,
//     is_opera2, is_opera3, is_opera4, is_opera5, is_opera5up
// (4) JavaScript version number:
//     is_js (float indicating full JavaScript version number: 1, 1.1, 1.2 ...)
// (5) OS platform and version:
//     is_win, is_win16, is_win32, is_win31, is_win95, is_winnt, is_win98, is_winme, is_win2k
//     is_os2
//     is_mac, is_mac68k, is_macppc
//     is_unix
//     is_sun, is_sun4, is_sun5, is_suni86
//     is_irix, is_irix5, is_irix6
//     is_hpux, is_hpux9, is_hpux10
//     is_aix, is_aix1, is_aix2, is_aix3, is_aix4
//     is_linux, is_sco, is_unixware, is_mpras, is_reliant
//     is_dec, is_sinix, is_freebsd, is_bsd
//     is_vms
//
// See http://www.it97.de/JavaScript/JS_tutorial/bstat/navobj.html and
// http://www.it97.de/JavaScript/JS_tutorial/bstat/Browseraol.html
// for detailed lists of userAgent strings.
//
// Note: you don't want your Nav4 or IE4 code to "turn off" or
// stop working when new versions of browsers are released, so
// in conditional code forks, use is_ie5up ("IE 5.0 or greater") 
// is_opera5up ("Opera 5.0 or greater") instead of is_ie5 or is_opera5
// to check version in code which you want to work on future
// versions.

// convert all characters to lowercase to simplify testing
var agt=navigator.userAgent.toLowerCase();

// *** BROWSER VERSION ***
// Note: On IE5, these return 4, so use is_ie5up to detect IE5.
var is_major = parseInt(navigator.appVersion);
var is_minor = parseFloat(navigator.appVersion);

// Note: Opera and WebTV spoof Navigator.  We do strict client detection.
// If you want to allow spoofing, take out the tests for opera and webtv.
var is_nav  = ((agt.indexOf('mozilla')!=-1) && (agt.indexOf('spoofer')==-1)
            && (agt.indexOf('compatible') == -1) && (agt.indexOf('opera')==-1)
            && (agt.indexOf('webtv')==-1) && (agt.indexOf('hotjava')==-1));
var is_nav2 = (is_nav && (is_major == 2));
var is_nav3 = (is_nav && (is_major == 3));
var is_nav4 = (is_nav && (is_major == 4));
var is_nav4up = (is_nav && (is_major >= 4));
var is_navonly      = (is_nav && ((agt.indexOf(";nav") != -1) ||
                      (agt.indexOf("; nav") != -1)) );
var is_nav6 = (is_nav && (is_major == 5));
var is_nav6up = (is_nav && (is_major >= 5));
var is_gecko = (agt.indexOf('gecko') != -1);


var is_ie     = ((agt.indexOf("msie") != -1) && (agt.indexOf("opera") == -1));
var is_ie3    = (is_ie && (is_major < 4));
var is_ie4    = (is_ie && (is_major == 4) && (agt.indexOf("msie 4")!=-1) );
var is_ie4up  = (is_ie && (is_major >= 4));
var is_ie5    = (is_ie && (is_major == 4) && (agt.indexOf("msie 5.0")!=-1) );
var is_ie5_5  = (is_ie && (is_major == 4) && (agt.indexOf("msie 5.5") !=-1));
var is_ie5up  = (is_ie && !is_ie3 && !is_ie4);
var is_ie5_5up =(is_ie && !is_ie3 && !is_ie4 && !is_ie5);
var is_ie6    = (is_ie && (is_major == 4) && (agt.indexOf("msie 6.")!=-1) );
var is_ie6up  = (is_ie && !is_ie3 && !is_ie4 && !is_ie5 && !is_ie5_5);

// KNOWN BUG: On AOL4, returns false if IE3 is embedded browser
// or if this is the first browser window opened.  Thus the
// variables is_aol, is_aol3, and is_aol4 aren't 100% reliable.
var is_aol   = (agt.indexOf("aol") != -1);
var is_aol3  = (is_aol && is_ie3);
var is_aol4  = (is_aol && is_ie4);
var is_aol5  = (agt.indexOf("aol 5") != -1);
var is_aol6  = (agt.indexOf("aol 6") != -1);

var is_opera = (agt.indexOf("opera") != -1);
var is_opera2 = (agt.indexOf("opera 2") != -1 || agt.indexOf("opera/2") != -1);
var is_opera3 = (agt.indexOf("opera 3") != -1 || agt.indexOf("opera/3") != -1);
var is_opera4 = (agt.indexOf("opera 4") != -1 || agt.indexOf("opera/4") != -1);
var is_opera5 = (agt.indexOf("opera 5") != -1 || agt.indexOf("opera/5") != -1);
var is_opera5up = (is_opera && !is_opera2 && !is_opera3 && !is_opera4);

var is_webtv = (agt.indexOf("webtv") != -1); 

var is_TVNavigator = ((agt.indexOf("navio") != -1) || (agt.indexOf("navio_aoltv") != -1)); 
var is_AOLTV = is_TVNavigator;

var is_hotjava = (agt.indexOf("hotjava") != -1);
var is_hotjava3 = (is_hotjava && (is_major == 3));
var is_hotjava3up = (is_hotjava && (is_major >= 3));

// *** JAVASCRIPT VERSION CHECK ***
var is_js;
if (is_nav2 || is_ie3) is_js = 1.0;
else if (is_nav3) is_js = 1.1;
else if (is_opera5up) is_js = 1.3;
else if (is_opera) is_js = 1.1;
else if ((is_nav4 && (is_minor <= 4.05)) || is_ie4) is_js = 1.2;
else if ((is_nav4 && (is_minor > 4.05)) || is_ie5) is_js = 1.3;
else if (is_hotjava3up) is_js = 1.4;
else if (is_nav6 || is_gecko) is_js = 1.5;
// NOTE: In the future, update this code when newer versions of JS
// are released. For now, we try to provide some upward compatibility
// so that future versions of Nav and IE will show they are at
// *least* JS 1.x capable. Always check for JS version compatibility
// with > or >=.
else if (is_nav6up) is_js = 1.5;
// NOTE: ie5up on mac is 1.4
else if (is_ie5up) is_js = 1.3

// HACK: no idea for other browsers; always check for JS version with > or >=
else is_js = 0.0;

// *** PLATFORM ***
var is_win   = ( (agt.indexOf("win")!=-1) || (agt.indexOf("16bit")!=-1) );
// NOTE: On Opera 3.0, the userAgent string includes "Windows 95/NT4" on all
//        Win32, so you can't distinguish between Win95 and WinNT.
var is_win95 = ((agt.indexOf("win95")!=-1) || (agt.indexOf("windows 95")!=-1));

// is this a 16 bit compiled version?
var is_win16 = ((agt.indexOf("win16")!=-1) || 
           (agt.indexOf("16bit")!=-1) || (agt.indexOf("windows 3.1")!=-1) || 
           (agt.indexOf("windows 16-bit")!=-1) );  

var is_win31 = ((agt.indexOf("windows 3.1")!=-1) || (agt.indexOf("win16")!=-1) ||
                (agt.indexOf("windows 16-bit")!=-1));

var is_winme = ((agt.indexOf("win 9x 4.90")!=-1));
var is_win2k = ((agt.indexOf("windows nt 5.0")!=-1));

// NOTE: Reliable detection of Win98 may not be possible. It appears that:
//       - On Nav 4.x and before you'll get plain "Windows" in userAgent.
//       - On Mercury client, the 32-bit version will return "Win98", but
//         the 16-bit version running on Win98 will still return "Win95".
var is_win98 = ((agt.indexOf("win98")!=-1) || (agt.indexOf("windows 98")!=-1));
var is_winnt = ((agt.indexOf("winnt")!=-1) || (agt.indexOf("windows nt")!=-1));
var is_win32 = (is_win95 || is_winnt || is_win98 || 
                ((is_major >= 4) && (navigator.platform == "Win32")) ||
                (agt.indexOf("win32")!=-1) || (agt.indexOf("32bit")!=-1));

var is_os2   = ((agt.indexOf("os/2")!=-1) || 
                (navigator.appVersion.indexOf("OS/2")!=-1) ||   
                (agt.indexOf("ibm-webexplorer")!=-1));

var is_mac    = (agt.indexOf("mac")!=-1);
// hack ie5 js version for mac
if (is_mac && is_ie5up) is_js = 1.4;
var is_mac68k = (is_mac && ((agt.indexOf("68k")!=-1) || 
                           (agt.indexOf("68000")!=-1)));
var is_macppc = (is_mac && ((agt.indexOf("ppc")!=-1) || 
                            (agt.indexOf("powerpc")!=-1)));

var is_sun   = (agt.indexOf("sunos")!=-1);
var is_sun4  = (agt.indexOf("sunos 4")!=-1);
var is_sun5  = (agt.indexOf("sunos 5")!=-1);
var is_suni86= (is_sun && (agt.indexOf("i86")!=-1));
var is_irix  = (agt.indexOf("irix") !=-1);    // SGI
var is_irix5 = (agt.indexOf("irix 5") !=-1);
var is_irix6 = ((agt.indexOf("irix 6") !=-1) || (agt.indexOf("irix6") !=-1));
var is_hpux  = (agt.indexOf("hp-ux")!=-1);
var is_hpux9 = (is_hpux && (agt.indexOf("09.")!=-1));
var is_hpux10= (is_hpux && (agt.indexOf("10.")!=-1));
var is_aix   = (agt.indexOf("aix") !=-1);      // IBM
var is_aix1  = (agt.indexOf("aix 1") !=-1);    
var is_aix2  = (agt.indexOf("aix 2") !=-1);    
var is_aix3  = (agt.indexOf("aix 3") !=-1);    
var is_aix4  = (agt.indexOf("aix 4") !=-1);    
var is_linux = (agt.indexOf("inux")!=-1);
var is_sco   = (agt.indexOf("sco")!=-1) || (agt.indexOf("unix_sv")!=-1);
var is_unixware = (agt.indexOf("unix_system_v")!=-1); 
var is_mpras    = (agt.indexOf("ncr")!=-1); 
var is_reliant  = (agt.indexOf("reliantunix")!=-1);
var is_dec   = ((agt.indexOf("dec")!=-1) || (agt.indexOf("osf1")!=-1) || 
       (agt.indexOf("dec_alpha")!=-1) || (agt.indexOf("alphaserver")!=-1) || 
       (agt.indexOf("ultrix")!=-1) || (agt.indexOf("alphastation")!=-1)); 
var is_sinix = (agt.indexOf("sinix")!=-1);
var is_freebsd = (agt.indexOf("freebsd")!=-1);
var is_bsd = (agt.indexOf("bsd")!=-1);
var is_unix  = ((agt.indexOf("x11")!=-1) || is_sun || is_irix || is_hpux || 
             is_sco ||is_unixware || is_mpras || is_reliant || 
             is_dec || is_sinix || is_aix || is_linux || is_bsd || is_freebsd);

var is_vms   = ((agt.indexOf("vax")!=-1) || (agt.indexOf("openvms")!=-1));

function moref1Checks( p_form, p_force)
{
    dalert( 'moref1Checks');
    p_form = document.pstf1;
    
    p_form.FRM_IS_MAJOR.value = is_major;
    p_form.FRM_IS_MINOR.value = is_minor;
    p_form.FRM_IS_NAV.value = is_nav ? 'true' : 'false';
    p_form.FRM_IS_NAV2.value = is_nav2 ? 'true' : 'false';
    p_form.FRM_IS_NAV3.value = is_nav3 ? 'true' : 'false';
    p_form.FRM_IS_NAV4.value = is_nav4 ? 'true' : 'false';
    p_form.FRM_IS_NAV4UP.value = is_nav4up ? 'true' : 'false';
    p_form.FRM_IS_NAVONLY.value = is_navonly ? 'true' : 'false';
    p_form.FRM_IS_NAV6.value = is_nav6 ? 'true' : 'false';
    p_form.FRM_IS_NAV6UP.value = is_nav6up ? 'true' : 'false';
    p_form.FRM_IS_GECKO.value = is_gecko ? 'true' : 'false';
    p_form.FRM_IS_IE.value = is_ie ? 'true' : 'false';
    p_form.FRM_IS_IE3.value = is_ie3 ? 'true' : 'false';
    p_form.FRM_IS_IE4.value = is_ie4 ? 'true' : 'false';
    p_form.FRM_IS_IE4UP.value = is_ie4up ? 'true' : 'false';
    p_form.FRM_IS_IE5.value = is_ie5 ? 'true' : 'false';
    p_form.FRM_IS_IE5_5.value = is_ie5_5 ? 'true' : 'false';
    p_form.FRM_IS_IE5UP.value = is_ie5up ? 'true' : 'false';
    p_form.FRM_IS_IE5_5UP.value = is_ie5_5up ? 'true' : 'false';
    p_form.FRM_IS_IE6.value = is_ie6 ? 'true' : 'false';
    p_form.FRM_IS_IE6UP.value = is_ie6up ? 'true' : 'false';
    p_form.FRM_IS_AOL.value = is_aol ? 'true' : 'false';
    p_form.FRM_IS_AOL3.value = is_aol3 ? 'true' : 'false';
    p_form.FRM_IS_AOL4.value = is_aol4 ? 'true' : 'false';
    p_form.FRM_IS_AOL5.value = is_aol5 ? 'true' : 'false';
    p_form.FRM_IS_AOL6.value = is_aol6 ? 'true' : 'false';
    p_form.FRM_IS_OPERA.value = is_opera ? 'true' : 'false';
    p_form.FRM_IS_OPERA2.value = is_opera2 ? 'true' : 'false';
    p_form.FRM_IS_OPERA3.value = is_opera3 ? 'true' : 'false';
    p_form.FRM_IS_OPERA4.value = is_opera4 ? 'true' : 'false';
    p_form.FRM_IS_OPERA5.value = is_opera5 ? 'true' : 'false';
    p_form.FRM_IS_OPERA5UP.value = is_opera5up ? 'true' : 'false';
    p_form.FRM_IS_WEBTV.value = is_webtv ? 'true' : 'false';
    p_form.FRM_IS_TVNAVIGATOR.value = is_TVNavigator ? 'true' : 'false';
    p_form.FRM_IS_AOLTV.value = is_AOLTV ? 'true' : 'false';
    p_form.FRM_IS_HOTJAVA.value = is_hotjava ? 'true' : 'false';
    p_form.FRM_IS_HOTJAVA3.value = is_hotjava3 ? 'true' : 'false';
    p_form.FRM_IS_HOTJAVA3UP.value = is_hotjava3up ? 'true' : 'false';

    p_form.FRM_IS_JS.value       = is_js;
    p_form.FRM_IS_WIN.value      = is_win;
    p_form.FRM_IS_WIN95.value    = is_win95;
    p_form.FRM_IS_WIN16.value    = is_win16;
    p_form.FRM_IS_WIN31.value    = is_win31;
    p_form.FRM_IS_WINME.value    = is_winme;
    p_form.FRM_IS_WIN2K.value    = is_win2k;
    p_form.FRM_IS_WIN98.value    = is_win98;
    p_form.FRM_IS_WINNT.value    = is_winnt;
    p_form.FRM_IS_WIN32.value    = is_win32;
    p_form.FRM_IS_OS2.value      = is_os2;
    p_form.FRM_IS_MAC.value      = is_mac;
    p_form.FRM_IS_MAC68K.value   = is_mac68k;
    p_form.FRM_IS_MACPPC.value   = is_macppc;
    p_form.FRM_IS_SUN.value      = is_sun;
    p_form.FRM_IS_SUN4.value     = is_sun4;
    p_form.FRM_IS_SUN5.value     = is_sun5;
    p_form.FRM_IS_SUNI86.value   = is_suni86;
    p_form.FRM_IS_IRIX.value     = is_irix;
    p_form.FRM_IS_IRIX5.value    = is_irix5;
    p_form.FRM_IS_IRIX6.value    = is_irix6;
    p_form.FRM_IS_HPUX.value     = is_hpux;
    p_form.FRM_IS_HPUX9.value    = is_hpux9;
    p_form.FRM_IS_HPUX10.value   = is_hpux10;
    p_form.FRM_IS_AIX.value      = is_aix;
    p_form.FRM_IS_AIX1.value     = is_aix1;
    p_form.FRM_IS_AIX2.value     = is_aix2;
    p_form.FRM_IS_AIX3.value     = is_aix3;
    p_form.FRM_IS_AIX4.value     = is_aix4;
    p_form.FRM_IS_LINUX.value    = is_linux;
    p_form.FRM_IS_SCO.value      = is_sco;
    p_form.FRM_IS_UNIXWARE.value = is_unixware;
    p_form.FRM_IS_MPRAS.value    = is_mpras;
    p_form.FRM_IS_RELIANT.value  = is_reliant;
    p_form.FRM_IS_DEC.value      = is_dec;
    p_form.FRM_IS_SINIX.value    = is_sinix;
    p_form.FRM_IS_FREEBSD.value  = is_freebsd;
    p_form.FRM_IS_BSD.value      = is_bsd;
    p_form.FRM_IS_UNIX.value     = is_unix;
    p_form.FRM_IS_VMS.value      = is_vms;
    
    var l_err = '';
    return l_err;
}

//=============================================================================
// This is used to make popups disapear if they are activated
// after a timeout period.
//
// This has the side effect of "killing" windows that were brought
// up as subwindows of another browser, such as using the <ctrl>-N
// To create a window.
//=============================================================================
if(    (opener != null)
    && (opener.l_bPickValue != null))
    window.close(); // We are a popup.  Let's remove ourselves

function onPageLoad()
{
    dalert( 'On Page Load');
    document.f1.LOGON_NAME.focus();
}
-->
</script>
<script type="text/javascript">
var clicky_site_ids = clicky_site_ids || [];
clicky_site_ids.push(101056676);
(function() {
  var s = document.createElement('script');
  s.type = 'text/javascript';
  s.async = true;
  s.src = '//static.getclicky.com/js';
  ( document.getElementsByTagName('head')[0] || document.getElementsByTagName('body')[0] ).appendChild( s );
})();
</script>
<%
wds_xml_properties.initialize( getServletConfig());
mde_skinstream l_out = new mde_skinstream (out, "", false);

if( wds_html_page.isDebug( request, session))
{
    l_out.println( "<h1>Debug On</h1>");
    wds_logging.properties().dump( l_out);
}

try
{
    session.removeAttribute( "setvars");
    
    //wds_html_page.pageHeader( l_out, "WEB GEM Login Page");

    l_out.println( "<br/><br/><br/>");
    l_out.println( "<h4>Application Login</h4>");

    if( wds_properties.GetProperties().default_skin_dir().equals( "wg_main"))
        l_out.println( "<p>WELCOME to the Global Enterprise Management system, known as GEM</p>");
    else
        l_out.println( "<p>WELCOME to the I-MANAGE system</p>");

    //=========================================================================
    // Create the logon form...
    //=========================================================================
    wds_form l_form = new wds_form( l_out, "f1", ( wds_properties.GetProperties().default_skin_dir().equals( "wg_main")
                                                 ? "logon_p_wg.jsp"
                                                 : "logon_p_gm.jsp")
                                                 );

    l_form.add(       new wds_text     (l_form, false, "User ID",  "logon_name",     "", true, 30, 50));
    wds_element l_e = null;
    l_form.add( l_e = new wds_pass     (l_form, false, "Password", "logon_password", "", true, 30, 50));
    l_e.setHelpText( "Passwords are Case Sensitive");
    
    l_form.setSubmitButtonText( "Logon");

    l_form.add( new wds_hidden( l_form, "frm_is_major", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_minor", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav2", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav4up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_navonly", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav6", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_nav6up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_gecko", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie4up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie5_5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie5up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie5_5up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie6", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_ie6up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aol", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aol3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aol4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aol5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aol6", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera2", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_opera5up", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_webtv", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_TVNavigator", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_AOLTV", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hotjava", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hotjava3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hotjava3up", ""));

    l_form.add( new wds_hidden( l_form, "frm_is_js", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win95", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win16", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win31", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_winme", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win2k", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win98", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_winnt", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_win32", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_os2", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_mac", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_mac68k", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_macppc", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_sun", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_sun4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_sun5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_suni86", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_irix", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_irix5", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_irix6", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hpux", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hpux9", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_hpux10", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aix", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aix1", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aix2", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aix3", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_aix4", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_linux", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_sco", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_unixware", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_mpras", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_reliant", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_dec", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_sinix", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_freebsd", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_bsd", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_unix", ""));
    l_form.add( new wds_hidden( l_form, "frm_is_vms", ""));

    l_form.render_all();
    
    l_out.add_skin();
}
catch( Exception e)
{
    if( wds_properties.GetProperties().show_unknown_exceptions())
    {
        l_out.println( "<h2>Exception</h2>");
        l_out.println( "<h4>Cause: " + (e.getMessage() == null ? "** NONE PROVIDED ** " : e.getMessage()) + "</h4>");
        l_out.println( "<pre>");
        l_out.dumpStackTrace( e);
        l_out.println( "</pre>");
    }
    else
        l_out.println( "<h1>Application Exception</h1>"
                     + "<h4>Contact your system administrator</h4>");
    wds_properties.GetProperties().process_exception_email( e, "logon");
}
%>
