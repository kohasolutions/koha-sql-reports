# Most borrowed authors in a period

The 50 authors whose books were checked out most often between two dates, across all libraries, with how many of their titles were borrowed.

## Use it in Koha

1. Staff interface → **Reports** → **Create from SQL**.
2. Paste the contents of [`report.sql`](report.sql) as it is, name the report, and save.
3. Run it. Koha asks for the values below.

## What Koha asks for when you run it

| Prompt | Enter |
|---|---|
| From | first day of the period |
| To | last day of the period (included) |

## Columns

| Column | Meaning |
|---|---|
| Author | the record's main author (100$a, `biblio.author`) |
| Titles borrowed | how many different records by that author were checked out |
| Checkouts | checkouts of that author's books in the period |

## Notes

- The author is grouped exactly as it is written in the record, so `Austen, Jane` and `Austen, Jane, 1775-1817` are
  two rows. Records with no main author (most edited works) are left out.
- Only the main author counts, not added authors (700).
- Checkouts come from Koha's `statistics` table; items deleted since are not counted. To change 50, edit the `LIMIT`.

## Checked on

See [`TESTED.md`](../../../TESTED.md): every report is run through Koha's own report engine before each release.
