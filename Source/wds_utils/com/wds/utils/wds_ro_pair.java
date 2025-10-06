package com.wds.utils;


public class wds_ro_pair
{
    private String m_first;
    private String m_second;

    public wds_ro_pair( String a_first, String a_second)
    {
        m_first  = a_first;
        m_second = a_second;
    }

    public String first()
    { return m_first; }

    public String second()
    { return m_second; }
}
