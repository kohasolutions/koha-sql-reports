# Busiest hours and days at the desk

Checkouts, renewals and returns at one library for each weekday and hour of the day: when the desk is busy, for staffing and opening hours.

## Use it in Koha

1. Staff interface → **Reports** → **Create from SQL**.
2. Paste the contents of [`report.sql`](report.sql) as it is, name the report, and save.
3. Run it. Koha asks for the values below.

## What Koha asks for when you run it

| Prompt | Enter |
|---|---|
| Library | the library (pick from the list Koha shows) |
| From | first day of the period |
| To | last day of the period (included) |

## Columns

| Column | Meaning |
|---|---|
| Weekday | Monday to Sunday |
| Hour | the hour the action happened in, e.g. 14:00 = from 14:00 to 14:59 |
| Checkouts | checkouts in that hour, on-site checkouts included |
| Renewals | renewals in that hour |
| Returns | items checked in during that hour |

## Notes

- One row per weekday and hour that had any activity; an hour with none has no row.
- Times are the Koha server's clock, as stored in the `statistics` table.
- Renewals made by patrons in the OPAC or by the automatic renewals job are counted at the hour they ran, and at the
  library Koha recorded for them, so they can fall outside opening hours.
- If your library removes old statistics, days before that are empty.

## Checked on

See [`TESTED.md`](../../../TESTED.md): every report is run through Koha's own report engine before each release.
