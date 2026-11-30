# Collection by Dewey class

How many copies each library holds in each of the ten Dewey main classes (000 to 900), how many are on loan, and how often they have been borrowed.

## Use it in Koha

1. Staff interface → **Reports** → **Create from SQL**.
2. Paste the contents of [`report.sql`](report.sql) as it is, name the report, and save.
3. Run it. It asks for nothing.

## Columns

| Column | Meaning |
|---|---|
| Library | the item's home library |
| Class | the Dewey main class: 000, 100 … 900, or *Other* |
| Subject | the name of that class, e.g. 800 = Literature |
| Copies | copies held now (not withdrawn, not lost) |
| On loan | of those, copies checked out now |
| Checkouts ever | the item's own checkout count (`items.issues`), added up |

## Notes

- The class is read from the start of the item's call number (952$o): a call number that begins with three digits
  (`823.912 ORW`, `005.133 KER`) is Dewey. Anything else (`F ORW`, `REF`, an empty call number, Library of Congress
  numbers) is on the *Other* row, so the totals still match the whole collection.
- *Checkouts ever* counts from when the item was added, and is not reset by Koha's statistics clean-up.

## Checked on

See [`TESTED.md`](../../../TESTED.md): every report is run through Koha's own report engine before each release.
