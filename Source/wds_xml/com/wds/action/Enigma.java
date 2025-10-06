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

import java.io.ByteArrayOutputStream;
import java.io.IOException;

import javax.crypto.*;
import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.*;
import com.sun.crypto.provider.*;

import java.security.*;
import java.security.NoSuchAlgorithmException;
import java.security.spec.InvalidKeySpecException;
import java.security.InvalidKeyException;
import java.security.InvalidAlgorithmParameterException;


/**
 *
 *
 *
 *  TODO: Add methods to encrypt objects other than char arrays.
 */
public class Enigma {
    private PBEKeySpec encPass;

    /** Creates a new instance of EncryptionMachine */
    public Enigma() {
        Provider sunJCE = new com.sun.crypto.provider.SunJCE();
        Security.addProvider(sunJCE);

        // set the encryption password.  Must have this class in order to decrypt the password.
        this.encPass = new PBEKeySpec(Constants.encryptionPassword);
    }


    public byte[] encryptPassword(byte[] input) {
        Cipher pbeCipher = getCipher(Cipher.ENCRYPT_MODE);
        try {
            return pbeCipher.doFinal(input);
        } catch (IllegalBlockSizeException illegalBlockSz) {
            System.out.println("Illegal Block Size");
        } catch (BadPaddingException badPad) {
            System.out.println("BadPaddingException thrown");
        }
        return null;
    }

    /** Instead of simply returning an encrypted string of text
     *  this method will return a hex variation of the encrypted
     *  string.
     *
     *  @param input A byte array containing the password to be
     */
    public String encryptWebPassword(byte[] input) {
        byte[] encodedPassword = encryptPassword(input);
        String output = bytesToHex(encodedPassword);
        /*
        StringBuffer output = new StringBuffer();
        for(int i = 0; i < encodedPassword.length; i++) {
            byte b = encodedPassword[i];
            output.append(byteToHex(b)).append("|");
        }
        */
        return output;
    }

    public byte[] decryptPassword(byte[] input) {
        Cipher pbeCipher = getCipher(Cipher.DECRYPT_MODE);
        try {
            return pbeCipher.doFinal(input);
        } catch (IllegalBlockSizeException illegalBlockSz) {
            System.out.println("Illegal Block Size");
        } catch (BadPaddingException badPad) {
            System.out.println("BadPaddingException thrown");
        }
        return null;
    }

    public String decryptWebPassword(String input) throws IOException {
        //return the hex string to it's byte form
        byte[] b = hexToByteArray(input);
        byte[] output = decryptPassword(b);
        ByteArrayOutputStream bos = new ByteArrayOutputStream();
        try {
            bos.write(output);
        } catch (IOException ioEx) {
            throw new IOException("Unable to write bytes to output stream.");
        }

        return bos.toString();
    }

    private Cipher getCipher(int mode) {
        try {
            PBEParameterSpec pbeParamSpec;
            SecretKeyFactory keyFac;

            // Create PBE parameter set
            pbeParamSpec = new PBEParameterSpec(Constants.salt, Constants.count);
            //set up algorithm

            keyFac = SecretKeyFactory.getInstance(Constants.algorithm, "SunJCE");
            SecretKey pbeKey = keyFac.generateSecret(this.encPass);
            //create Cipher
            Cipher pbeCipher = Cipher.getInstance(Constants.algorithm);
            pbeCipher.init(mode, pbeKey, pbeParamSpec);
            return pbeCipher;
        } catch (NoSuchAlgorithmException nsAlgEx) {
            System.out.println("NoSuchAlgorithmException thrown: " + nsAlgEx.toString());
        } catch (NoSuchProviderException nsProvEx) {
            System.out.println("NoSuchProviderException thrown: " + nsProvEx.toString());
        } catch (InvalidKeySpecException invalidKeySpec) {
            System.out.println("InvalidKeySpecException thrown: " + invalidKeySpec.toString());
        } catch (InvalidKeyException invalidKey) {
            System.out.println("InvalidKeyException thrown: " + invalidKey.toString());
        } catch (InvalidAlgorithmParameterException iape) {
            System.out.println("InvalidAlgorithmParameterException thrown: " + iape.toString());
        } catch (NoSuchPaddingException nsPad) {
            System.out.println("NoSuchPaddingException thrown: " + nsPad.toString());
        }
        return null;
    }

    /**
    * Convenience method to convert an int to a hex char.
    *
    * @param i the int to convert
    * @return char the converted char
    */
    private char toHexChar(int i)
    {
        if ((0 <= i) && (i <= 9 ))
        return (char)('0' + i);
        else
        return (char)('a' + (i-10));
    }


    /**
    * Convenience method to convert a byte to a hex string.
    *
    * @param data the byte to convert
    * @return String the converted byte
    */
    private String byteToHex(byte data)
    {
        StringBuffer buf = new StringBuffer();
        buf.append(toHexChar((data>>>4)&0x0F));
        buf.append(toHexChar(data&0x0F));
        return buf.toString();
    }

    /**
    * Convenience method to convert a byte array to a hex string.
    *
    * @param data the byte[] to convert
    * @return String the converted byte[]
    */
    private String bytesToHex(byte[] data) {
        StringBuffer buf = new StringBuffer();
        for ( int i = 0; i < data.length; i++ ) {
            buf.append( byteToHex(data[i]) );
        }
        return(buf.toString());
    }

    public byte[] hexToByteArray(String string) throws NumberFormatException {
        byte[] bytes = new byte[string.length()/2];
        for (int i = 0; i < bytes.length; i++) {
          bytes[i] = (byte) Integer.parseInt(string.substring(i*2, (i*2) + 2), 16);
        }
        return bytes;
    }


}
