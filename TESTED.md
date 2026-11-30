# Tested

<!-- Written by `node tools/check.mjs --write`. Do not edit by hand. -->

Every report below was run through Koha's own report engine — the same save-time checks, parameter
filling and query execution as **Reports → Create from SQL** — on a real Koha with sample data.

| | |
|---|---|
| Koha | **26.11.00** (code version 26.11.00.000, database version 26.1100000) |
| Database | 11.8.9-MariaDB-ubu2404 |
| Operating system | Debian GNU/Linux 13 (trixie) |
| Run at | 2026-11-30T04:45:30Z |
| Result | **23 of 23 reports passed** |

Row counts come from the sample data and are only there to show each report returned real results.

| Report | Group | Rows | Time |
|---|---|---:|---:|
| [Busiest hours and days at the desk](reports/circulation/circulation-by-hour-and-weekday/) | circulation | 34 | 9 ms |
| [Checkouts, renewals and returns by month](reports/circulation/circulation-by-month/) | circulation | 3 | 1 ms |
| [Current loans by library](reports/circulation/current-loans-by-library/) | circulation | 2 | 1 ms |
| [Items never borrowed](reports/circulation/items-never-borrowed/) | circulation | 581 | 3 ms |
| [Most borrowed titles in a period](reports/circulation/most-borrowed-titles/) | circulation | 50 | 3 ms |
| [Overdue items with patron contact details](reports/circulation/overdue-items-with-contact/) | circulation | 116 | 1 ms |
| [Most borrowed authors in a period](reports/circulation/top-authors/) | circulation | 18 | 3 ms |
| [Collection size on a past date](reports/collection/collection-as-at-date/) | collection | 12 | 4 ms |
| [Collection by Dewey class](reports/collection/collection-by-dewey-class/) | collection | 16 | 8 ms |
| [Collection size by library, item type and collection](reports/collection/collection-by-item-type/) | collection | 31 | 12 ms |
| [Items without a barcode](reports/collection/items-without-barcode/) | collection | 4 | 1 ms |
| [Items without a call number](reports/collection/items-without-call-number/) | collection | 378 | 2 ms |
| [Lost and withdrawn items](reports/collection/lost-and-withdrawn-items/) | collection | 18 | 1 ms |
| [New acquisitions in a period](reports/collection/new-acquisitions/) | collection | 613 | 3 ms |
| [Records with no items](reports/collection/records-without-items/) | collection | 362 | 3 ms |
| [Titles with more holds than copies](reports/holds/hold-ratios/) | holds | 5 | 1 ms |
| [Holds waiting for pickup](reports/holds/holds-waiting-for-pickup/) | holds | 4 | 0 ms |
| [Outstanding charges by patron](reports/money/fines-outstanding-by-patron/) | money | 127 | 2 ms |
| [Payments collected in a period](reports/money/payments-collected/) | money | 3 | 1 ms |
| [Active and inactive patrons](reports/patrons/active-and-inactive-patrons/) | patrons | 40 | 3 ms |
| [New patrons in a period](reports/patrons/new-patrons/) | patrons | 24 | 2 ms |
| [Patrons by library and category](reports/patrons/patrons-by-category/) | patrons | 44 | 3 ms |
| [Patrons whose membership expires soon](reports/patrons/patrons-expiring-soon/) | patrons | 439 | 2 ms |
