package com.wds.utils;


//=============================================================================
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
// IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPORTS  IMPO
//=============================================================================


//=============================================================================
// Main Class
//=============================================================================
public class wds_mail_attachment
{
    public wds_mail_attachment( String a_fileName
                              , String a_mimeType)
    {
        m_fileName = a_fileName;
        m_mimeType = a_mimeType;
    }
    public String fileName() { return m_fileName; }
    public String mimeType() { return m_mimeType; }
    private String m_fileName = "";
    private String m_mimeType = "";
}
