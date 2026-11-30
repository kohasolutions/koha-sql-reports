# Changelog

All notable changes to the reports. Versions follow [semantic versioning](https://semver.org/): a new report is a
minor version, a fix to an existing report is a patch, and a change to a report's columns or prompts is noted
clearly because saved copies in your Koha do not change by themselves.

## 1.2.0 — 2026-11-30

Five new reports, each run through Koha's own report engine and checked against sample data whose answers are
written down (`tools/fixtures.mjs`, `KNOWN`):

- *Collection size on a past date* (collection): the collection as it stood at the end of any day, rebuilt from the
  dates each copy carries (added, withdrawn, lost, deleted). Run it for two dates to compare. Run for today it gives the
  same totals as *Collection size by library, item type and collection*; the proof checks that on every run.
- *Collection by Dewey class* (collection): copies, on loan and checkouts ever in each Dewey main class, per library.
- *Active and inactive patrons* (patrons): of the current members, who borrowed or renewed since a date.
- *Most borrowed authors in a period* (circulation): the top 50 authors by checkouts.
- *Busiest hours and days at the desk* (circulation): checkouts, renewals and returns per weekday and hour.

Also:

- Tested on Koha 26.11.00. Koha 26.11 requires `run_type` when a report is prepared (`Koha::Report->prep_report`);
  the test tools pass it, as the Reports module does. The reports' SQL needed no change.
- Columns are checked against Koha 26.11 in CI too.
- The existing 18 reports are unchanged.

## 1.1.0 — 2026-11-24

- The report generator (`src/`): a description of a report in, the SQL and its words out. 11 subjects; proved through
  Koha's own report engine (`tools/prove.mjs`, [GENERATOR-TESTED.md](GENERATOR-TESTED.md)). Built package attached to
  the release.
- `reports.json`: ten reports carry a `spec`, the same report as the generator's description.
- The reports' SQL is unchanged.

## 1.0.1 — 2026-11-24

- Fixed: *Patrons by library and category*, *New patrons in a period*, *Collection size by library, item type and
  collection* and *Payments collected in a period* grouped by the name of the library (and of the patron category), so
  two with the same name were added together on one row. Each now has its own row. Columns and prompts are unchanged.
  **If you saved one of these in your Koha, paste the new SQL over it.**
- The checks refuse a report that groups by a name without its code.

## 1.0.0 — 2026-11-07

First release: 18 reports in five groups (circulation, collection, patrons, holds, money), each run through Koha's
own report engine on Koha 26.05.02, with column names checked against Koha 23.11 to 26.05.
