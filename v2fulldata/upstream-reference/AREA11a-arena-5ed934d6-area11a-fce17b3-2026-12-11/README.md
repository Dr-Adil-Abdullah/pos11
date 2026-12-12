# AREA11a upstream reference snapshot

Captured 2026-12-11 for offline reference. Source repository: `Dr-Adil-Abdullah/AREA11a`.

## What is saved

- `source-snapshot.tar.gz`: complete tracked-file snapshot of `arena/5ed934d6-area11a` at commit `fce17b381628f1708f5e60d185a82f9c1ff046ba` (parent `a74847d8e099ef6808c63509f1968bed62199d4a`).
- `target-commits-latest-100.json`: latest 100 commit records available for that branch at capture time.
- `branches.json`: branch names and tip metadata for all branches returned by GitHub (six branches).
- `target-workflow-runs-latest-100.json`: latest 100 Actions runs for the target branch.
- `failing-run-48382066693.json` and `...-jobs.json`: details of the failed validation after the partner-tab layout change.
- `pull-5.json`, `pull-5-comments.json`, `pull-5-reviews.json`: merged PR #5 and its discussion/review data. The comments and reviews API responses were empty arrays.
- `source-check_repo-output.txt`: output from running the source branch's repository check in an extracted, temporary snapshot. It reports one failure: `PartnersView must put Customers/Udhaar/Suppliers first and Doctors/Profit on the second header row`.
- `SHA256SUMS`: checksum for the source archive.

## Findings preserved

- PR #5 (`Arena/5ed934d6 area11a`) was merged into `main` on 2026-12-01. The feature branch continued to receive commits afterwards.
- At capture, the target branch's latest commit was `fce17b3` (`ok`, 2026-12-10); the immediately preceding `a74847d` moved partner tabs to one header row. The static repository gate still expects Doctors/Profit on row two, and Actions run `48382066693` failed after that change. A previous validation run, `48372335582`, succeeded on `3cda4fc` before the tab-row change.
- `gh run view 48382066693 --log-failed` could not retrieve hosted log archive (GitHub returned EOF); run/job metadata is preserved instead.
- The current Arena checkout (`Dr-Adil-Abdullah/pos11`, branch `arena/ae6967da-pos11`, base `ab6177882ab17cdb3906fcf0cabcc8d8a3ea95f6`) was not changed by this capture. The source snapshot is for reference only; it was not merged or checked out.
- .NET runtime is not installed in this environment, so the Windows Release build/tests were not rerun here. The source check was a static check only, not proof of WPF runtime behavior.

## Integrity / extraction

Verify with `sha256sum -c SHA256SUMS`. To inspect without changing the repository checkout, extract `source-snapshot.tar.gz` into a separate folder.
