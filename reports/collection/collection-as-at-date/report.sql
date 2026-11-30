SELECT branches.branchname AS 'Library',
       COALESCE(itemtypes.description, held.itype) AS 'Item type',
       COUNT(*) AS 'Copies'
FROM (
  SELECT items.homebranch, items.itype
  FROM items
  WHERE (items.dateaccessioned IS NULL OR items.dateaccessioned <= <<On date|date>>)
    AND NOT (items.withdrawn <> 0 AND items.withdrawn_on < <<On date|date>> + INTERVAL 1 DAY)
    AND NOT (items.itemlost <> 0 AND items.itemlost_on < <<On date|date>> + INTERVAL 1 DAY)
  UNION ALL
  SELECT deleteditems.homebranch, deleteditems.itype
  FROM deleteditems
  WHERE COALESCE(deleteditems.deleted_on, deleteditems.timestamp) >= <<On date|date>> + INTERVAL 1 DAY
    AND (deleteditems.dateaccessioned IS NULL OR deleteditems.dateaccessioned <= <<On date|date>>)
    AND NOT (deleteditems.withdrawn <> 0 AND deleteditems.withdrawn_on < <<On date|date>> + INTERVAL 1 DAY)
    AND NOT (deleteditems.itemlost <> 0 AND deleteditems.itemlost_on < <<On date|date>> + INTERVAL 1 DAY)
) held
LEFT JOIN branches ON branches.branchcode = held.homebranch
LEFT JOIN itemtypes ON itemtypes.itemtype = held.itype
GROUP BY held.homebranch, branches.branchname, held.itype, itemtypes.description
ORDER BY 1, 2
