SELECT branches.branchname AS 'Library',
       categories.description AS 'Category',
       COUNT(*) AS 'Patrons',
       SUM(active.borrowernumber IS NOT NULL) AS 'Active',
       SUM(active.borrowernumber IS NULL) AS 'Inactive'
FROM borrowers
LEFT JOIN branches ON branches.branchcode = borrowers.branchcode
LEFT JOIN categories ON categories.categorycode = borrowers.categorycode
LEFT JOIN (
  SELECT statistics.borrowernumber
  FROM statistics
  WHERE statistics.type IN ('issue', 'renew', 'onsite_checkout')
    AND statistics.datetime >= <<Active since|date>>
  UNION
  SELECT issues.borrowernumber
  FROM issues
) active ON active.borrowernumber = borrowers.borrowernumber
WHERE borrowers.dateexpiry >= CURDATE() OR borrowers.dateexpiry IS NULL
GROUP BY borrowers.branchcode, branches.branchname, borrowers.categorycode, categories.description
ORDER BY 1, 2
