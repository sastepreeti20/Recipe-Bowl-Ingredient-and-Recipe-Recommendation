package org.apache.commons.math3.linear;

import com.db.conn.ConnectionProvider;

import java.io.File;
import java.io.FileNotFoundException;
import java.util.Scanner;

public class RemoveStopwords {

    static int maxno;
    public static String slang = null;
 
    @SuppressWarnings("resource")
     public static String RemoveWords(String data) throws FileNotFoundException {
        boolean flag = false;
        Scanner sc;

        StringBuilder sb = new StringBuilder();

        String[] tokens = data.split("\\P{Alpha}+");// \\p is use for space and
        // {Alpha for (')eg it's}

        for (String s : tokens) {
            sc = new Scanner(new File(ConnectionProvider.stopwordspath));

            while (sc.hasNext()) {
                if (sc.next().toLowerCase().equals(s.toLowerCase())) {
                    flag = true;
                    break;
                } else {
                    flag = false;
                }
            }
            if (flag == false) {

                sb.append(s + ",");
            }
        }
        return sb.toString();
    }
    @SuppressWarnings("resource")
	public static int negativetopics(String data) throws FileNotFoundException {
        boolean flag = false;
        Scanner sc;
        int a = 1;
       
        String[] tokens = data.split("\\P{Alpha}+");// \\p is use for space and
        // {Alpha for (')eg it's}

        for (String s : tokens) {
            sc = new Scanner(new File(ConnectionProvider.negative));

            while (sc.hasNext()) {
                String word = sc.next();
                if (word.toLowerCase().equals(s.toLowerCase())) {
                    flag = true;
                    a++;
                  
                } else {
                    flag = false;
                }
            }
            if (flag == false) {

                //sb.append(a);
            }
        }
        return a;
    }

    @SuppressWarnings("resource")
	public static int positivetopics(String data) throws FileNotFoundException {
        boolean flag = false;
        Scanner sc;
        int a = 1;

        String[] tokens = data.split("\\P{Alpha}+");// \\p is use for space and
        // {Alpha for (')eg it's}

        for (String s : tokens) {
            sc = new Scanner(new File(ConnectionProvider.positive));

            while (sc.hasNext()) {
                String word = sc.next();
                if (word.toLowerCase().equals(s.toLowerCase())) {
                    flag = true;
                    a++;
                    break;
                } else {
                    flag = false;
                }
            }
            if (flag == false) {

                //sb.append(a);
            }
        }
        return a;
    } 
}
