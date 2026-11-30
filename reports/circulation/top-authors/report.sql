SELECT biblio.author AS 'Author',
       COUNT(DISTINCT biblio.biblionumber) AS 'Titles borrowed',
       COUNT(*) AS 'Checkouts'
FROM biblio
JOIN items ON items.biblionumber = biblio.biblionumber
JOIN statistics ON statistics.itemnumber = items.itemnumber
WHERE statistics.type = 'issue'
  AND statistics.datetime >= <<From|date>>
  AND statistics.datetime < <<To|date>> + INTERVAL 1 DAY
  AND biblio.author IS NOT NULL
  AND biblio.author <> ''
GROUP BY biblio.author
ORDER BY 3 DESC, 1
LIMIT 50
