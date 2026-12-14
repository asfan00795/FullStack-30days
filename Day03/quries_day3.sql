
Q1. Display all members with the titles of books they have issued.
SELECT
    m.name,
    b.title
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
INNER JOIN books b
    ON i.book_id = b.book_id;


Q2. Display all members, including those who have never issued a book.
SELECT
    m.member_id,
    m.name,
    b.title
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
LEFT JOIN books b
    ON i.book_id = b.book_id;


Q3. Display all books with their category names.
SELECT
    b.book_id,
    b.title,
    c.category_name
FROM books b
INNER JOIN categories c
    ON b.category_id = c.category_id;


Q4. Find members who have never issued any book.
SELECT
    m.member_id,
    m.name
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
WHERE i.issue_id IS NULL;


Q5. Display member name, book title, category name, issue date and due date.
SELECT
    m.name,
    b.title,
    c.category_name,
    i.issue_date,
    i.due_date
FROM issues i
INNER JOIN members m
    ON i.member_id = m.member_id
INNER JOIN books b
    ON i.book_id = b.book_id
INNER JOIN categories c
    ON b.category_id = c.category_id;


Q6. Find the total number of books issued by each member.
SELECT
    m.name,
    COUNT(i.issue_id) AS total_issues
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
GROUP BY m.member_id, m.name;


Q7. Find the total number of books in each category.
SELECT
    c.category_name,
    COUNT(b.book_id) AS total_books
FROM categories c
LEFT JOIN books b
    ON c.category_id = b.category_id
GROUP BY c.category_id, c.category_name;


Q8. Find the most popular category based on the number of issues.
SELECT
    c.category_name,
    COUNT(i.issue_id) AS total_issues
FROM categories c
INNER JOIN books b
    ON c.category_id = b.category_id
INNER JOIN issues i
    ON b.book_id = i.book_id
GROUP BY c.category_id, c.category_name
ORDER BY total_issues DESC
LIMIT 1;


Q9. Calculate the total, average, minimum and maximum fine amounts.
SELECT
    SUM(fine_amount) AS total_fine,
    AVG(fine_amount) AS average_fine,
    MIN(fine_amount) AS minimum_fine,
    MAX(fine_amount) AS maximum_fine
FROM fines;


Q10. Find members who have issued more than one book.
SELECT
    m.name,
    COUNT(i.issue_id) AS total_issues
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(i.issue_id) > 1;


C. Filtering and aliases
Q11. Find members whose names start with A.
SELECT *
FROM members
WHERE name LIKE 'A%';


Q12. Find books whose titles contain the word Java.
SELECT *
FROM books
WHERE title LIKE '%Java%';


Q13. Display members who belong to Ranchi, Patna or Bangalore using IN.
SELECT *
FROM members
WHERE address IN ('Ranchi', 'Patna', 'Bangalore');


If your table uses a city column instead of address, use city here.

Q14. Find issues created between two dates using BETWEEN.
SELECT *
FROM issues
WHERE issue_date BETWEEN '2026-12-01' AND '2026-12-15';


Q15. Display all unique cities where members live.
SELECT DISTINCT address
FROM members;


Again, use city instead if that is your column name.
D. Date functions and real-world reports
Q16. Find all currently overdue books with member names, book titles and overdue days.
SELECT
    i.issue_id,
    m.name,
    b.title,
    i.due_date,
    DATEDIFF(CURDATE(), i.due_date) AS overdue_days
FROM issues i
INNER JOIN members m
    ON i.member_id = m.member_id
INNER JOIN books b
    ON i.book_id = b.book_id
WHERE i.return_date IS NULL
AND i.due_date < CURDATE();


Q17. Find members who have unpaid fines.
SELECT
    m.name,
    f.fine_amount,
    f.payment_status
FROM members m
INNER JOIN issues i
    ON m.member_id = i.member_id
INNER JOIN fines f
    ON i.issue_id = f.issue_id
WHERE f.payment_status = 'UNPAID';


Q18. Find books that have never been issued.
SELECT
    b.book_id,
    b.title
FROM books b
LEFT JOIN issues i
    ON b.book_id = i.book_id
WHERE i.issue_id IS NULL;


Q19. Calculate the number of currently issued and returned books.
SELECT
    COUNT(CASE
        WHEN status = 'ISSUED' THEN 1
    END) AS currently_issued,

    COUNT(CASE
        WHEN status = 'RETURNED' THEN 1
    END) AS returned_books

FROM issues;


Q20. Display each member's name and total number of issued books, sorted from highest to lowest. Include members with zero issues.
SELECT
    m.name,
    COUNT(i.issue_id) AS total_issues
FROM members m
LEFT JOIN issues i
    ON m.member_id = i.member_id
GROUP BY m.member_id, m.name
ORDER BY total_issues DESC;