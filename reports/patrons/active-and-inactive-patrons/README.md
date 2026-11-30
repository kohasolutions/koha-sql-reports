# Active and inactive patrons

Of the patrons with a current membership, how many borrowed something since a chosen date and how many did not, by library and patron category.

## Use it in Koha

1. Staff interface → **Reports** → **Create from SQL**.
2. Paste the contents of [`report.sql`](report.sql) as it is, name the report, and save.
3. Run it. Koha asks for the value below.

## What Koha asks for when you run it

| Prompt | Enter |
|---|---|
| Active since | a patron who borrowed or renewed on or after this day is active |

## Columns

| Column | Meaning |
|---|---|
| Library | the patron's home library |
| Category | patron category |
| Patrons | patrons whose membership has not expired |
| Active | of those, patrons who checked out or renewed something (at any library) since the date, or have something on loan now |
| Inactive | the rest |

## Notes

- Activity comes from Koha's `statistics` table. If your library removes old statistics
  (`cleanup_database.pl --statistics`) or anonymises them, a patron can look inactive when they were not: choose a
  date inside the period you keep.
- Patrons whose membership has expired are not counted; [Patrons by library and category](../patrons-by-category/)
  counts them.
- Only borrowing counts as activity, not logging into the OPAC or placing a hold.
- Two libraries or patron categories with the same name are counted separately, each on its own row.

## Checked on

See [`TESTED.md`](../../../TESTED.md): every report is run through Koha's own report engine before each release.
