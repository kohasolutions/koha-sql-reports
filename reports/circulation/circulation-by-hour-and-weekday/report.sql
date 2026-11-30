SELECT ELT(WEEKDAY(statistics.datetime) + 1, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday') AS 'Weekday',
       DATE_FORMAT(statistics.datetime, '%H:00') AS 'Hour',
       SUM(statistics.type IN ('issue', 'onsite_checkout')) AS 'Checkouts',
       SUM(statistics.type = 'renew') AS 'Renewals',
       SUM(statistics.type = 'return') AS 'Returns'
FROM statistics
WHERE statistics.branch = <<Library|branches>>
  AND statistics.type IN ('issue', 'onsite_checkout', 'renew', 'return')
  AND statistics.datetime >= <<From|date>>
  AND statistics.datetime < <<To|date>> + INTERVAL 1 DAY
GROUP BY WEEKDAY(statistics.datetime), 1, 2
ORDER BY WEEKDAY(statistics.datetime), 2
