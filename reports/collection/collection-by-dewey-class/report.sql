SELECT branches.branchname AS 'Library',
       CASE WHEN items.itemcallnumber REGEXP '^[0-9]{3}' THEN CONCAT(LEFT(items.itemcallnumber, 1), '00') ELSE 'Other' END AS 'Class',
       CASE WHEN items.itemcallnumber REGEXP '^[0-9]{3}'
            THEN ELT(LEFT(items.itemcallnumber, 1) + 1, 'Computer science, information and general works',
                     'Philosophy and psychology', 'Religion', 'Social sciences', 'Language', 'Science', 'Technology',
                     'Arts and recreation', 'Literature', 'History and geography')
            ELSE 'No Dewey number' END AS 'Subject',
       COUNT(*) AS 'Copies',
       SUM(items.onloan IS NOT NULL) AS 'On loan',
       COALESCE(SUM(items.issues), 0) AS 'Checkouts ever'
FROM items
LEFT JOIN branches ON branches.branchcode = items.homebranch
WHERE items.withdrawn = 0
  AND items.itemlost = 0
GROUP BY items.homebranch, branches.branchname, 2, 3
ORDER BY 1, 2
