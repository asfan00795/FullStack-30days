Last login: Tue Dec 15 20:45:43 on console
asfanalikhan@Asfans-MacBook-Air ~ % mysql -u root -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 9
Server version: 9.7.4 MySQL Community Server - GPL

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> show databases;
+--------------------+
| Database           |
+--------------------+
| college_db         |
| information_schema |
| library_db         |
| LIBRARY_MNGMNT     |
| mysql              |
| performance_schema |
| student_db         |
| sys                |
+--------------------+
8 rows in set (0.009 sec)

mysql> use Library_db;
Reading table information for completion of table and column names
You can turn off this feature to get a quicker startup with -A

Database changed
mysql> show tables;
+----------------------+
| Tables_in_library_db |
+----------------------+
| books                |
| categories           |
| fines                |
| issues               |
| members              |
+----------------------+
5 rows in set (0.002 sec)

mysql> select *
    -> from books;
+---------+-------------+------------------+------------------+---------+--------------+------------------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies |
+---------+-------------+------------------+------------------+---------+--------------+------------------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |
+---------+-------------+------------------+------------------+---------+--------------+------------------+
4 rows in set (0.004 sec)

mysql> alter table books
    -> add column price int;
Query OK, 0 rows affected (0.016 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> insert into books(price)
    -> values
    -> (300),
    -> (350),
    -> (340),
    -> 450),
    -> ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '450),' at line 6
mysql> insert into books(price) values (300), (350), (340), (450);
ERROR 1364 (HY000): Field 'category_id' doesn't have a default value
mysql> desc books;
+------------------+--------------+------+-----+---------+----------------+
| Field            | Type         | Null | Key | Default | Extra          |
+------------------+--------------+------+-----+---------+----------------+
| book_id          | int          | NO   | PRI | NULL    | auto_increment |
| category_id      | int          | NO   | MUL | NULL    |                |
| title            | varchar(150) | NO   |     | NULL    |                |
| author           | varchar(100) | NO   |     | NULL    |                |
| isbn             | varchar(20)  | YES  | UNI | NULL    |                |
| total_copies     | int          | NO   |     | 1       |                |
| available_copies | int          | NO   |     | 1       |                |
| price            | int          | YES  |     | NULL    |                |
+------------------+--------------+------+-----+---------+----------------+
8 rows in set (0.007 sec)

mysql> select *
    -> from books;
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies | price |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |  NULL |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |  NULL |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |  NULL |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |  NULL |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
4 rows in set (0.000 sec)

mysql> insert into books(price)
    -> values
    -> (10);
ERROR 1364 (HY000): Field 'category_id' doesn't have a default value
mysql> insert into books(price) values (10,15);
ERROR 1136 (21S01): Column count doesn't match value count at row 1
mysql> insert into books(price) values (10);
ERROR 1364 (HY000): Field 'category_id' doesn't have a default value
mysql> INSERT INTO books
    -> (category_id, title, author, price)
    -> VALUES
    -> (1, 'Java', 'James Gosling', 100),
    -> (2, 'Python', 'Guido van Rossum', 200),
    -> (3, 'SQL', 'John Smith', 150);
Query OK, 3 rows affected (0.003 sec)
Records: 3  Duplicates: 0  Warnings: 0

mysql> select *
    -> from boosk;
ERROR 1146 (42S02): Table 'library_db.boosk' doesn't exist
mysql> select *
    -> from books;
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies | price |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |  NULL |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |  NULL |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |  NULL |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |  NULL |
|       5 |           1 | Java             | James Gosling    | NULL    |            1 |                1 |   100 |
|       6 |           2 | Python           | Guido van Rossum | NULL    |            1 |                1 |   200 |
|       7 |           3 | SQL              | John Smith       | NULL    |            1 |                1 |   150 |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
7 rows in set (0.000 sec)

mysql> select avg(price)
    -> from books;
+------------+
| avg(price) |
+------------+
|   150.0000 |
+------------+
1 row in set (0.004 sec)

mysql> select title
    -> from books
    -> where price >(select price from books);
ERROR 1242 (21000): Subquery returns more than 1 row
mysql> select title from books where price >(select avg(price) from books);
+--------+
| title  |
+--------+
| Python |
+--------+
1 row in set (0.001 sec)

mysql> select *
    -> from books;
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies | price |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |  NULL |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |  NULL |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |  NULL |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |  NULL |
|       5 |           1 | Java             | James Gosling    | NULL    |            1 |                1 |   100 |
|       6 |           2 | Python           | Guido van Rossum | NULL    |            1 |                1 |   200 |
|       7 |           3 | SQL              | John Smith       | NULL    |            1 |                1 |   150 |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
7 rows in set (0.000 sec)

mysql> select *
    -> from categories;
+-------------+-----------------+
| category_id | category_name   |
+-------------+-----------------+
|           3 | Database        |
|           1 | Java            |
|           2 | Python          |
|           4 | Web Development |
+-------------+-----------------+
4 rows in set (0.003 sec)

mysql> select title
    -> from books
    -> where category_id=(select category_id
    -> from categories
    -> where category_name='Database');
+------------------+
| title            |
+------------------+
| SQL Fundamentals |
| SQL              |
+------------------+
2 rows in set (0.001 sec)

mysql> select members
    -> ;
ERROR 1054 (42S22): Unknown column 'members' in 'field list'
mysql> select *
    -> from members;
+-----------+-------+-----------------+------------+-----------+-------------+
| member_id | name  | email           | phone      | address   | joined_date |
+-----------+-------+-----------------+------------+-----------+-------------+
|         1 | Rahul | rahul@gmail.com | 9876543210 | Ranchi    | 2026-12-12  |
|         2 | Amit  | amit@gmail.com  | 9876543211 | Patna     | 2026-12-12  |
|         3 | Priya | priya@gmail.com | 9876543212 | Bangalore | 2026-12-12  |
+-----------+-------+-----------------+------------+-----------+-------------+
3 rows in set (0.001 sec)

mysql> select *
    -> from members
    -> where member_id in (select member_id from issues);
+-----------+-------+-----------------+------------+---------+-------------+
| member_id | name  | email           | phone      | address | joined_date |
+-----------+-------+-----------------+------------+---------+-------------+
|         1 | Rahul | rahul@gmail.com | 9876543210 | Ranchi  | 2026-12-12  |
|         2 | Amit  | amit@gmail.com  | 9876543211 | Patna   | 2026-12-12  |
+-----------+-------+-----------------+------------+---------+-------------+
2 rows in set (0.005 sec)

mysql> select *
    -> from issues;
+----------+-----------+---------+------------+------------+-------------+--------+
| issue_id | member_id | book_id | issue_date | due_date   | return_date | status |
+----------+-----------+---------+------------+------------+-------------+--------+
|        1 |         1 |       1 | 2026-12-12 | 2026-12-25 | NULL        | ISSUED |
|        2 |         1 |       2 | 2026-12-12 | 2026-12-26 | NULL        | ISSUED |
|        3 |         2 |       3 | 2026-12-12 | 2026-12-27 | NULL        | ISSUED |
+----------+-----------+---------+------------+------------+-------------+--------+
3 rows in set (0.003 sec)

mysql> select name
    -> from members
    -> where member_id not in (select mamber_id from issues);
ERROR 1054 (42S22): Unknown column 'mamber_id' in 'field list'
mysql> select name from members where member_id not in (select member_id from issues);
+-------+
| name  |
+-------+
| Priya |
+-------+
1 row in set (0.001 sec)

mysql> select m.name,m.member_id
    -> from members
    -> where (select count(*) from issues i where ;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 3
mysql> select m.name,m.meber_id
    -> from members m
    -> where (select count(*) from issues i where m.member_id=i.member_id);
ERROR 1054 (42S22): Unknown column 'm.meber_id' in 'field list'
mysql> select m.name,m.member_id from members m where (select count(*) from issues i where m.member_id=i.member_id);
+-------+-----------+
| name  | member_id |
+-------+-----------+
| Rahul |         1 |
| Amit  |         2 |
+-------+-----------+
2 rows in set (0.001 sec)

mysql> 
mysql> SELECT m.*
    -> FROM members m
    -> WHERE EXISTS (
    ->     SELECT 1
    ->     FROM issues i
    ->     WHERE i.member_id = m.member_id
    -> );
+-----------+-------+-----------------+------------+---------+-------------+
| member_id | name  | email           | phone      | address | joined_date |
+-----------+-------+-----------------+------------+---------+-------------+
|         1 | Rahul | rahul@gmail.com | 9876543210 | Ranchi  | 2026-12-12  |
|         2 | Amit  | amit@gmail.com  | 9876543211 | Patna   | 2026-12-12  |
+-----------+-------+-----------------+------------+---------+-------------+
2 rows in set (0.001 sec)

mysql> select m.*
    -> from members m
    -> where exists(
    -> select 1
    -> from issues
    -> from issues;
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'from issues' at line 6
mysql> select m.* from members m where exists( select 1 from issues i where m.member_id=i.member_id);
+-----------+-------+-----------------+------------+---------+-------------+
| member_id | name  | email           | phone      | address | joined_date |
+-----------+-------+-----------------+------------+---------+-------------+
|         1 | Rahul | rahul@gmail.com | 9876543210 | Ranchi  | 2026-12-12  |
|         2 | Amit  | amit@gmail.com  | 9876543211 | Patna   | 2026-12-12  |
+-----------+-------+-----------------+------------+---------+-------------+
2 rows in set (0.000 sec)

mysql> select m.name
    -> from members m
    -> where not exists (select 1 from issues i where m.member_id=i.member_id);
+-------+
| name  |
+-------+
| Priya |
+-------+
1 row in set (0.001 sec)

mysql> select 1
    -> from issues;
+---+
| 1 |
+---+
| 1 |
| 1 |
| 1 |
+---+
3 rows in set (0.000 sec)

mysql> create view mprice as 
    -> select max(price)
    -> from books;
Query OK, 0 rows affected (0.006 sec)

mysql> select *
    -> from mprice;
+------------+
| max(price) |
+------------+
|        200 |
+------------+
1 row in set (0.001 sec)

mysql> SHOW FULL TABLES
    -> WHERE TABLE_TYPE = 'VIEW';
+----------------------+------------+
| Tables_in_library_db | Table_type |
+----------------------+------------+
| mprice               | VIEW       |
+----------------------+------------+
1 row in set (0.001 sec)

mysql> DROP VIEW view_name;
ERROR 1051 (42S02): Unknown table 'library_db.view_name'
mysql> CREATE VIEW overdue_books AS
    -> SELECT
    ->     i.issue_id,
    ->     m.name AS member_name,
    ->     b.title AS book_title,
    ->     i.issue_date,
    ->     i.due_date,
    ->     DATEDIFF(CURDATE(), i.due_date) AS overdue_days
    -> FROM issues i
    -> INNER JOIN members m
    ->     ON i.member_id = m.member_id
    -> INNER JOIN books b
    ->     ON i.book_id = b.book_id
    -> WHERE i.return_date IS NULL
    -> AND i.due_date < CURDATE();
Query OK, 0 rows affected (0.007 sec)

mysql> select * from  overdue_books;
Empty set (0.001 sec)

mysql> select 8
    -> from overdue_books;
Empty set (0.001 sec)

mysql> select *
    -> from books 
    -> where titel="Java programming";
ERROR 1054 (42S22): Unknown column 'titel' in 'where clause'
mysql> select * from books  where title="Java programming";
Empty set (0.001 sec)

mysql> select 8
    -> ;
+---+
| 8 |
+---+
| 8 |
+---+
1 row in set (0.000 sec)

mysql> select 8
    -> from books;
+---+
| 8 |
+---+
| 8 |
| 8 |
| 8 |
| 8 |
| 8 |
| 8 |
| 8 |
+---+
7 rows in set (0.000 sec)

mysql> select *
    -> from books;
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies | price |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |  NULL |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |  NULL |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |  NULL |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |  NULL |
|       5 |           1 | Java             | James Gosling    | NULL    |            1 |                1 |   100 |
|       6 |           2 | Python           | Guido van Rossum | NULL    |            1 |                1 |   200 |
|       7 |           3 | SQL              | John Smith       | NULL    |            1 |                1 |   150 |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
7 rows in set (0.000 sec)

mysql> select *
    -> from books
    -> where title="Core Java";
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
| book_id | category_id | title     | author        | isbn    | total_copies | available_copies | price |
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java | James Gosling | ISBN001 |            5 |                5 |  NULL |
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
1 row in set (0.000 sec)

mysql> create index indx_book_title
    -> on books(title);
Query OK, 0 rows affected (0.021 sec)
Records: 0  Duplicates: 0  Warnings: 0

mysql> select *
    -> from books
    -> where title="Core Java";
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
| book_id | category_id | title     | author        | isbn    | total_copies | available_copies | price |
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java | James Gosling | ISBN001 |            5 |                5 |  NULL |
+---------+-------------+-----------+---------------+---------+--------------+------------------+-------+
1 row in set (0.001 sec)

mysql> select *
    -> from books
    -> where price=100;
+---------+-------------+-------+---------------+------+--------------+------------------+-------+
| book_id | category_id | title | author        | isbn | total_copies | available_copies | price |
+---------+-------------+-------+---------------+------+--------------+------------------+-------+
|       5 |           1 | Java  | James Gosling | NULL |            1 |                1 |   100 |
+---------+-------------+-------+---------------+------+--------------+------------------+-------+
1 row in set (0.000 sec)

mysql> SHOW INDEX FROM books;
+-------+------------+-----------------+--------------+-------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+
| Table | Non_unique | Key_name        | Seq_in_index | Column_name | Collation | Cardinality | Sub_part | Packed | Null | Index_type | Comment | Index_comment | Visible | Expression |
+-------+------------+-----------------+--------------+-------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+
| books |          0 | PRIMARY         |            1 | book_id     | A         |           7 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
| books |          0 | isbn            |            1 | isbn        | A         |           5 |     NULL |   NULL | YES  | BTREE      |         |               | YES     | NULL       |
| books |          1 | category_id     |            1 | category_id | A         |           4 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
| books |          1 | indx_book_title |            1 | title       | A         |           7 |     NULL |   NULL |      | BTREE      |         |               | YES     | NULL       |
+-------+------------+-----------------+--------------+-------------+-----------+-------------+----------+--------+------+------------+---------+---------------+---------+------------+
4 rows in set (0.005 sec)

mysql> EXPLAIN
    -> SELECT *
    -> FROM books
    -> WHERE title = 'Java Programming';
+--------------------------------------------------------------------------------------------------+
| EXPLAIN                                                                                          |
+--------------------------------------------------------------------------------------------------+
| -> Index lookup on books using indx_book_title (title = 'Java Programming')  (cost=0.35 rows=1)
 |
+--------------------------------------------------------------------------------------------------+
1 row in set (0.004 sec)

mysql> DELIMITER //
mysql> CREATE PROCEDURE get_all_books()
    -> BEGIN
    -> SELECT *
    -> FROM BOOKS;
    -> END//
Query OK, 0 rows affected (0.011 sec)

mysql> CALL get_all_books();
    -> ;
    -> DELIMITER //
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
| book_id | category_id | title            | author           | isbn    | total_copies | available_copies | price |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
|       1 |           1 | Core Java        | James Gosling    | ISBN001 |            5 |                5 |  NULL |
|       2 |           2 | Python Basics    | Guido van Rossum | ISBN002 |            4 |                4 |  NULL |
|       3 |           3 | SQL Fundamentals | John Smith       | ISBN003 |            3 |                3 |  NULL |
|       4 |           4 | HTML and CSS     | David Brown      | ISBN004 |            2 |                2 |  NULL |
|       5 |           1 | Java             | James Gosling    | NULL    |            1 |                1 |   100 |
|       6 |           2 | Python           | Guido van Rossum | NULL    |            1 |                1 |   200 |
|       7 |           3 | SQL              | John Smith       | NULL    |            1 |                1 |   150 |
+---------+-------------+------------------+------------------+---------+--------------+------------------+-------+
7 rows in set (0.005 sec)

Query OK, 0 rows affected (0.005 sec)

ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near ';
DELIMITER' at line 1
mysql> 
mysql> CREATE PROCEDURE get_all_books()
    -> BEGIN
    -> 
    ->     SELECT *
    ->     FROM books;
    -> 
    -> END //
ERROR 1304 (42000): PROCEDURE get_all_books already exists
mysql> 
mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE get_all_books()
    -> BEGIN
    -> 
    ->     SELECT *
    ->     FROM books;
    -> 
    -> END //
ERROR 1304 (42000): PROCEDURE get_all_books already exists
mysql> 
mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE get_all_books()
    -> BEGIN
    -> 
    ->     SELECT *
    ->     FROM books;
    -> 
    -> END //
ERROR 1304 (42000): PROCEDURE get_all_books already exists
mysql> 
mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE get_books()
    -> BEGIN
    -> 
    ->     SELECT *
    ->     FROM books;
    -> 
    -> END //
Query OK, 0 rows affected (0.002 sec)

mysql> 
mysql> CALL get_books();
    -> ;;;
    -> ^C
mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE GetAllStudents()
    -> BEGIN
    ->     SELECT * FROM students;
    -> END //
Query OK, 0 rows affected (0.006 sec)

mysql> 
mysql> DELIMITER ;
mysql> CALL GetAllStudents();
ERROR 1146 (42S02): Table 'library_db.students' doesn't exist
mysql> Select *
    -> from students;
ERROR 1146 (42S02): Table 'library_db.students' doesn't exist
mysql> CREATE PROCEDURE GetAllStudents() BEGIN     SELECT * FROM Students; END//
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near '' at line 1
    -> ^C
mysql> ```sql
    `> DELIMITER //
    `> 
    `> CREATE PROCEDURE GetStudents()
    `> BEGIN
    `>     SELECT * FROM Students;
    `> END //
    `> 
    `> DELIMITER ;
    `> ```
    -> 
    -> ^C
mysql> ```sql
    `> DELIMITER //
    `> 
    `> CREATE PROCEDURE GetStudents()
    `> BEGIN
    `>     SELECT * FROM Students;
    `> END //
    `> 
    `> DELIMITER ;
    `> ```
    -> ^C
mysql> DELIMITER //
mysql> 
mysql> CREATE PROCEDURE GetAllStudents()
    -> BEGIN
    ->     SELECT * FROM students;
    -> END //
ERROR 1304 (42000): PROCEDURE GetAllStudents already exists
mysql> 
mysql> ```sql
    `> DELIMITER //
    `> 
    `> CREATE PROCEDURE GetStudents()
    `> BEGIN
    `>     SELECT * FROM Students;
    `> END //
    `> 
    `> DELIMITER ;
    `> ```
    -> ^C
mysql> DELIMITER //
mysql> CREATE PROCUDRE gs()
    -> BEGIN
    -> SELECT * FROM Students;
    -> END//
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'PROCUDRE gs()
BEGIN
SELECT * FROM Students;
END' at line 1
mysql> CREATE DELIMITER //
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'DELIMITER' at line 1
mysql> CREATE DELIMITER //
ERROR 1064 (42000): You have an error in your SQL syntax; check the manual that corresponds to your MySQL server version for the right syntax to use near 'DELIMITER' at line 1
mysql> DELIMITER //
mysql> CREATE PROCEDURE gs()
    -> BEGIN
    -> SELECT * FROM Students;
    -> END //
Query OK, 0 rows affected (0.003 sec)

mysql> DELIMITER;
    -> DELIMITER ;
    -> ^C
mysql> gs();
    -> ^C
mysql> DELIMITER //
mysql> gs();
    -> ^C
mysql> 
  [Restored 16 Dec 2026 at 9:15:31 AM]
Last login: Wed Dec 16 09:15:28 on console
Restored session: Tue Dec 15 23:08:11 IST 2026
asfanalikhan@Asfans-MacBook-Air ~ % 
