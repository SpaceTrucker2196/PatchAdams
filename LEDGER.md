# PatchAdam — token / cost ledger

Append-only. Rows are produced by `~/.claude/billing/ledger.py
--append` after each substantive commit. Never hand-author, estimate,
or rewrite rows. If the script can't produce a row, stop and surface
it. If it finds no transcripts, pass `--session-cwd <dir>` with the
directory the session was launched from. Energy estimate for the
whole ledger: `ledger.py --energy-total`.

| commit | date | model(s) | input | output | cache_read | cache_write | cost_usd | summary |
|--------|------|----------|------:|-------:|-----------:|------------:|---------:|---------|
<!-- ledger rows appended here -->
| 25cabcc | 2026-10-14T17:21:22Z | claude-fable-5-1 | 1352 | 118576 | 5325396 | 362878 | 14.5312 | M0 scaffold from DF_Template; first row, --since session start, cwd ~/projects |
| e05f229 | 2026-10-14T17:47:12Z | claude-fable-5-1 | 1382 | 67110 | 4012923 | 350572 | 11.3840 | #6 synthetic fixture bases (D4), 0d88cb9 |
| c7456ec | 2026-10-14T20:22:51Z | claude-fable-5-1 | 1770 | 362365 | 9176360 | 563343 | 31.6969 | #1 M1 engines: BaseLoader, ApplyEngine, DiffEngine, 6f70373 |
| 7a78256 | 2026-10-14T21:29:20Z | claude-fable-5-1 | 3842 | 585333 | 40269970 | 415901 | 47.6906 | #2 M2 viewer: tree, columns, gutters, scroll lock, 34ca0f4 |
| 691d6c7 | 2026-10-15T00:01:22Z | claude-fable-5-1 | 3438 | 242551 | 18724217 | 565724 | 28.1575 | M3 comparison: AlignmentEngine, golden patch, search (#3, 7375826) |
| 73f7fc4 | 2026-10-15T00:19:25Z | claude-fable-5-1 | 2892 | 133177 | 18574963 | 256870 | 16.4689 | M4 review workflow: SessionModel, findings, ranking, export, sessions, blind mod |
| d0ddf85 | 2026-10-19T02:50:43Z | claude-fable-5-1,claude-opus-5-5 | 1288 | 49422 | 10630719 | 1123179 | 14.8762 | M5 distribution: DMG/notarize targets, Settings, blind prompt, git detection (#5 |
| cd03e98 | 2026-10-20T22:10:55Z | claude-opus-5-5 | 86 | 42200 | 10437346 | 1417797 | 14.2742 | Patch slot above each column: drop or click to load (#7, 0ca4d44) |
| d2f0299 | 2026-10-21T17:02:49Z | claude-opus-5-5 | 316 | 175138 | 49652542 | 3333493 | 40.1025 | Rename to Patch Adams + README (#8), menu zoom (#10), Spacetrucker syntax colour |
| 43f2e6f | 2026-10-21T17:07:22Z | claude-opus-5-5 | 58 | 23278 | 11580392 | 41156 | 3.1111 | App icon from owner artwork (#11, 2afdcc6) |
| fef93de | 2026-10-21T17:11:30Z | claude-opus-5-5 | 44 | 15797 | 9013699 | 27095 | 2.3356 | Welcome screen shows the app icon (#11 follow-up, fef93de) |
| d948e62 | 2026-10-21T17:31:47Z | claude-opus-5-5 | 82 | 33729 | 17485113 | 46872 | 4.5469 | Dock icon fix (#11, 57c029b); collapse synthetic filler lines (#12, f568253) |
| 0ec6d85 | 2026-10-21T17:56:19Z | claude-opus-5-5 | 240 | 199067 | 59908411 | 259887 | 18.0431 | Customer data purge: invented fixtures, history rewrite, repo private (#13, 697b |
| 2f3f87e | 2026-10-24T03:46:50Z | claude-opus-5-5 | 70 | 26120 | 17628559 | 1668936 | 17.3999 | Public again; DMG workflow on Release tags (#14, 1125175); version fix 2d333c5 |
| f4af0c2 | 2026-11-03T18:41:17Z | claude-opus-5-5 | 100 | 25355 | 4078142 | 300888 | 3.7302 | Developer ID signing + notarization for the release DMG (refs #15) |
| 4944567 | 2026-11-03T20:29:05Z | claude-opus-5-5 | 218 | 47636 | 11428226 | 72817 | 3.8218 | Release 1.0.1: Developer ID signed + notarized DMG from CI (closes #15) |
| 0f2a623 | 2026-11-11T18:24:16Z | claude-opus-5-5 | 1174 | 491543 | 149255601 | 1069688 | 48.2442 | 1.1.0: paste findings, focus a finding, one-file sessions, interface scale (#16- |
| 4e42be5 | 2026-11-11T18:52:21Z | claude-opus-5-5 | 152 | 58878 | 36269794 | 119569 | 9.3887 | README screenshots and captions; fix evidence in same-named files (#30) |
| 4806b98 | 2026-11-11T19:55:34Z | claude-opus-5-5 | 18 | 5399 | 4548076 | 2730 | 1.0395 | Release 1.1.1 (#30) |
| 7141a9f | 2026-11-12T22:35:56Z | claude-opus-5-5 | 336 | 156414 | 84894612 | 6315016 | 70.6287 | Release 1.1.2: clickable references, spelling, New Session window (#31-#34); win |
| 87dd9e7 | 2026-11-17T16:08:42Z | claude-fable-5-1 | 2540 | 192791 | 13319223 | 343442 | 19.8636 | Prose spelling + reference wash (#36 #37); window --since #36 ask, sloth-ios ses |
| 66544fa | 2026-11-17T16:12:54Z | claude-fable-5-1 | 742 | 39422 | 5916664 | 82479 | 5.1073 | Category slugs + summaries; heading starts a finding (#38); sloth-ios session |
| 35814c2 | 2026-11-17T16:32:25Z | claude-fable-5-1 | 716 | 101777 | 7544240 | 139671 | 9.7755 | Chips grouped by category heading (#39); sloth-ios session |
| 3fbf7bc | 2026-11-17T16:32:29Z | claude-fable-5-1 | 32 | 1856 | 292923 | 2346 | 0.2133 | Release check banner (#35) + full-size task fields (#40); sloth-ios session |
| 743fd3d | 2026-11-17T16:34:30Z | claude-fable-5-1 | 262 | 8262 | 3287727 | 20427 | 1.6462 | Copy icon per finding (#41); sloth-ios session |
| ec9ef73 | 2026-11-17T16:41:14Z | claude-fable-5-1 | 134 | 4823 | 2142705 | 4536 | 0.8689 | Release 1.2.0; sloth-ios session |
| 774b467 | 2026-11-17T17:05:15Z | claude-fable-5-1 | 534 | 30979 | 8218786 | 46684 | 4.5427 | Any label with a colon is a category (#42); sloth-ios session |
| df84a09 | 2026-11-17T17:54:44Z | claude-fable-5-1 | 162 | 3538 | 1989316 | 7000 | 0.8158 | Release 1.2.1 (covers #43 row too); sloth-ios session |
| a151a91 | 2026-11-17T18:24:37Z | claude-fable-5-1 | 330 | 6031 | 4713204 | 9180 | 1.6668 | Patch pickers start in Downloads (#44); sloth-ios session |
| 08b189c | 2026-11-17T18:34:09Z | claude-fable-5-1 | 326 | 6077 | 4464915 | 11171 | 1.6468 | Darker selected-finding wash (#45); sloth-ios session |
| ee7f89f | 2026-11-17T20:45:04Z | claude-fable-5-1,claude-opus-5-5 | 334 | 89347 | 16169563 | 1335933 | 28.5879 | Session panels keep the project directory (#46); sloth-ios session |
| 33c7364 | 2026-11-18T18:24:01Z | claude-fable-5-1,claude-opus-5-5 | 382 | 199056 | 30887144 | 830271 | 20.8376 | Release 1.2.2; sloth-ios session |
| c3bb43f | 2026-11-18T18:40:52Z | claude-fable-5-1 | 722 | 29951 | 10983772 | 61517 | 5.4811 | Paste split withdrawn (#47); sloth-ios session |
| baba898 | 2026-11-18T18:42:49Z | claude-fable-5-1 | 32 | 212 | 380202 | 1429 | 0.1346 | Release 1.2.3; sloth-ios session |
| 727312b | 2026-11-24T15:05:53Z | claude-opus-5-5 | 82 | 23926 | 3420697 | 153338 | 2.3897 | Finding sheets fit the screen (#48) |
| 33ff5b7 | 2026-11-25T16:36:31Z | claude-opus-5-5 | 174 | 45441 | 10420763 | 266647 | 5.1268 | Autosave the session and keep a backup file (#49) |
| e797079 | 2026-11-27T15:43:33Z | claude-fable-5-2,claude-opus-5-5 | 66 | 13671 | 4826068 | 293230 | 7.4206 | Open finding gets 25% more room (#50) |
| f333901 | 2026-11-30T15:23:00Z | claude-fable-5-2 | 72 | 20288 | 6003142 | 376537 | 10.0466 | Open a session from Finder and Open Recent (#51) |
| 8b3ae04 | 2026-11-30T16:41:03Z | claude-fable-5-2 | 60 | 13860 | 5357409 | 405936 | 10.1517 | A session may hold one patch (#52) |
| 661bee9 | 2026-11-30T16:49:24Z | claude-fable-5-2 | 12 | 2862 | 1219299 | 3896 | 0.5260 | AGENTS.md: a session holds one to four patches (D14) |
| 6e6b7ba | 2026-12-01T18:10:33Z | claude-fable-5-2,claude-opus-5-5 | 76 | 21092 | 3786614 | 741716 | 7.3507 | Window title says "1 patch" for one patch (closes #53); includes opening feather |
