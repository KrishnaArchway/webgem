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
 *@created            June 17, 2021
 *@author             csai 
 *@version            1.0
 */
public class HealthCheck extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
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
    private void healthService(ServletRequest request, ServletResponse response)
             throws ServletException, IOException {
    	
        response.getWriter().write("<html><body>Health is UP</body></html>");
        
    }
    
    
    /**
     *  Description of the Method
     */
    public void destroy() {
        super.destroy();
    }
    
    

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		this.healthService(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) 
			throws ServletException, IOException {
		this.healthService(request, response);
	}

}
