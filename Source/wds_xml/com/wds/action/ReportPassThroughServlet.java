/*
 *  Created on Jun 9, 2005
 *
 *  TODO To change the template for this generated file go to
 *  Window - Preferences - Java - Code Style - Code Templates
 */
package com.wds.action;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletConfig;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.xml.parsers.ParserConfigurationException;

import com.wds.utils.wds_stream_exception;
import com.wds.xml.wds_xml_session;

/**
 *@author             Erickso0 TODO To change the template for this generated
 *      type comment go to Window - Preferences - Java - Code Style - Code
 *      Templates
 *@version            $LastChangedRevision$
 */
public class ReportPassThroughServlet extends HttpServlet {

    /**
     *  Description of the Method
     *
     *@param  config                Description of the Parameter
     *@exception  ServletException  Description of the Exception
     */
    public void init(ServletConfig config) throws ServletException {
        super.init(config);
    }


    /**
     *  Gets the servletInfo attribute of the ReportPassThroughServlet object
     *
     *@return    The servletInfo value
     */
    public java.lang.String getServletInfo() {
        return super.getServletInfo();
    }


    /**
     *  Description of the Method
     *
     *@param  request               Description of the Parameter
     *@param  response              Description of the Parameter
     *@exception  ServletException  Description of the Exception
     *@exception  IOException       Description of the Exception
     */
    public void service(ServletRequest request, ServletResponse response)
             throws ServletException, IOException {
        HttpServletRequest req   = (HttpServletRequest)request;
        HttpServletResponse res  = (HttpServletResponse)response;
        HttpSession session      = req.getSession(true);
        //wds_xml_session session = null;
        String loginId           = (String)session.getAttribute("user_id");
        String password          = (String)session.getAttribute("user_pw");
        String loginURL          = (String)req.getParameter("loginURL");
        String reportURL         = (String)req.getParameter("reportURL");
        req.setAttribute("psPassword", password);
        req.setAttribute("psUserID", loginId);
        String url               = loginURL + "?psURL=" + reportURL + "&psPassword=" + password + "&psUserID=" + loginId;
        res.setStatus(res.SC_MOVED_PERMANENTLY);
        res.setHeader("Location", res.encodeRedirectURL(url));
        res.sendRedirect(res.encodeRedirectURL(url));
    }


    /**
     *  Description of the Method
     */
    public void destroy() {
        super.destroy();
    }


    /**
     *  Description of the Method
     *
     *@param  request               Description of the Parameter
     *@param  response              Description of the Parameter
     *@exception  ServletException  Description of the Exception
     *@exception  IOException       Description of the Exception
     */
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response) throws ServletException, IOException {
        this.service(request, response);
    }


    /**
     *  Description of the Method
     *
     *@param  request               Description of the Parameter
     *@param  response              Description of the Parameter
     *@exception  ServletException  Description of the Exception
     *@exception  IOException       Description of the Exception
     */
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response) throws ServletException, IOException {
        this.service(request, response);
    }
}

