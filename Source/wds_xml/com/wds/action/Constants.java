/**************************************************************
* Encryption
* ---------------
*
* Author       :- Archway Marketing Services
*
* Date Created :- Wednesday, January 28, 2004
*
* Description  :- demonstrate crypting and decrypting
*
* Change Date  :- Wednesday, January 28, 2004
*
* Version      :- 1.0
**************************************************************/


package com.wds.utils;


public class Constants {
    //public static byte[] salt = { (byte)0xc7, (byte)0x73, (byte)0x21, (byte)0x8c,
    //                              (byte)0x7e, (byte)0xc8, (byte)0xee, (byte)0x99 };
    public static byte[] salt = { (byte)0x67, (byte)0x7b, (byte)0xa1, (byte)0x85,
                                  (byte)0x6b, (byte)0xd1, (byte)0xfe, (byte)0x91 };
    public static int count = 23;
    public static char[] encryptionPassword = "The encryption password must be very long and verbose in order to be unbreakable".toCharArray();
    public static String algorithm = "PBEWithMD5AndDES";

}
