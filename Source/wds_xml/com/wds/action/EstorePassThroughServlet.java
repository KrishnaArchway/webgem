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

/**
 *@created            July 7, 2005
 *@author             fobarbe0 
 *@version            1.0
 */
public class EstorePassThroughServlet extends HttpServlet {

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
        //grabs the eStore session loginID and password and sends them to the login handler
        String loginId           = (String)session.getAttribute("loginID");
        String password          = (String)session.getAttribute("password");
        //cat.debug("loginId='"+ loginId +"'");
        //cat.debug("password='"+ password +"'");
        req.setAttribute("LOGON_NAME", loginId);
        req.setAttribute("LOGON_PASSWORD", password);
        String url               = "/logon_p.jsp";
        RequestDispatcher rd = getServletContext().getRequestDispatcher(url);
        rd.forward(request, response);res.setStatus(res.SC_MOVED_PERMANENTLY);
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
