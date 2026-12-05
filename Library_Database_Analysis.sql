Microsoft Windows [Version 10.0.26300.9711]
(c) Microsoft Corporation. All rights reserved.

C:\Users\dudam>echo %USERNAME%
dudam

C:\Users\dudam>echo %USERPROFILE%
C:\Users\dudam

C:\Users\dudam>mkdir C:\Library_Dataset

C:\Users\dudam>C:\Library_Dataset
'C:\Library_Dataset' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>dir C:\Library_Dataset
 Volume in drive C is Windows
 Volume Serial Number is D822-BCAE

 Directory of C:\Library_Dataset

05-12-2026  16:34    <DIR>          .
               0 File(s)              0 bytes
               1 Dir(s)  38,144,335,872 bytes free

C:\Users\dudam>mysql --local-infile=1 -u root -p
Enter password: ******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 11
Server version: 8.0.40 MySQL Community Server - GPL

Copyright (c) 2000, 2024, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE IF NOT EXISTS LibraryDB;
Query OK, 1 row affected, 1 warning (0.02 sec)

mysql>
mysql> USE LibraryDB;
Database changed
mysql> SHOW TABLES;
+---------------------+
| Tables_in_librarydb |
+---------------------+
| tbl_book            |
| tbl_book_authors    |
| tbl_book_copies     |
| tbl_book_loans      |
| tbl_borrower        |
| tbl_library_branch  |
| tbl_publisher       |
+---------------------+
7 rows in set (0.03 sec)

mysql> LOAD DATA LOCAL INFILE 'C:/Library_Dataset/publisher.csv'
    -> INTO TABLE tbl_publisher
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS;
ERROR 2 (HY000): File 'C:\Library_Dataset\publisher.csv' not found (OS errno 2 - No such file or directory)
mysql> exit;
Bye

C:\Users\dudam>dir C:\Library_Dataset
 Volume in drive C is Windows
 Volume Serial Number is D822-BCAE

 Directory of C:\Library_Dataset

05-12-2026  16:34    <DIR>          .
               0 File(s)              0 bytes
               1 Dir(s)  37,396,205,568 bytes free

C:\Users\dudam>where /r "%USERPROFILE%" publisher.csv
^C
C:\Users\dudam>
C:\Users\dudam>\
'\' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>
C:\Users\dudam>LOAD DATA LOCAL INFILE '"C:\Users\dudam\OneDrive\Desktop\Library_Dataset"'
'LOAD' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>INTO TABLE tbl_publisher
'INTO' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>FIELDS TERMINATED BY ','
'FIELDS' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>ENCLOSED BY '"'
'ENCLOSED' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>LINES TERMINATED BY '\r\n'
'LINES' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>IGNORE 1 ROWS;LOAD DATA LOCAL INFILE '"C:\Users\dudam\OneDrive\Desktop\Library_Dataset"'
'IGNORE' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>INTO TABLE tbl_publisher
'INTO' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>FIELDS TERMINATED BY ','
'FIELDS' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>ENCLOSED BY '"'
'ENCLOSED' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>LINES TERMINATED BY '\r\n'
'LINES' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>IGNORE 1 ROWS;
'IGNORE' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>LOAD DATA LOCAL INFILE 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/publisher.csv'
'LOAD' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>INTO TABLE tbl_publisher
'INTO' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>FIELDS TERMINATED BY ','
'FIELDS' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>ENCLOSED BY '"'
'ENCLOSED' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>LINES TERMINATED BY '\r\n'
'LINES' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>IGNORE 1 ROWS;
'IGNORE' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\dudam>mysql --local-infile=1 -u root -p
Enter password: ******
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 12
Server version: 8.0.40 MySQL Community Server - GPL

Copyright (c) 2000, 2024, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> CREATE DATABASE IF NOT EXISTS LibraryDB;
Query OK, 1 row affected, 1 warning (0.00 sec)

mysql>
mysql> USE LibraryDB;
Database changed
mysql> LOAD DATA LOCAL INFILE 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/publisher.csv'
    -> INTO TABLE tbl_publisher
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS;
Query OK, 16 rows affected (0.02 sec)
Records: 16  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_publisher;
+---------------------------+------------------------------------------------------------------------------+--------------------------+
| publisher_PublisherName   | publisher_PublisherAddress                                                   | publisher_PublisherPhone |
+---------------------------+------------------------------------------------------------------------------+--------------------------+
| Alfred A. Knopf           | The Knopf Doubleday Group Domestic Rights, 1745 Broadway, New York, NY 10019 | 212-940-7390             |
| Bantam                    | 375 Hudson Street, New York, NY 10014                                        | 212-366-2000             |
| Bloomsbury                | Bloomsbury Publishing Inc., 1385 Broadway, 5th Floor, New York, NY 10018     | 212-419-5300             |
| Chalto & Windus           | 375 Hudson Street, New York, NY 10014                                        | 212-366-2000             |
| Chilton Books             | Not Available                                                                | Not Available            |
| DAW Books                 | 375 Hudson Street, New York, NY 10014                                        | 212-366-2000             |
| George Allen & Unwin      | 83 Alexander Ln, Crows Nest NSW 2065, Australia                              | -8466                    |
| Harcourt Brace Jovanovich | 3 Park Ave, New York, NY 10016                                               | 212-420-5800             |
| Harper and Row            | HarperCollins Publishers, 195 Broadway, New York, NY 10007                   | 212-207-7000             |
| Pan Books                 | 175 Fifth Avenue, New York, NY 10010                                         | 646-307-5745             |
| Picador USA               | 175 Fifth Avenue, New York, NY 10010                                         | 646-307-5745             |
| Scholastic                | 557 Broadway, New York, NY 10012                                             | 800-724-6527             |
| Shinchosa                 | Oga Bldg. 8, 2-5-4 Sarugaku-cho, Chiyoda-ku, Tokyo 101-0064 Japan            | -12006                   |
| Signet Books              | 375 Hudson Street, New York, NY 10014                                        | 212-366-2000             |
| Viking                    | 375 Hudson Street, New York, NY 10014                                        | 212-366-2000             |
| W.W. Norton               | W. W. Norton & Company, Inc., 500 Fifth Avenue, New York, New York 10110     | 212-354-5500             |
+---------------------------+------------------------------------------------------------------------------+--------------------------+
16 rows in set (0.00 sec)

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/books.csv'
    -> INTO TABLE tbl_book
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (book_BookID, book_Title, book_PublisherName);
Query OK, 20 rows affected (0.03 sec)
Records: 20  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_book;
+-------------+-------------------------------------------------+---------------------------+
| book_BookID | book_Title                                      | book_PublisherName        |
+-------------+-------------------------------------------------+---------------------------+
|           1 | The Name of the Wind                            | DAW Books                 |
|           2 | It                                              | Viking                    |
|           3 | The Green Mile                                  | Signet Books              |
|           4 | Dune                                            | Chilton Books             |
|           5 | The Hobbit                                      | George Allen & Unwin      |
|           6 | Eragon                                          | Alfred A. Knopf           |
|           7 | A Wise Mans Fear                                | DAW Books                 |
|           8 | Harry Potter and the Philosophers Stone         | Bloomsbury                |
|           9 | Hard Boiled Wonderland and The End of the World | Shinchosa                 |
|          10 | The Giving Tree                                 | Harper and Row            |
|          11 | The Hitchhikers Guide to the Galaxy             | Pan Books                 |
|          12 | Brave New World                                 | Chalto & Windus           |
|          13 | The Princess Bride                              | Harcourt Brace Jovanovich |
|          14 | Fight Club                                      | W.W. Norton               |
|          15 | Holes                                           | Scholastic                |
|          16 | Harry Potter and the Chamber of Secrets         | Bloomsbury                |
|          17 | Harry Potter and the Prisoner of Azkaban        | Bloomsbury                |
|          18 | The Fellowship of the Ring                      | George Allen & Unwin      |
|          19 | A Game of Thrones                               | Bantam                    |
|          20 | The Lost Tribe                                  | Picador USA               |
+-------------+-------------------------------------------------+---------------------------+
20 rows in set (0.00 sec)

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/authors.csv'
    -> INTO TABLE tbl_book_authors
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (book_authors_BookID, book_authors_AuthorName);
Query OK, 0 rows affected (0.02 sec)
Records: 0  Deleted: 0  Skipped: 0  Warnings: 0

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/library branch.csv'
    -> INTO TABLE tbl_library_branch
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (library_branch_BranchName, library_branch_BranchAddress);
Query OK, 4 rows affected (0.02 sec)
Records: 4  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_library_branch;
+-------------------------+---------------------------+------------------------------+
| library_branch_BranchID | library_branch_BranchName | library_branch_BranchAddress |
+-------------------------+---------------------------+------------------------------+
|                       1 | Sharpstown                | 32 Corner Road               |
|                       2 | Central                   | 491 3rd Street               |
|                       3 | Saline                    | 40 State Street              |
|                       4 | Ann Arbor                 | 101 South University         |
+-------------------------+---------------------------+------------------------------+
4 rows in set (0.00 sec)

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/book copies.csv'
    -> INTO TABLE tbl_book_copies
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (book_copies_BookID, book_copies_BranchID, book_copies_No_Of_Copies);
Query OK, 0 rows affected (0.02 sec)
Records: 0  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_book_copies;
Empty set (0.00 sec)

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/borrower.csv'
    -> INTO TABLE tbl_borrower
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS;
Query OK, 8 rows affected (0.02 sec)
Records: 8  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_borrower;
+-----------------+-----------------------+----------------------------------------+------------------------+
| borrower_CardNo | borrower_BorrowerName | borrower_BorrowerAddress               | borrower_BorrowerPhone |
+-----------------+-----------------------+----------------------------------------+------------------------+
|             100 | Joe Smith             | 1321 4th Street, New York, NY 10014    | 212-312-1234           |
|             101 | Jane Smith            | 1321 4th Street, New York, NY 10014    | 212-931-4124           |
|             102 | Tom Li                | 981 Main Street, Ann Arbor, MI 48104   | 734-902-7455           |
|             103 | Angela Thompson       | 2212 Green Avenue, Ann Arbor, MI 48104 | 313-591-2122           |
|             104 | Harry Emnace          | 121 Park Drive, Ann Arbor, MI 48104    | 412-512-5522           |
|             105 | Tom Haverford         | 23 75th Street, New York, NY 10014     | 212-631-3418           |
|             106 | Haley Jackson         | 231 52nd Avenue New York, NY 10014     | 212-419-9935           |
|             107 | Michael Horford       | 653 Glen Avenue, Ann Arbor, MI 48104   | 734-998-1513           |
+-----------------+-----------------------+----------------------------------------+------------------------+
8 rows in set (0.00 sec)

mysql> LOAD DATA LOCAL INFILE
    -> 'C:/Users/dudam/OneDrive/Desktop/Library_Dataset/book loans.csv'
    -> INTO TABLE tbl_book_loans
    -> FIELDS TERMINATED BY ','
    -> ENCLOSED BY '"'
    -> LINES TERMINATED BY '\r\n'
    -> IGNORE 1 ROWS
    -> (book_loans_BookID, book_loans_BranchID, book_loans_CardNo, book_loans_DateOut, book_loans_DueDate);
Query OK, 0 rows affected (0.03 sec)
Records: 0  Deleted: 0  Skipped: 0  Warnings: 0

mysql> SELECT * FROM tbl_book_loans;
Empty set (0.00 sec)

mysql> USE LibraryDB;
Database changed
mysql>
mysql> SHOW TABLES;
+---------------------+
| Tables_in_librarydb |
+---------------------+
| tbl_book            |
| tbl_book_authors    |
| tbl_book_copies     |
| tbl_book_loans      |
| tbl_borrower        |
| tbl_library_branch  |
| tbl_publisher       |
+---------------------+
7 rows in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_publisher;
+----------+
| COUNT(*) |
+----------+
|       16 |
+----------+
1 row in set (0.02 sec)

mysql> SELECT COUNT(*) FROM tbl_book;
+----------+
| COUNT(*) |
+----------+
|       20 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_book_authors;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_library_branch;
+----------+
| COUNT(*) |
+----------+
|        4 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_book_copies;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_borrower;
+----------+
| COUNT(*) |
+----------+
|        8 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT COUNT(*) FROM tbl_book_loans;
+----------+
| COUNT(*) |
+----------+
|        0 |
+----------+
1 row in set (0.00 sec)

mysql> SELECT SUM(bc.book_copies_No_Of_Copies) AS Total_Copies
    -> FROM tbl_book_copies bc
    -> JOIN tbl_book b
    -> ON bc.book_copies_BookID = b.book_BookID
    -> JOIN tbl_library_branch lb
    -> ON bc.book_copies_BranchID = lb.library_branch_BranchID
    -> WHERE b.book_Title = 'The Lost Tribe'
    -> AND lb.library_branch_BranchName = 'Sharpstown';
+--------------+
| Total_Copies |
+--------------+
|         NULL |
+--------------+
1 row in set (0.00 sec)

mysql> SELECT
    -> lb.library_branch_BranchName,
    -> COALESCE(SUM(bc.book_copies_No_Of_Copies),0) AS Total_Copies
    -> FROM tbl_library_branch lb
    -> LEFT JOIN tbl_book_copies bc
    -> ON lb.library_branch_BranchID = bc.book_copies_BranchID
    -> LEFT JOIN tbl_book b
    -> ON bc.book_copies_BookID = b.book_BookID
    -> AND b.book_Title = 'The Lost Tribe'
    -> GROUP BY lb.library_branch_BranchID,
    -> lb.library_branch_BranchName;
+---------------------------+--------------+
| library_branch_BranchName | Total_Copies |
+---------------------------+--------------+
| Sharpstown                |            0 |
| Central                   |            0 |
| Saline                    |            0 |
| Ann Arbor                 |            0 |
+---------------------------+--------------+
4 rows in set (0.01 sec)

mysql> SELECT br.borrower_BorrowerName
    -> FROM tbl_borrower br
    -> LEFT JOIN tbl_book_loans bl
    -> ON br.borrower_CardNo = bl.book_loans_CardNo
    -> WHERE bl.book_loans_CardNo IS NULL;
+-----------------------+
| borrower_BorrowerName |
+-----------------------+
| Joe Smith             |
| Jane Smith            |
| Tom Li                |
| Angela Thompson       |
| Harry Emnace          |
| Tom Haverford         |
| Haley Jackson         |
| Michael Horford       |
+-----------------------+
8 rows in set (0.00 sec)

mysql> SELECT
    -> b.book_Title,
    -> br.borrower_BorrowerName,
    -> br.borrower_BorrowerAddress
    -> FROM tbl_book_loans bl
    -> JOIN tbl_book b
    -> ON bl.book_loans_BookID = b.book_BookID
    -> JOIN tbl_borrower br
    -> ON bl.book_loans_CardNo = br.borrower_CardNo
    -> JOIN tbl_library_branch lb
    -> ON bl.book_loans_BranchID = lb.library_branch_BranchID
    -> WHERE lb.library_branch_BranchName = 'Sharpstown'
    -> AND bl.book_loans_DueDate = '2018-02-03';
Empty set (0.00 sec)

mysql> SELECT
    -> lb.library_branch_BranchName,
    -> COUNT(bl.book_loans_LoansID) AS Total_Books_Loaned
    -> FROM tbl_library_branch lb
    -> LEFT JOIN tbl_book_loans bl
    -> ON lb.library_branch_BranchID = bl.book_loans_BranchID
    -> GROUP BY lb.library_branch_BranchID,
    -> lb.library_branch_BranchName;
+---------------------------+--------------------+
| library_branch_BranchName | Total_Books_Loaned |
+---------------------------+--------------------+
| Sharpstown                |                  0 |
| Central                   |                  0 |
| Saline                    |                  0 |
| Ann Arbor                 |                  0 |
+---------------------------+--------------------+
4 rows in set (0.00 sec)

mysql> SELECT
    -> br.borrower_BorrowerName,
    -> br.borrower_BorrowerAddress,
    -> COUNT(bl.book_loans_LoansID) AS Total_Books
    -> FROM tbl_borrower br
    -> JOIN tbl_book_loans bl
    -> ON br.borrower_CardNo = bl.book_loans_CardNo
    -> GROUP BY
    -> br.borrower_CardNo,
    -> br.borrower_BorrowerName,
    -> br.borrower_BorrowerAddress
    -> HAVING COUNT(bl.book_loans_LoansID) > 5;
Empty set (0.00 sec)

mysql> SELECT
    -> b.book_Title,
    -> SUM(bc.book_copies_No_Of_Copies) AS Total_Copies
    -> FROM tbl_book b
    -> JOIN tbl_book_authors ba
    -> ON b.book_BookID = ba.book_authors_BookID
    -> JOIN tbl_book_copies bc
    -> ON b.book_BookID = bc.book_copies_BookID
    -> JOIN tbl_library_branch lb
    -> ON bc.book_copies_BranchID = lb.library_branch_BranchID
    -> WHERE ba.book_authors_AuthorName = 'Stephen King'
    -> AND lb.library_branch_BranchName = 'Central'
    -> GROUP BY b.book_BookID, b.book_Title;
Empty set (0.00 sec)