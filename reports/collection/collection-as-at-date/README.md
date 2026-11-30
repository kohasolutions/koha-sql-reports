# Collection size on a past date

How many copies each library held of each item type at the end of a chosen day, rebuilt from the dates every item carries: run it for two dates to compare.

Koha keeps no snapshot of the collection: an item's row holds only its state today. This report rebuilds a past day
from the dates each item carries: when it was added, when it was withdrawn or marked lost, and when a deleted copy was
deleted.

## Use it in Koha

1. Staff interface → **Reports** → **Create from SQL**.
2. Paste the contents of [`report.sql`](report.sql) as it is, name the report, and save.
3. Run it. Koha asks for the value below. Run it again with another date to compare the two.

## What Koha asks for when you run it

| Prompt | Enter |
|---|---|
| On date | the day to count the collection on (its end) |

## Columns

| Column | Meaning |
|---|---|
| Library | the item's home library |
| Item type | the item's item type |
| Copies | copies held at the end of that day |

## How each copy is counted

| A copy that | is counted on the date when |
|---|---|
| is in the catalogue now | it was added on or before the date (or has no date added), and it was not already withdrawn or lost by the end of that day |
| has been deleted | the same, and it was deleted after that day |

## Notes

- Run for today, it gives the same totals as [Collection size by library, item type and collection](../collection-by-item-type/).
- A copy with no *date acquired* (952$d) is counted on every date.
- A copy marked lost or withdrawn **without a date** (`itemlost_on`, `withdrawn_on` empty, as in data imported from another system) is left out of every date, as it is today.
- A copy that was lost and later found again counts as held on the days it was lost: Koha keeps only the last time it was marked.
- A copy whose library or item type was changed is counted under its current one.
- Copies deleted before Koha 22.11 have no deletion date of their own; the last time the row changed is used.

## Checked on

See [`TESTED.md`](../../../TESTED.md): every report is run through Koha's own report engine before each release.
