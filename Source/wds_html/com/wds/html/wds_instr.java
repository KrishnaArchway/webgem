package com.wds.html;


import com.wds.utils.wds_stream_exception;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================
import com.wds.utils.wds_stream;

import java.io.*;
import java.util.*;


/**
 * This class embodies the concept of instructions for the La-Z-Boy
 * appliation by providing a common HTML style based output for
 * comments.
 */
public class wds_instr
{
    //=========================================================================
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    // PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC  PUBLIC
    //=========================================================================
    /**
     * Constructor
     *
     * @param a_out The wds_stream object that we will render the instructions to
     */
    public wds_instr ( wds_stream a_out)
    {
        m_inst = new LinkedList();
        m_out  = a_out;
    }

    /**
     * Add an text instruction to this instruction list.
     *
     * @param a_inst  The actual text instruction.
     */
    public void addInstruction( String a_inst)
    {
        m_inst.add( m_inst.size(), (Object)a_inst);
    }

    /**
     * The <b>HTML</b> rendering of the insructions to present a consistant
     * look and feel for <em>all</em> instructions
     */
    public void render()
    throws wds_stream_exception
    {
        m_out.println( "<div class=\"cat-instructions\">");
        for( int i = 0; i < m_inst.size(); i++)
        {
            String l_inst = (String)m_inst.get( i);

            m_out.println( "    <table class=\"inst-table\"><tr><td class=\"inst-arrow-cell\">");
            m_out.println( "    	<img src=\"../images/icon_arrow_instruction.gif\"/>");
            m_out.println( "	</td><td class=\"inst-text-cell\">");
            m_out.println( "        " + l_inst);
            m_out.println( "    </td></tr></table>");
        }

        m_out.println( "</div>\n\n");
    }


    //=========================================================================
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    // PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE  PRIVATE
    //=========================================================================
    private LinkedList    m_inst;
    private wds_stream     m_out;
}
