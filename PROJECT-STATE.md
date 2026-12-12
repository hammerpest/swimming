# PROJECT-STATE: CCAS Swimming Carnival App

Date: 13 December 2026, version a. Replaces 27 November version a and all earlier PROJECT-STATE files.

Changes on 13 December 2026 (version a): Jordan asked how to keep student names private before real names go in. Claude listed seven steps; Jordan picked only longer PINs, then said "ok lets change to 6" and chose 6 digits for every job, the Organiser too, in all three apps at once, with 6 dots on the PIN screen (decision 203; replaces decision 104, keep 4 digits). Built as Swim Opt 2.32: the keypad takes 6 digits and shows 6 dots; Setup takes and checks 6 digits ("A PIN is 6 digits."); new test PINs Marshal 111111, Place Judge 222222, Recorder 333333, Time Slips 444444, Announcer 555555, Carnival Organiser 999999; supabase/01-setup.sql seeds the new test hashes and, once, moves a server still on the old 4-digit test PINs to the new ones, resetting any PIN changed earlier (a 4-digit PIN can no longer be typed) and clearing the Changed marks in Setup; a second run changes nothing. tools/set_staging_pins.py and tests/pins.py take 6 digits. SETUP.md section 8 has Jordan's steps. Checks: sql_test all passed (with 6 new checks for the move), the 4 unit test files (144) and the 8 flow tests passed; check 1 against 2.31 shots from the same day: 48 of 384 changed, all only the v2.32 badge, plus the PIN screen dots and the Setup test PIN chips (under the threshold), looked at; walk-through in Playwright 9 of 9 with no console errors (4 digits do not sign in, a wrong PIN is refused, Setup refuses 4 digits, a new 6-digit PIN works and the old one stops). Committed locally on staging, not pushed. Athletics (Aths Opt 2.4) and cross country (XC Opt 15.4) got the same change in their own folders. To go live, all on the same day: run the new 01-setup.sql on the staging project (every PIN goes back to its 6-digit test PIN), push 2.32 to staging and main, set new 6-digit PINs in Setup, then run tools/set_staging_pins.py again. Until both are done, the live app cannot sign in. Next numbers: decision 204, question 100, design S1.50, Swim Opt 2.33.

Changes on 27 November 2026 (version a): Jordan asked whether the new claude.ai app builder (artifacts that keep shared data and can be installed as a desktop app) could run the carnival across several devices the way the website does. Claude said it could in principle, but advised against it: every helper would need a claude.ai account, job access would rest on sharing levels instead of PINs and row-level security, the server rules (slip merge, one-step clear) would move into the page, student data would sit with a new provider (needs approval again, question 1 and problem 14), and it would be a full rebuild three months out. Jordan said "ok we wont make it an app and will keep as is" (decision 202). No code change. For an app feel on iPads and phones, Add to Home Screen already works. Still open: Jordan's solo run findings (step 42), questions 92 and 93. Next numbers: decision 203, question 100, design S1.50.

Changes on 21 November 2026 (version i): Jordan said "Push to main". Swim Opt 2.31 pushed to main (bb92ea8, a fast-forward); https://onlinecarnivals.au/swimming/ checked serving 2.31. Both links now run 2.31 on the staging project, whose SQL is 2.31. Handover: this session is long; the next session starts from this file. Still open: Jordan's solo run findings (step 42), questions 92 and 93. The git remote still points at the old repo address (hammerpest/ccas-swimming-carnival), which GitHub forwards to hammerpest/swimming; Claude was not allowed to change it, so Jordan may want to update it. Next numbers: decision 202, question 100, design S1.50.

Changes on 21 November 2026 (version h): Jordan tried Swim Opt 2.31 on staging (MacBook and iPhone) and confirmed all of it works: badge v2.31; with one carnival the button says Change year; Add a carnival made 2027 Primary (header 2027 Primary, button Change carnival); the yellow box made Primary running; the iPhone Place Judge PIN opened 2027 Primary; switching back to Secondary moved the iPhone to 2027 Secondary by itself. Note: staging now holds a 2027 Primary carnival (made-up, empty), with Secondary running. Next: Jordan says when to push 2.31 to main; then the handover (fresh session).

Changes on 21 November 2026 (version g): Jordan ran the 2.31 SQL on the staging project ("Success. No rows returned"; both files, from the copies in SWIM 2027- App/Swim Opt 2.31 SQL) and said "push". Swim Opt 2.31 pushed to staging (a5b81f9, a fast-forward); https://onlinecarnivals.au/swimming/staging/ checked serving 2.31 (APP_VERSION 2.31, js/carnival.js 200). Main is still on 2.30 (app) until Jordan says. Next: Jordan tries 2.31 on staging (step 43, part C of the steps given), then says when to push main.

Changes on 21 November 2026 (version f): Jordan answered question 99 ("i want to be able to easy switch. Anything else could be a problem"): Start a new carnival keeps and moves on only the carnival it is pressed in, as built in 2.31 (decision 201). No code change. Next: Jordan runs SETUP.md section 7 on staging and says when to push 2.31. Next numbers: decision 202, question 100, design S1.50.

Changes on 21 November 2026 (version e): Jordan said "OK, build it" to S1.49 version 3 (decision 200; answers questions 95 and 98). Built as Swim Opt 2.31 (section 2.52), on branch claude/adoring-cerf-5aae2a, not pushed. Checks 1 to 3 passed (2.52). One call made in the build, to confirm (question 99): Start a new carnival keeps and moves on only the carnival it is pressed in, not both. SQL step for Jordan before the second carnival can be added on staging: SETUP.md section 7 (01-setup.sql and 03-parent-results.sql). Next numbers: decision 201, question 100, design S1.50.

Changes on 21 November 2026 (version d): Jordan asked what the "helper PINs" are (Claude's word for the five job PINs) and where the running carnival is set. Answered question 95 in principle: every job PIN opens the running carnival, set by the Organiser, never switched by itself. Jordan said "yes add it to the mock up": S1.49 version 3 drawn (same link): a morning question after the Organiser PIN on the other carnival's date ("Today is the 2027 Primary carnival", Not yet or Make Primary running), and a yellow "not running" box with a button at the top of 1. Carnival details (green line on the running one); the header names the open carnival and "Change year" becomes "Change carnival". Ask now: question 98 (OK version 3?). Next numbers: decision 200, question 99, design S1.50.

Changes on 21 November 2026 (version c): Jordan said "ok do both but remove the gold outline around the 2027 carnival": both S1.49 changes approved for building (decision 197). S1.49 version 2 drawn (Option C, fill and 3 px outline, no gold outline round the year title). Question 96 answered by 198 (same six PINs), question 97 by 199 (one carnival runs at a time). Question 95 explained again; still open. Not built yet: the build plan follows question 95. Next numbers: decision 200, question 98, design S1.50.

Changes on 21 November 2026 (version b): Version a pushed to main (fee519b; test tools and notes only, the app is unchanged). Jordan asked for two changes, mock-up first: (1) one year can hold more than one carnival, Secondary and Primary each with its own Swim Carnival 2027 (follows decision 160); (2) on the Which carnival screen each carnival needs a clear clickable area (shading always on, a thick outline, or both). Drawn as design S1.49 (https://claude.ai/artifact/CfwXdYhjUHPP4QMaSK3Ydp): real app shots at MacBook and iPhone sizes in both themes, Option A (fill always on), B (3 px outline), C (both, suggested); cards named "2027 Secondary" and "2027 Primary", "Running now" and "Not running" chips, "Add a carnival for 2027 (Primary or Secondary)". Not built. Ask now: questions 94 to 97. Next numbers: decision 197, question 98, design S1.50.

Changes on 21 November 2026 (version a): fresh session after the handover. Jordan answered the open PIN question: the test scripts get the new staging PINs, kept on Jordan's Mac only (decision 196). Built (test tools only, no app change, no Swim Opt number): tests/pins.py and tools/set_staging_pins.py; tests/flow.py and tests/supabase_live.py read the staging PINs from ~/.ccas-swim-staging-pins.json (outside every repo), and stop with a message if it is missing; test mode still uses the test PINs. flow.py in test mode passes. Section 0 brought up to date (it still said 2.26 and listed the test PINs as the staging PINs). Next: Jordan runs tools/set_staging_pins.py once (step 41), then the solo run on real devices (step 42). Asked, waiting: questions 92 (close problem 27's read-only check) and 93 (the three 2.30 check 3 notes). Next numbers: decision 197, question 94, design S1.49.

Changes on 16 November 2026 (version d): Jordan said "push to main". Swim Opt 2.30 pushed to main (d710846, a fast-forward); https://onlinecarnivals.au/swimming/ checked serving 2.30. Both links now run 2.30 on the staging Supabase project, which has the 2.30 01-setup.sql. Next step 40 done except the read-only check's result (not sent; Jordan reran the SQL first, so it only shows the server is right now). Next: Jordan's solo run on real devices (step 29). Handover: this session is long; the next one starts from this file.

Changes on 16 November 2026 (version c): Jordan said "Push to staging". Swim Opt 2.30 pushed to staging (b37c0bf, a fast-forward that also carries PROJECT-STATE versions j and k); https://onlinecarnivals.au/swimming/staging/ checked serving 2.30 (APP_VERSION "2.30", the new store, reader and Place Judge code). Main is still on 2.29 until Jordan says. The local staging branch in the main checkout was moved up to the same commit. GitHub says the repo has moved to hammerpest/swimming (the old address still works). Next: Jordan's solo run on real devices on staging (step 29), then push to main when Jordan says.

Changes on 16 November 2026 (version b): Jordan ran the 2.30 supabase/01-setup.sql on the staging project (Success), then the read-only check from SETUP.md section 6 (result not sent to Claude yet). Clear practice data on staging now uses the one-step server clear once 2.30 is pushed. Next step 40 (a) done, (b) run; (c) still waits: Jordan says when to push 2.30 to staging, then main.

Changes on 16 November 2026 (version a): Jordan asked for all 11 half-day simulation findings to be fixed. Swim Opt 2.30 built on branch claude/sim-fixes-52b430 (not pushed, not merged; staging and main still run 2.29). Section 2.51 has the details. Problems 26, 27 and 28 SOLVED in the app (27 needs Jordan's read-only check on staging, 28 needs the 2.30 01-setup.sql run on staging). Jordan approved the visible changes (decisions 192 to 195): "Reconnecting" in the header while live updates are down, "Clearing..." stays until done and a new "Not cleared..." message, the two-Place-Judge note and toast, and the Time Slips green line for races the Recorder typed; the Place Judge bottom bar stays as it is until the real iPhone check. Cause of problem 26 found: Supabase closes a device's channel after more than 5 presence updates in 30 seconds ("Client presence rate limit exceeded", 17 of 17 Recorder closes in the run's log). Results, house points and scoring are unchanged. Ask now: Jordan runs the SQL step and the read-only check in SETUP.md section 6 (next step 40).

Changes on 15 November 2026 (version k): Claude ran the half-day simulation (first stage of Jordan's full test: simulation, then Jordan's solo run on real devices, then the staff practice day). Brief: work/half-day-sim-brief.md. Report: work/half-day-sim-findings.md, screenshots in work/half-day-sim-shots/. Jordan said fix nothing, so no app, SQL, Supabase or GitHub change. 55 races ran on the staging link (Swim Opt 2.29) with every job on its own Playwright device (51 in the half-day run, 4 in a short extra run; 15 more in two runs stopped early to fix the test script), the real slip reader on drawn slips, the multitimer in real time for 100 m, and the 11 planned problems. 11 problems found: 2 Must fix before the practice day, 5 Should fix, 4 Nice to have (new problems 26 to 28 hold the main ones). The biggest: the server closes the live channel on the Recorder, Marshal and Organiser 15 to 25 seconds after they act, the app never rejoins, and the header still says "Online, all sent" (17 Recorder stalls in 51 races). Passed: every race matched Claude's own record; results, house points, age champions, CSV, full backup, HRIS list and Lock results all right; the built-in problems worked. Staging was left cleared (no races, race number 1, 620 students and settings kept, parents page off). Found on the way: the staging PINs are no longer the test PINs (1111 and so on), so tests/supabase_live.py, tests/flow.py and the practice pack PINs do not work on staging as written; Jordan gave this session the PINs (not written here). Ask now: Jordan picks which findings to fix and when (next step 39). Next numbers: decision 192, question 92, design S1.49, Swim Opt 2.30.

Changes on 15 November 2026 (version j): the landing page (onlinecarnivals.au) now has its own PROJECT-STATE, in the local-only folder SWIM 2027- App/onlinecarnivals-admin (decision 191). Jordan approved design S1.48 version 4 (a school sign-in page; after signing in, the lanes with one Sign in button each). Built as Web Opt 1.0, not live yet. The swimming app is unchanged. Next numbers: decision 192, question 92, design S1.49, Swim Opt 2.30.

Changes on 13 November 2026 (version i): Jordan said "Yes, push swimming". Swim Opt 2.29 (darker outlines) and versions g and h pushed to staging and main (f424a84). Checked live: /swimming/ and /swimming/staging/ show v2.29 and the new --lt-line in both themes; the parents page has the new colour; no console errors. Next numbers: decision 191, question 92, design S1.48, Swim Opt 2.30.

Changes on 13 November 2026 (version h): Jordan said "lest get athlewtics to nearly ready like swimming,. then get cross country to the same level as the others. Go" (decision 190). Athletics Aths Opt 2.3 went to athletics staging (de34a4a) and then to athletics main through pull request 1 on github.com (merge ee24451); onlinecarnivals.au/athletics/ and /athletics/parents/ now open the app (checked live, no console errors). The landing page's Athletics Results and Staff sign in buttons point back to athletics/parents/ and athletics/ (landing/index.html; uploaded to hammerpest.github.io through github.com, f6dd093; checked live). This undoes the stop-gap in decision 188. Swim Opt 2.29 (darker outlines, version g) is still local only, not pushed. Cross country's move was passed to the cross country session. Next numbers: decision 191, question 92, design S1.48, Swim Opt 2.30.

Changes on 13 November 2026 (version g): In the cross country project (XC Opt 14) a fresh-eyes review found the landing look's outline colour, --lt-line, gave only 1.9 to 1 against the light background, under the 3 to 1 needed for control edges. Jordan approved a darker line there and said all three carnival apps should be the same (decision 189). Built as Swim Opt 2.29: --lt-line is rgba(20,32,63,.5) in light (was .3) and rgba(255,255,255,.4) in dark (was .28), in css/styles.css and parents/parents.css. Badge v2.29. Checks 1 to 3 passed (2.50). Committed locally only: not pushed to staging or main (Jordan's word first). The landing page (landing/index.html, --line) still has the old values; left alone (Jordan's word first). Next numbers: decision 190, question 92, design S1.48, Swim Opt 2.30.

Changes on 13 November 2026 (version f): Jordan found the landing page's Athletics Staff sign in did not work (athletics main has no app; only docs and design). Given the choice of putting athletics on main or pointing the buttons at staging, Jordan said "staging" (decision 188). The landing page's Athletics Results and Staff sign in now open athletics/staging/parents/ and athletics/staging/ (landing/index.html; uploaded to the hammerpest.github.io repo through github.com, 0a850b6, Pages deploy succeeded). When athletics main gets the app, point them back to athletics/parents/ and athletics/. Next numbers: decision 189, question 92, design S1.48, Swim Opt 2.29.

Changes on 13 November 2026 (version e): Jordan said "Yes, push staging" for athletics: Aths Opt 2.2 (the swimming S1.46 look in the athletics app, built from this session) was uploaded through github.com (the athletics repo has no push token) and all five staging deploys succeeded (athletics PROJECT-STATE version bu). New problem 25: the school network's Fortinet filter blocks onlinecarnivals.au ("Fortiguard SDNS Blocked Page"), so devices on school Wi-Fi cannot open the apps at the new address; github.com still works. New question 91 (Jordan: "I'll sort that later"). Next numbers: decision 188, question 92, design S1.48, Swim Opt 2.29.

Changes on 13 November 2026 (version d): Jordan said "you do 1. 2. done. 3. yes change." (1) Landing page pushed: uploaded index.html through github.com in Jordan's Chrome (commit 63b6997 in hammerpest.github.io); onlinecarnivals.au shows the finish line. The local folder ../onlinecarnivals-site now matches GitHub (it had a .nojekyll file that was never on GitHub; the old local commit stays in its reflog). That repo still has no push token, so later landing changes go through the upload page or a token. (2) Jordan ran the new 03-parent-results.sql on staging (step 36 done). (3) Question 90 answered (decision 187): Swim Opt 2.28 (447de58) makes the Announcer "In the water now" label navy in the light theme; checks 1 to 3 passed; pushed to staging and main. Next: step 37, athletics then cross country. Next numbers: decision 188, question 91, design S1.48, Swim Opt 2.29.

Changes on 13 November 2026 (version c): Jordan said "build those changes, commit, push changes up to 2.25", then to ask about athletics and cross country. Built as one release, Swim Opt 2.27 (b0e7cdb; badge v2.27, as 2.26 was already live): 2.22 (171, 172), 2.23 (problem 24) and 2.25 (job screens, S1.46 version 4), plus the landing page finish line (185). Checks 1 to 3 passed (2.48). Pushed to staging and main (both links checked serving v2.27). The landing page is committed in the hammerpest.github.io folder (onlinecarnivals-site) but NOT pushed: that repo has no push token on this Mac (step 38). Jordan to run the new supabase/03-parent-results.sql on the staging project (step 36). New question 90 (Announcer "In the water now" label contrast). Next: Jordan says how to start the athletics and cross country updates (step 37). Next numbers: decision 187, question 91, design S1.48, Swim Opt 2.28.

Changes on 13 November 2026 (version b): new session (SWIM 09). Jordan said 2.22, 2.23 and 2.25 are built together as one batch, with a few more items Jordan is still sending; nothing is built until Jordan says "Go" (decision 186). First new item: on the landing page the yellow runner dot stopped in an awkward spot under Staff sign in. Design S1.47 sample drawn (look only, nothing live changed): design/S1.47-landing-runner.html, with three endings (A fizzle out, B finish line, C finish line and sparks). Jordan picked "B Finish line" (decision 185). Not built; it goes into landing/index.html with the batch. The 2.24 check 1 shots (session 99f9f383 scratchpad) are gone, so check 1 for the batch starts by shooting the current build. Next numbers: decision 187, question 90, design S1.48.

Changes on 13 November 2026 (version a): Jordan said "Do the renames". Done in Jordan's Chrome: GitHub repo ccas-swimming-carnival renamed to swimming, and ccas-athletics renamed to athletics. There is no cross country repo on GitHub yet, so the landing page Cross Country links (crosscountry/ and crosscountry/parents/) still show an error until that app is published in a repo named crosscountry. New links, all checked: https://onlinecarnivals.au/swimming/ (main, Swim Opt 2.26), /swimming/staging/, /swimming/parents/; https://onlinecarnivals.au/athletics/ and /athletics/staging/ (athletics main has no app yet, so /athletics/ and /athletics/parents/ show the athletics main page or not found; /athletics/staging/parents/ loads). The old links (hammerpest.github.io/ccas-swimming-carnival/ and onlinecarnivals.au/ccas-swimming-carnival/) stop working once GitHub's cache clears, so staff and parents need the new links. Git remotes: left on the old addresses, because GitHub forwards pushes from a renamed repo and the swimming push token in the Keychain is saved under the old path (credential.useHttpPath is on). Claude could not copy the token to the new path (blocked by the safety check). To move to the new address later, Jordan sets the remote to https://github.com/hammerpest/swimming.git and enters the token once when git asks. The athletics repo has no push token saved under any path (this was true before the rename). The athletics session was told about its rename and the link chip in its design/make_boards.py. Next step 33 is done except: verify the domain in GitHub account settings, Pages; the cross country repo; check the six landing page links on a phone.

Changes on 12 November 2026 (version q): HTTPS is on. GitHub issued the certificate for onlinecarnivals.au within minutes; Claude ticked Enforce HTTPS in the Pages settings of hammerpest.github.io and of ccas-swimming-carnival (each repo has its own box). https://onlinecarnivals.au/ (landing page), /ccas-swimming-carnival/ (main, 2.26), /ccas-swimming-carnival/staging/ and /ccas-swimming-carnival/parents/ all load over https; http forwards to https (GitHub's servers were still catching up on the swimming pages when checked). Jordan added the fourth A record (185.199.111.153; Crazy Domains showed it and the www CNAME as Pending, though www already worked). The athletics and cross country apps also moved with the domain: hammerpest.github.io/ccas-athletics-carnival/ and /ccas-cross-country/ now forward to https://onlinecarnivals.au/... (their sessions should know). Staff links: the old hammerpest.github.io links keep working; the new address is https://onlinecarnivals.au/ccas-swimming-carnival/ (parents: .../parents/). Next step 33 left: the repo renames (swimming, athletics, crosscountry) so the landing page's six links work, on Jordan's word. Ask now: whether to do the renames. Next numbers: Swim Opt 2.25 (job screens), then 2.27, design S1.47, decision 185, question 90.

Changes on 12 November 2026 (version p): Jordan changed the Crazy Domains DNS (the two parking A records to 27.124.125.171 replaced; A records for onlinecarnivals.au to GitHub's 185.199.108.153, .109, .110, Jordan adding .111; CNAME www to hammerpest.github.io). It showed worldwide within minutes. Claude then set the custom domain onlinecarnivals.au in the hammerpest.github.io Pages settings: GitHub's DNS check passed. Live and checked: http://onlinecarnivals.au/ shows the landing page (title Online Carnivals); the old swimming links now redirect and work: onlinecarnivals.au/ccas-swimming-carnival/ (main, Swim Opt 2.26), /staging/ and /parents/. Not yet: HTTPS. GitHub has not issued the certificate yet ("Enforce HTTPS unavailable"; can take up to a day), so for now the site is http only and the browser shows Not secure; copy buttons that use the clipboard may not work until then. Next: when GitHub offers it, tick Enforce HTTPS; then the repo renames on Jordan's word (the landing page's six links show not found until then). Ask now: none until HTTPS is ready. Next numbers: Swim Opt 2.25 (job screens), then 2.27, design S1.47, decision 185, question 90.

Changes on 12 November 2026 (version o): Jordan said "Start domain steps" and "do it on chrome", then "push first". Swim Opt 2.26 pushed to main (b40f310); main and staging both run 2.26 (checked: APP_VERSION "2.26", /staging/, /parents/ and /staging/parents/ all load). Domain steps (next step 33) so far, done in Jordan's Chrome: public repo hammerpest/hammerpest.github.io made, holding the landing page (landing/index.html, Swim Opt 2.21, one commit b254e5c); Pages on from main; the landing page is live at https://hammerpest.github.io/ (its six app links show not found until the repo renames). A copy with a CNAME file is in the folder SWIM 2027- App/onlinecarnivals-site (not pushed; GitHub's copy is the one that counts). Lesson: Claude set the custom domain onlinecarnivals.au in Pages before the DNS change, and GitHub at once redirected every hammerpest.github.io address, including the swimming app and parents page, to onlinecarnivals.au, which still points at the Crazy Domains parking page (27.124.125.171), so the app links were broken for about 10 minutes. Claude removed the custom domain and the links work again. Order from here: (1) Jordan logs in to Crazy Domains; Claude, in Jordan's Chrome, removes the parking A record and any www record, adds A records @ to 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153 and CNAME www to hammerpest.github.io; (2) wait until onlinecarnivals.au resolves to those addresses; (3) only then set the custom domain onlinecarnivals.au in the hammerpest.github.io Pages settings (the old app links then redirect to onlinecarnivals.au/ccas-swimming-carnival/ and keep working); (4) tick Enforce HTTPS when offered; (5) the repo renames, on Jordan's word. Optional, safer: verify onlinecarnivals.au in GitHub account settings, Pages, before step 3. Ask now: Jordan to log in to Crazy Domains. Next numbers: Swim Opt 2.25 (job screens), then 2.27, design S1.47, decision 185, question 90.

Changes on 12 November 2026 (version n): Jordan asked to remove Change year from everyone except the Carnival Organiser (decision 184). Other PINs never had it; the Organiser PIN showed it on every job screen. Swim Opt 2.26 (6d45c92): Change year now shows only on Choose your job and the Carnival Organiser screen, and still on any screen while a past year is open, since it is the way back to the current year (the look-only notice says to use it). Badge v2.26. 2.25 stays the number for the job screens look. Checks: flow and 2.7 tests pass; check 1 against shots224b: only the 38 Organiser shots differ (the badge); check 3 (separate agent, 126 states, both themes, three sizes): no faults, job headers opened by the Organiser PIN now match each job's own PIN pixel for pixel, Change year 48 px tall, past year works, no errors; check 2 in the built-in browser on the staging link in test mode: passed, no console errors. Pushed to staging only; main stays on 2.24. Check 1 reference shots for the next build: b226/shots226 in the scratchpad of session 99f9f383. Ask now: Jordan's OK on 2.26 on staging, then whether to push main; the go-ahead for 2.25. Next numbers: Swim Opt 2.25 (job screens), then 2.27, design S1.47, decision 185, question 90.

Changes on 12 November 2026 (version m): Jordan said "Push main" after viewing 2.24 on staging. Main fast-forwarded to staging (38127c2..63c1cb1) and pushed; the main link checked serving Swim Opt 2.24 (APP_VERSION "2.24", index.html comment, ticker on /parents/). Both links now run 2.24, including the 2.21 landing page file (landing/index.html, not published by the Pages workflow). No SQL change. js/core.js (paused 2.23 work) stays uncommitted. Ask now: the go-ahead for Swim Opt 2.25 (job screens, S1.46 version 4). Next numbers: Swim Opt 2.25, design S1.47, decision 184, question 90.

Changes on 12 November 2026 (version l): Jordan said "Start 2.24", then "commit, push and have it ready for me to view online". Swim Opt 2.24 built and committed (9c94651): the S1.46 version 4 look on the parents page and the app PIN, Which carnival and Choose your job screens (decisions 178 to 183). Parents page: ticker (pool, confirmed date, houses), brand bar header, big uppercase heading with the last word yellow, lanes in place of cards, outlined house places (a tie such as "=1" takes the room it needs), bars that grow once per visit with the yellow runner dot, Mono uppercase tabs, theme colour yellow. App home screens: ticker (carnival name, pool, date once confirmed, staff sign in line, houses), brand bar header, outlined keypad, job lanes with outlined numbers, the Organiser lane navy, a yellow oval round the current year, and on a Mac with a mouse (not under reduced motion) the lanes slide in the first time the screen shows, the job names scramble in, and pointing at a lane fills it navy with the runner dot. Every job screen unchanged; badge v2.24. Checks: all tests pass (engine, parents, flow, 2.7, 2.16, 2.18, multitimer); tests/parents_test.py now reads words as written (the look shows some in uppercase); tests/baseline_shots.py holds the ticker still and waits for the job lanes to settle. Check 1 against 2.21: only the 40 home screen shots and the Organiser badge differ (a one-off phone dark set re-run clean); the new screens match the S1.46 mock-up apart from moving parts. Check 2 ran in the built-in browser at Jordan's word ("Use built-in browser"): Claude in Chrome ran the page but its screenshot and page reading timed out on every page, an extension fault. Found and fixed: a tied house place "=1" ran into the house dot. Check 3 (separate agent) found and Claude fixed: the parents Records row kept a fill not in the mock-up; tile names for screen readers ran words together; a hover glow could stick on touch screens; the check 1 tiles shots caught the animation. Pushed to staging only (Jordan to view at /staging/ and /staging/parents/); main stays on 2.20. js/core.js (paused 2.23 work) stays uncommitted. Check 1 reference shots for the next build: shots224b in the scratchpad of session 99f9f383. Ask now: Jordan's OK on 2.24 on the staging link, then whether to push main. Next numbers: Swim Opt 2.25 (job screens), design S1.47, decision 184, question 90.

Changes on 12 November 2026 (version k): Jordan answered questions 86, 87 and 88 (decisions 181, 182, 183): build everything before February, ticker on the parents page and the PIN screens only, keep the runner dot. Build plan (step 34, each part on Jordan's word, each through checks 1 to 3): Swim Opt 2.24, the parents page and the PIN, Which carnival and Choose your job screens (with the ticker and the Mac lane effects); Swim Opt 2.25, every job screen. 2.22 (decisions 171, 172) and 2.23 (slip reader, problem 24) keep their numbers. Check 1 for 2.24 and 2.25 compares with new reference shots of S1.46 version 4 (the mock-up shots), not with 2.20, since every screen changes on purpose. Ask now: none; waiting on Jordan's word to start 2.24. Next numbers: Swim Opt 2.26, design S1.47, decision 184, question 90.

Changes on 12 November 2026 (version j): Jordan said "Version 4 OK" (decision 180): S1.46 version 4 (https://claude.ai/artifact/TwFDWcuA9FokXy54E6fhss) is the approved look for the redesign, including Claude's calls listed in version i (Recorder with the navy header, the four screens without a note following their job's notes, Results HRIS drawn like Results a race). Not built. Ask now: 86, 87, 88, which set what the build covers and in what order. Next numbers: Swim Opt 2.22, design S1.47, decision 181, question 90.

Changes on 12 November 2026 (version i): Jordan asked for each screen side by side with a click to keep or change it. The S1.46 page (same link, https://claude.ai/artifact/TwFDWcuA9FokXy54E6fhss) now has three buttons under every screen, saved to the page: Keep old, Use new, New with changes (with a note). Jordan picked 28 of 29 screens (decision 179): Use new for all 5 parents page screens, the PIN screen, and the Recorder (both screens); New with changes for the rest. Notes: keep the navy header ("blue ribbon") on the job screens; make the Marshal Go button much bigger; keep the navy inside of the Time Slips camera button; a small oval around the chosen year on Which carnival; on a Mac, give the Choose your job titles the landing page's lane effects. Question 89 answered (navy header on job screens, brand bar on the PIN, Which carnival and Choose your job screens). S1.46 redrawn as version 4 to match. Not picked: Results, HRIS team list (drawn like Results: a race). To confirm: the Recorder was picked Use new but now has the navy header like every other job screen; four New with changes screens had no note and follow their job's other notes; the Time Slips note asked for a bigger green Go, but there is none on that screen. Ask now: 86, 87, 88, and Jordan's OK on S1.46 version 4. Next numbers: Swim Opt 2.22, design S1.47, decision 180, question 90.

Changes on 12 November 2026 (version h): Jordan said part C looked "almost identical" to the old job screens and asked to make them suit the new ones; the new parents home, event results and house points "look really good". S1.46 part C redrawn (version 3 of the same page, https://claude.ai/artifact/TwFDWcuA9FokXy54E6fhss) in the parents page look: the navy header becomes the landing brand bar (page background, uppercase title, Mono line, yellow Job button, dashed line), boxes and navy result bars become lanes with uppercase titles, big uppercase headings and race names, Mono labels, main actions (Next race, Next heat, Times checked) yellow with navy text, other buttons outlined, house points with the runner dot, a dashed yellow Time Slips camera frame, Organiser sections as lanes. The header change also shows on the part B screens (redrawn). Kept: pool and lanes, medals, house colours, pink swapped times, yellow check boxes, chips, race badge, clock, time sizes, tap sizes. Two faults found and fixed in the mock-up before showing: the phone Place Judge and Announcer header was 3 to 13 px too wide; the Recorder race title missed the new style. Whole flow run: 376 screens, no page errors, none wider than its screen. This answers question 89 by proposal (header becomes the brand bar), to confirm. Ask now: Jordan's OK on part C version 3, and 86, 87, 88. Next numbers: Swim Opt 2.22, design S1.47, decision 179, question 90.

Changes on 12 November 2026 (version g): Jordan said "evrything looks great. So can you mock up the rest ?" (decision 178: the S1.46 look for the parents page and the app PIN and job choice screens, parts A and B, is OK; not built yet). S1.46 part C drawn on the same page (https://claude.ai/artifact/TwFDWcuA9FokXy54E6fhss, version 2): the job screens in a calm version of the landing look, 21 screens now beside S1.46 on iPhone, iPad landscape and MacBook, light and dark. Changes: landing page background, a yellow dashed line under the navy header, uppercase headings and race names, Mono labels and table headings, picked choices and main buttons yellow with navy text, Organiser sections as lanes with a yellow bar on the open one, 12 px corners. Kept exactly: navy header, pool and lanes, medals, house colours, pink swapped times, yellow check boxes, chips, race badge, clock, times. Nothing moves on job screens. The whole flow was run with the new look: 376 screens, no page errors, none wider than its screen. Questions 86 to 89 still open (86 now: build all of A, B and C, or only some before February). Script and CSS: side-session notes folder local_47ebf7a9.../s146 (theme.css, jobs.css, shootC.py). Next numbers: Swim Opt 2.22, design S1.47, decision 179, question 90.

Changes on 12 November 2026 (version f): Jordan said "Yes, carry on" to mock-ups from the redesign prompt. Design S1.46 drawn (look only, nothing built, no app file changed): https://claude.ai/artifact/TwFDWcuA9FokXy54E6fhss. Part A, the parents page (home, one event, all events, houses, find), and part B, the app PIN, Which carnival and Choose your job screens, each shown now beside S1.46, light and dark, iPhone, iPad and MacBook (parents page iPhone and MacBook). The landing theme: yellow ticker, big uppercase headings with the last word yellow, dashed lane lines in place of cards, outlined numbers, Mono labels, yellow picked buttons, the runner dot on the house bars; job tiles become full-width lanes; the navy app header stays. Left off: grain, glitch, scramble, pointer glow, magnetic buttons. Medals, house colours, chips, NEW RECORD tag and every word unchanged. Checks on the shots: no sideways scroll, no new buttons under 48 px, no page errors, lowest text contrast 4.56:1 (light-theme dark yellow). Part C (job screens) waits for Jordan's OK on A and B. Mock-up script and theme layer: side-session notes folder local_47ebf7a9.../s146. New questions 86 to 89 (Ask now). Next numbers: Swim Opt 2.22, design S1.47, decision 178, question 90.

Changes on 12 November 2026 (version e): new session (SWIM 08). Checked GitHub: both branches are still at version k (Swim Opt 2.20); local staging is 7 commits ahead (versions l and m of 10 November, 11 November a, 12 November a to d, and Swim Opt 2.21 the landing page). Jordan said push "later". Claude gave Jordan the domain steps in order (new next step 33). Jordan asked for a prompt to redesign the other pages to match the landing page: written as design/landing-theme-redesign-prompt.md (design only, S1.46, parents page and home first, calm job screens, nothing built without Jordan's OK; new next step 34). Section 0 corrected: the slip reader second try is Swim Opt 2.23, not 2.21. Ask now: none. Next numbers: Swim Opt 2.22, design S1.46, decision 178, question 86.

Changes on 12 November 2026 (version d): Jordan said "Keep both" (decision 177): the landing page keeps the darker light-theme Cross Country green (#15783e) and the lanes above the pointer glow. Swim Opt 2.21 stands as committed (5815521), not pushed. Ask now: none. Next: Swim Opt 2.22 (decisions 171 and 172) when Jordan says; the domain steps when Jordan is ready. Next numbers: Swim Opt 2.22, design S1.46, decision 178, question 86.

Changes on 12 November 2026 (version c): Jordan said "Yes, fix all four" (decision 176). Swim Opt 2.21, the onlinecarnivals.au landing page in landing/index.html, now has: lanes that never shrink below their buttons on screens up to 760 px tall (the page scrolls a little instead; the ticker, bar, headline and footer keep their size); light-theme "MARKS." in #8a6c00; dark navy text on the gold Athletics lane when hovered or focused; focus rings that show on every background. The same checks found two more of the same kind, fixed the same way and to confirm with Jordan: the light-theme Cross Country green is a little darker (#15783e, was #1a8a4a) so white text on its hover passes; and the lanes now sit above the pointer glow, so a hovered lane is no longer tinted by it (dark Cross Country text was 4.36:1). Also: the theme button's screen reader name matches its text, and reduced motion stops every movement. Check 1 PASSED (0 of the app screens differ from 2.20; the app is unchanged). Check 2 PASSED (Claude in Chrome: no buttons cut off in a short window, no console errors). Check 3 PASSED on the third review (lowest contrast 4.79:1; no sideways scroll, no button cut off, ticker 36 px, at 9 sizes, both themes, motion on and off). Committed on staging, not pushed. The athletics session's mock (docs/landing-mock/d-track.html) still has the old faults. Next numbers: Swim Opt 2.22, design S1.46, decision 177, question 86.

Changes on 12 November 2026 (version b): Jordan said "lets not worry about selling at this point. Lots of testing to come." Selling to other schools and the multi-school work are parked (decision 175); testing comes first. The domain steps (Crazy Domains DNS, the hammerpest.github.io repo, renaming the app repos) are given to Jordan but not done. Ask now: the OK on the four landing page look fixes. Next numbers: Swim Opt 2.22, design S1.46, decision 176, question 86.

Changes on 12 November 2026 (version a): Jordan bought onlinecarnivals.au from Crazy Domains (decision 173). The business is planned to be called "On Your Marks" (decision 174; ASIC business name and IP Australia trade mark searches not done yet). Jordan says the apps were built at home, in their own time, with their own Claude account (recorded, not legal advice). Long-term aim: many schools sign in at onlinecarnivals.au and get 1, 2 or 3 carnivals depending on what they buy (needs school accounts, per-school data rules, a paid Supabase plan, a privacy policy and data terms; and house names and colours set per school, since Bradman, Jackson and Newcombe and the navy and yellow are CCAS's). Not planned in detail yet; the February 2027 swimming carnival comes first. Landing page (the athletics session's design D, "The Track"): placed in landing/index.html as Swim Opt 2.21, with relative links (swimming/, swimming/parents/, athletics/, athletics/parents/, crosscountry/, crosscountry/parents/), title "Online Carnivals" and a new footer line. Check 1 PASSED (0 of the app screens differ from 2.20), check 2 PASSED (Claude in Chrome, no console errors), check 3 FAILED on five faults that are also in the approved mock: buttons cut off on small phones (375 x 667, 320 x 568), light-theme "MARKS." at 2.69:1, white on the gold Athletics hover at 2.7:1, a faint focus ring in light theme, and the focus glitch still moving with reduced motion. The reduced motion fault and a screen reader label on the theme button are fixed (no look change); the other four wait for Jordan's OK (look change). Not committed. Planned addresses (paths): onlinecarnivals.au, /swimming, /athletics, /crosscountry, from a new repo hammerpest.github.io with the custom domain, and the three app repos renamed swimming, athletics and crosscountry. No DNS change, repo rename or push yet. Swim Opt numbers move on: 2.21 the landing page, 2.22 decisions 171 and 172, 2.23 the slip reader second try. Ask now: the OK on the four landing page fixes. Next numbers: Swim Opt 2.22, design S1.46, decision 175, question 86.

Changes on 11 November 2026 (version a): Jordan answered questions 84 and 85. 84: "yes do that" (decision 171): on the parents page, when two swimmers share a first initial and surname, show the first two letters of the first name for those two only ("Le Bell" and "Lu Bell"); everyone else stays "J Dennis". 85: the timer prints race 105 as "LANE MODE 1/105"; when the number before the "/" is not 1 (for example "2/105"), ignore it: the race is always the number after the "/" (decision 172). Problem 23 (races 100 and up always refused) to be fixed with 172. Neither is built yet: planned as Swim Opt 2.21 together (no look change for 172; 171 changes only names on the parents page). Swim Opt 2.21 slip reader second try (problem 24): Jordan said go on 10 November, then "stop for now" partway. Progress (nothing committed): the cleaned photo reads well, but the faint start time misreads (11.966 for 11.986), so every lane fails the stop-minus-start check; a scratch fix (a start time most lanes agree on) gets 7 of 8 lanes sure and right on tests/slip-photo-2.jpg, lane 5 yellow, no wrong sure lane in any test photo; the race number part is not solved yet (check 3's race 10 slip votes 19). Notes and scripts: side-session notes folder local_4e38e21f.../slip-reader/2.21-progress.md. Uncommitted in the repo: js/core.js parseSlip also returns each lane's stop clock and the start clock (no change to what it decides). The second try may become Swim Opt 2.22 if 171 and 172 go first. Ask now: none. Next numbers: Swim Opt 2.21, design S1.46, decision 173, question 86.

Changes on 10 November 2026 (version m): handover at Jordan's request. Jordan said "not yet, later" to Swim Opt 2.21 (the slip reader second try for speckled or shaded photos, problem 24). Section 0 brought up to date. The next session starts from section 0, then the "Ask now" line in section 6. Ask now: 84, 85. Waiting on Jordan: the four privacy summary suggestions (31.4), and when to build 2.21. Next numbers: Swim Opt 2.21, design S1.46, decision 171, question 86.

Changes on 10 November 2026 (version l): Jordan sent a real phone photo of a printed (photocopied) test slip that 2.20 cannot read (saved as tests/slip-photo-2.jpg; made-up times, same as the sample). Cause found (problem 24): the photocopy's grey speckle and darker shaded box turn into black dots when the photo is made black and white, so the reader sees mostly specks and finds no LANE MODE line; the race-number fix in 2.20 never runs. A scratch test that first evens out the background shading and removes specks (prototype in the side-session notes folder, slip-reader/prep_proto.js) gets race 1 and 7 of 8 lanes from this photo, but some times are misread (lane 7 29211, lane 5 27.78) and the race number is still unsure; used on clean photos it makes them worse, so it must only be a second try when the first reading fails. Not built. Next: Swim Opt 2.21, slip reader second try for shaded or speckled photos, tested on both photos (question 30 still wants a real Quantum slip). Ask now: 84, 85, and the go-ahead for 2.21.

Changes on 10 November 2026 (version k): Jordan said "Push both". Swim Opt 2.20 pushed to staging and main (c04d3ae); both links checked serving 2.20 (APP_VERSION "2.20", index.html comment, slipRaceVote in js/slip-reader.js). No SQL change. Jordan can try the printed test slips again on either link (close and reopen the tab first; the Organiser badge shows v2.20). Ask now: 84, 85.

Changes on 10 November 2026 (version j): Jordan printed test slips and the phone kept saying "Could not read the slip". Jordan sent a sample photo (tests/slip-sample-1.png, made-up times, the decision 110 layout; the real Quantum slip comes when the new timer arrives). Cause: every lane and time read right, but the printer's wide gap in "LANE MODE 1/ 1" made the two readings give different race numbers ("/59" and "/7 1"), so the race was unsure and the photo refused. Jordan said "Yes, build 2.20" (decision 170). Swim Opt 2.20 built (2.47): when the two readings disagree on the race number, the LANE MODE line is read again close up to settle it. No screen change. Checks 1 to 3 PASSED (check 3 failed once first: a blurred race 10 slip was accepted as 19; fixed). Committed on staging, not pushed. New problems 22 and 23, new question 85. Ask now: 84, 85.

Changes on 10 November 2026 (version i): Jordan said "Push both". The live test fix and version h pushed to staging and main (e542426). No app change: both links still run Swim Opt 2.19. Ask now: 84 (and the four privacy summary suggestions, step 31.4).

Changes on 10 November 2026 (version h): Jordan said "Yes, fix the test". Next step 32 done, no app change. Cause: on the real site the Time Slips PIN reads the photo for real and has no practice buttons (A4), but tests/flow.py and the offline step of tests/supabase_live.py still used the 2.0 practice reads; the flow stopped there, so the new-carnival checks failed too. Fix: on the real site both open Time Slips with the Organiser PIN (which shows the practice buttons) and pick Read OK; test mode is unchanged (flow passes). supabase_live.py now also saves the staging settings before its reset and puts them back at the end (this run had none to keep: the run before had already cleared them, so the staging settings are still the defaults). Run on staging: 39 of 39 pass, including the 8 parents checks. Committed on staging, not pushed. Ask now: 84.

Changes on 10 November 2026 (version g): Jordan ran the new supabase/03-parent-results.sql on the staging project and tried 2.19 ("done and working"). Claude ran tests/supabase_live.py on staging: all 8 new parents checks pass on the real project (off until turned on, no table access, no student or device ids, unknown ids hashed, names off by default, unfinished event held back, tiny answer, first initial and surname). 12 older checks failed: the six-device flow run against the live address and the Time Slips offline photo step. That script has not changed since 28 October (Swim Opt 2.0) while the Time Slips screen has (multitimer and later); 2.19 does not touch flow.py or Time Slips, and the same flow passes in test mode. New next step 32: bring tests/supabase_live.py up to date. Note: its reset deletes the staging settings (config), so the parents page is off and settings are back to the defaults on staging. Jordan said "push": Swim Opt 2.19 pushed to main (bf08a26); both links checked serving 2.19. Next steps 30 and 31 closed except the privacy summary suggestions (31.4). Ask now: 84.

Changes on 10 November 2026 (version f): Jordan said "Commit, push staging". Swim Opt 2.19 committed (551af1c) and pushed to staging; the staging link checked serving 2.19 (APP_VERSION "2.19", index.html comment, OSEC.parents in js/ui5.js, localAnswer in parents/parents.js). Main is still on 2.18. Next step 31 now starts at 31.2: Jordan runs the new supabase/03-parent-results.sql on the staging project, then tries it on the staging link, then says when to push main. Ask now: 84.

Changes on 10 November 2026 (version e): Jordan said "ok" to S1.45 (decision 169, passed on from another session). Swim Opt 2.19 built (2.46): Carnival Organiser section 9 Parents page, names off by default (first initial and surname when on), unfinished events held back on the server unless "show before final" is ticked, tabs and home cards follow the ticks, test mode for the parents page. Checks 1 to 3 PASSED (check 3 failed once first; all fixed). Not committed, not pushed. Privacy summary: four suggestions laid in the doc for Jordan to accept (step 31). New question 84 (two swimmers with the same initial and surname). Next step 31: Jordan says when to push; then runs the new supabase/03-parent-results.sql (this also covers next step 30's re-run). Next numbers: Swim Opt 2.20, design S1.46, decision 170, question 85. Ask now: 84.

Changes on 10 November 2026 (version d): Design S1.45 drawn (look only, nothing built): https://claude.ai/artifact/2yzUeX8uMwzpZtsdcfPUvS. Carnival Organiser section 9 Parents page (switch, link and Copy link, six ticks, No names or First initial and surname, show before final tick) on MacBook light and dark, iPad portrait and iPhone; the parents page on an iPhone in light and dark with names off, names on (J Smith style), Find by surname, Provisional, tabs that follow the ticks, and off. Drawn with the app's own CSS and made-up test data; no sideways scroll, no page errors. Mock-up script and page copy in the side-session notes folder (local_4e38e21f.../s145). Seen in passing, already in the 2.8 look: on Houses, "=2nd" sits tight against the house name. Ask now: Jordan's OK on S1.45 (new question 83).

Changes on 10 November 2026 (version c): Jordan answered question 81 (passed on from another session): "J Dennis and start off" (decision 168). Names on the parents page are first initial and surname, and start off. Decision 149's name format replaced for the parents page. Next: draw S1.45. Ask now: Jordan's OK on Swim Opt 2.24 (staging link), then push main?

Changes on 10 November 2026 (version b): Jordan answered (passed on from another session): 79 "GO" (decision 165), 80 "ok" (166), 82 "Yes" (167). On 81 Jordan wants names shown as first initial and surname, for example "J Dennis"; question 81 rewritten (default off or on, and the full surname). Ask now: none.
- (Later: Jordan will sort it, 13 November 2026) 91. (13 November 2026) The school's Fortinet filter blocks onlinecarnivals.au (problem 25). Will Jordan ask ICT to allow onlinecarnivals.au (and its paths /swimming, /athletics, /crosscountry), or should staff use phones on mobile data? Suggested: ask ICT to allow the whole domain, before the practice sit-down.
- (Closed by 187) 90. (13 November 2026, check 3 on 2.27) On the Announcer screen in the light theme, the small "In the water now" label is pale blue-grey on the light background (about 1.6 to 1. It was white on navy before). It is as drawn in S1.46 version 4. Make it darker (navy, a small look change), or keep as drawn?

Changes on 10 November 2026 (version a): Jordan asked for a parents results page like the athletics one (Aths Opt 1.7). Step 1 done (nothing built): the existing swimming parent page (Swim Opt 2.8, S1.43) compared with the athletics version, in new section 2.45. Most of it is already there; missing are the names choice (off by default), holding back unfinished results on the server, the "show before final" tick, the Organiser section with its switch, ticks and copy link, a test mode for the page, and parent tests. Planned as Swim Opt 2.19, design S1.45, Organiser section 9 (swimming has 8 sections, so not 10). New questions 79 to 82. Ask now: 81.

Changes on 9 November 2026 (version v): Jordan said "Push both". Swim Opt 2.18 pushed to staging and main (e793adf); both links checked serving 2.18 (APP_VERSION "2.18", index.html comment, agesPanel in js/ui5.js, ageGrp in parents/parents.js). Next step 30 now: Jordan runs supabase/03-parent-results.sql again on the staging project, and tries 2.18. Handover: the next session starts from section 0. Ask now: none.

Changes on 9 November 2026 (version u): Jordan said "Yes, build 2.18". Swim Opt 2.18 built (2.44): Primary or Secondary carnival and age switches (S1.44). Checks 1 to 3 PASSED (check 3 failed twice first; all fixed). Committed on staging, not pushed. New next step 30 (Jordan looks at 2.18, then push; then run supabase/03-parent-results.sql again on the staging project). Ask now: none.

Changes on 9 November 2026 (version t): Jordan said "S1.44 all ok" (decision 164) and answered question 78 (decision 163): primary relays are Junior (8, 9, 10) and Senior (11, 12). S1.44 redrawn to fit 160: in section 3 Program, a "Carnival" choice (Primary, ages 8 to 12; Secondary, ages 13 to 18), then an Age groups table with a switch for each age of that carnival, then the races. Primary: five age races x 5 ages x 2 = 50, 200 m freestyle greyed "Not swum at primary", both relays Junior (8 to 10) and Senior (11 and 12), 4 races each, 58 races in all. Secondary: unchanged, 74 races. Screenshots (app's own CSS, MacBook light and dark, iPad portrait, iPhone, no sideways scroll) in this session's scratchpad (ages/S1.44b-*). Next: build as Swim Opt 2.18 on Jordan's go-ahead. Ask now: none.

Changes on 9 November 2026 (version s): Jordan answered questions 75, 76 and 77 (decisions 160, 161, 162): primary is a separate carnival; primary swims every 50 m race, the 100 m freestyle and the 4 x 50 m relays (no 200 m freestyle); primary results go to the same next level as high school (the same HY3 file). Jordan said "commit. push." New question 78 (primary relay groups). S1.44 still needs Jordan's OK before it is built, and should be redrawn to match 160 (one carnival is primary or secondary, so a carnival-type choice may suit better than a mixed age table). Ask now: 78, and the OK on S1.44.

Changes on 9 November 2026 (version r): Jordan said the carnival must also cover primary students, ages 8, 9, 10, 11 and 12, with a Carnival Organiser setting to turn ages on or off like the events. Mock-up drawn as S1.44 (look only, nothing built): in section 3 Program, a new "Age groups" table above the races, rows 8 & under to 18 and over in Primary (8 to 12) and Secondary (13 to 18) blocks, each with a switch and an "All on" button; the youngest age on is called "& under" and the oldest "and over"; the Groups and Races columns and the race total follow the ages on (all 11 on: 22 races per age event, 124 races). Drawn with the app's own CSS; screenshots MacBook light and dark, iPad portrait, iPhone, no sideways scroll. Waiting for Jordan's OK on S1.44 and answers to new questions 75 to 77. This is a scope change: until now the app had secondary age groups only (13 & under to 18 and over). Ask now: 75, 76, 77 (and 74 waits on the Meet Manager import).

Changes on 9 November 2026 (version q): question 74 answered in part: Jordan is sending the HY3 test file (SWIM 2027- App/CCAS test HRIS 2027.zip, with the .hy3 inside) to the Meet Manager person. Waiting on their import result and screenshots. Ask now: none (step 7 waits on the import).

Changes on 9 November 2026 (version p): Jordan wants the end-of-carnival export made correct and ready for Meet Manager (step 7). Checked: tests/hy3.test.js passes on 2.17, and tools/make_test_hy3.js still makes a file identical to "SWIM 2027- App/CCAS test HRIS 2027.hy3" (apart from the made date and time in the A1 line), so the 2 November test file is still the right one to try. Nothing is proven in Meet Manager yet. New question 74. Ask now: question 74.

Changes on 9 November 2026 (version o): Jordan asked for a print version of the practice pack. Made a 9-page A4 PDF: "SWIM 2027- App/CCAS swim practice pack.pdf" (page 1 who does what and before people arrive, pages 2 and 3 the race script and finish, pages 4 to 9 one job card each in larger type). The published page got the same print layout. No app change. Ask now: none.

Changes on 9 November 2026 (version n): Jordan said "Yes, make it". Practice pack for the sit-down (step 29) made and published, private: https://claude.ai/artifact/1cJ2Wc1arDzLCFZMVncqVz. It has who does what (job, device, PIN, a blank for the person), what to do the day before and on each device, a six-race script (normal flow; Undo last and a typed time; 100 m multitimer with a false start and a DNS; a relay; Change an earlier race and a relief judge reopening the app; Cancel this race (not swum) and Set next race number), the finish (backup, Clear practice data, three questions per person) and one job card per job. Button names checked against the 2.17 code. No app change. Ask now: none.

Changes on 9 November 2026 (version m): Jordan said "Not yet" to turning the "to plan" list (2.31) into a checklist; step 14 stays open. Jordan named the next step: a sit-down with about 5 or 6 people, each on the device they will use on the day, running a few races to test and learn (new next step 29). No app change. Ask now: none.

Changes on 9 November 2026 (version l): Jordan said "Push both". Swim Opt 2.17 pushed to staging and main (4c260d8); both links checked serving 2.17 (index.html comment, APP_VERSION "2.17", the saveFinish change in js/ui2.js). No SQL change. Next step 28 closed. Handover: the next session starts from section 0, then step 14 (the "to plan" list). Check 1 reference shots for 2.17: /private/tmp/claude-332400660/-Users-jordan-dennis-SWIM-2027--App-ccas-swimming/12c7f67b-7aff-42a1-abf7-00919c35cfa7/scratchpad/shots217 (scratchpad of this session; a new session shoots the current build first if that folder is gone). Ask now: none.

Changes on 9 November 2026 (version k): Jordan answered question 73 ("Yes, fix it", decision 159). Swim Opt 2.17 (2.43): any place taken off after "fewer places confirmed" (Undo last, tapping a placed lane, Start again) clears the confirm, so the judge confirms again with Next race. Built on local staging, not pushed. Checks 1 to 3 PASSED. Question 73 closed; new next step 28 (push on Jordan's word). Ask now: none (step 14, the "to plan" list, still waiting on Jordan).

Changes on 9 November 2026 (version j): Jordan said "Push both". Swim Opt 2.16 pushed to staging and main (f92443d); both links checked serving 2.16 (index.html comment, APP_VERSION "2.16", the Start again fix in js/ui5.js). No SQL change. Next step 27 closed. Ask now: question 73 (and step 14, the "to plan" list).

Changes on 9 November 2026 (version i): Jordan said "Yes, build 2.16" (decision 158). Swim Opt 2.16 (2.42): Place Judge Start again also clears "fewer places confirmed", so a race with no places is no longer done. Built on local staging, not pushed. Checks 1 to 3 PASSED. Next step 23 closed; new next step 27 (push on Jordan's word). New question 73 (removing a place after confirming fewer places). Section 8 file line corrected (version h missed it). Ask now: question 73.

Changes on 9 November 2026 (version h): Jordan finished looking at the made-up carnival day ("Yes, undo it"). Ran tools/simday.py undo on the staging project. Checked after: heats, times, finish, slips, extras and records all empty, no slip photos, race number back to 1, students (roster) and settings (config) kept; the parent page returns no heats. Next step 17 closed. Note: the staging settings still hold the made-up date 10 February 2027; the real date (3 February 2027, decision 130) goes in on the live project (step 10). Ask now: none (items 23 and 14 in section 7 still waiting on Jordan).

Changes on 9 November 2026 (version g): Jordan said "Push both". Swim Opt 2.15 and PROJECT-STATE versions e and f pushed to staging and main (44e9f10); both links checked serving 2.15 (index.html comment, APP_VERSION "2.15" in js/ui1.js, the new badge CSS). No SQL change. Next step 26 closed. Ask now: none (items 17, 23 and 14 in section 7 still waiting on Jordan).

Changes on 9 November 2026 (version f): Jordan asked for the running version in the yellow Carnival Organiser badge and chose the style (decision 157): "v2.15" after the name, smaller and lighter, Organiser only. Built as Swim Opt 2.15 (2.41) on local staging, not pushed. Checks 1 to 3 PASSED. Hidden below 900 px so the iPad portrait header stays as approved. New next step 26 (Jordan looks at 2.15, then push). Also: section 8 file line corrected, and "his" changed to "their" for Jordan. Version e (64d0872) is still not pushed either. Ask now: none (items 17, 23 and 14 in section 7 are still waiting on Jordan).

Changes on 9 November 2026 (version e): handover. Section 0 brought up to date (it still said 2.7 was live; both links now run Swim Opt 2.14, and the 2.11 and 2.12 SQL is run). No new decisions. Ask now: none. Start the next session from section 0, then the "Ask now" line in section 6 and the open items in section 7 (17, 23 and 14).

Changes on 9 November 2026 (version d): Jordan said "Push both". Swim Opt 2.14 pushed to staging and main (cf56279); both links checked running 2.14 with the new photo slip box sentence. No SQL change. Next step 25 closed. Ask now: none.

Changes on 9 November 2026 (version c): Jordan answered question 72 ("Yes, add it", decision 156). Swim Opt 2.14 built (2.40): the photo slip box "Replace the Race N slip?" adds the same sentence as the multitimer box. Checks 1 to 3 PASSED. Committed on staging, not pushed (next step 25). No open questions to ask now.

Changes on 9 November 2026 (version b): Jordan said "Push both". Swim Opt 2.13 pushed to staging and main (9620054); both links checked running 2.13 with the new Replace box sentence. No SQL change in 2.13. Next step 24 closed. Question 72 still open.

Changes on 9 November 2026 (version a): Claude in Chrome reconnected. Check 2 on Swim Opt 2.13 PASSED (2.39). 2.13 is ready to push to staging and main when Jordan says. Question 72 still open.

Changes on 8 November 2026 (version i): Jordan answered question 71 ("Yes, new wording", decision 155). Swim Opt 2.13 built (2.39): the multitimer "Replace the Race N results?" box adds "Typed times and DNS, DQ or No time are kept for the Recorder to check." Checks 1 and 3 PASSED; check 2 waits for Claude in Chrome to reconnect. Committed on staging, not pushed. New question 72 (the same sentence on the photo slip box).

Changes on 8 November 2026 (version h): Jordan ran the new supabase/03-parent-results.sql (pasted fresh into a new query; the first run had used an older saved copy). Checked: the parent function now returns multi, taps and n with each race's places, still no device ids. Next step 22 closed. Tip: in the SQL Editor always paste the file into a new query; a saved query keeps its old text.

Changes on 8 November 2026 (version g): Jordan ran the 2.12 SQL and said "push both". Swim Opt 2.12 pushed to staging and main; both links run 2.12. Checked after: the live parent_results function still returns the old finish fields (no multi, taps or n), so the new supabase/03-parent-results.sql has not taken effect yet; run it again (next step 22). Until then the parent page uses the places stored at send time, which is right unless a DNS is changed after the send.

Changes on 8 November 2026 (version f): Jordan answered question 70 ("Yes, skip them", decision 154). Swim Opt 2.12 built (2.38), no look change: multitimer places skip lanes marked DNS, DQ or No time, and are worked out live, so Use slip gives a lane its place back and a later DNS takes it away; the Place Judge screen shows the same live places. Checks 1 to 3 PASSED (check 3 on the third run, after two fixes it found). Committed on staging, not pushed. Jordan to run the new supabase/01-setup.sql and supabase/03-parent-results.sql on the staging project, then say when to push (next step 22). Question 70 closed; question 71 still open.

Changes on 8 November 2026 (version e): At Jordan's request ("Yes, push main") Swim Opt 2.11 pushed to main. Both links now run 2.11. Next step 21 closed. Still open: questions 70 and 71.

Changes on 8 November 2026 (version d): Jordan ran the 2.11 supabase/01-setup.sql on the staging project. Swim Opt 2.11 pushed to staging (77fc555); main is still on 2.10 until Jordan says. Pushing had failed with "Permission denied" (403): the Mac's Keychain held the athletics repo's token, which only reaches hammerpest/ccas-athletics. Fixed: both repos now keep their own token (git config credential.useHttpPath true in each repo); Jordan regenerated the swimming token and pushed. The next athletics push will ask for the athletics token once. Next step 21 now: Jordan tries 2.11 on the staging link, then says when to push main. Questions 70 and 71 still open.

Changes on 8 November 2026 (version c): Jordan said "Yes, build 2.11" (decision 153). Swim Opt 2.11 built (2.37), no look change: a late multitimer send keeps the Recorder's typed times and DNS, DQ or No time (problem 20 solved); save times use the server's clock (problem 21 solved); and, from check 3, a send that waited in the phone's queue from before a re-swim never replaces the re-swim's times, places or slip record. Checks 1 to 3 PASSED. Committed on staging, not pushed. Jordan to run the new supabase/01-setup.sql on the staging project, then say when to push (next step 21). New questions 70 (multitimer places when the Recorder has marked a lane) and 71 (Replace box wording).

Changes on 8 November 2026 (version b): Jordan sent a list of 17 ideas from the athletics app. Checked against the swimming code: 12 are already in swimming (multitimer switch per race, relays on the multitimer, multitimer places, the parent page's switch and hidden ids, typed times win, refused or offline saves, PIN lockout, deep merge on the server, test habits). Jordan chose to run just the three checks. (a) A DNS, DQ or No time swimmer is left out of places and results; DNS and No time lock the time box, DQ keeps it open on purpose (the time is kept but not used). Nothing to fix. (b) The save time on each record comes from the phone's clock; it is only used by the parent page to see if anything changed, so a slow phone clock could hold back a parent update until the next save (problem 21, small). (c) A multitimer send replaces the race's times and places whole. If it waits on the phone with no signal and arrives after the Recorder typed a time or marked DNS, DQ or No time, that work is lost (problem 20). Photo slips are already safe (decision 136). Fixes for both need no look change; waiting for Jordan's OK (next step 21). Not chosen for now: adding a swimmer from the multitimer, several ages in one race.

Changes on 8 November 2026 (version a): Handover to a fresh session at Jordan's request. No app change since 5 November. Where things stand: both links run Swim Opt 2.10; the parent results page (2.8) is live; the made-up carnival day is still loaded with parent results on (do not share the parent link; undo with tools/simday.py undo when Jordan says). Waiting on Jordan: question 1 (approval for real names, now covering the parent page), question 68 (media consent on the parent page), next step 7 (import the test HY3 into Meet Manager), next step 15 (try Clear practice data and backup and restore), next step 17 (undo the made-up day when finished), question 30 (a slip from the new Quantum timer once it arrives). Later, each needing a design and Jordan's OK: printing, the HY3 export panel (S1.42), a faster multitimer reset, the Organiser overview panel, an on/off switch for parent results, an offline copy of the page. The free Supabase project pauses after about 7 days idle: if the app looks offline, check that first. Next app change is Swim Opt 2.11; next new design is S1.44.

Changes on 5 November 2026 (version a): Jordan paused the project. Nothing is running. Both links are on Swim Opt 2.10. Still in place while paused: the made-up carnival day on the Supabase project, with parent results turned on (run tools/simday.py undo before real use; the link must not go to parents yet). To pick up: question 1 (approval for real names), question 68 (media consent), then the next steps in section 7.

Changes on 4 November 2026 (version g): At Jordan's request Swim Opt 2.10 pushed to main. Both links now run 2.10.

Changes on 4 November 2026 (version f): Jordan approved Swim Opt 2.10 ("Yes, keep it"). Problem 19 solved, next step 20 closed. 2.10 is on staging; main is still on 2.7 for the app until Jordan says to push it.

Changes on 4 November 2026 (version e): Jordan answered question 69: the Marshal's name list goes downwards for lanes 1 to 4 and upwards for lanes 5 to 8 (decision 152). Built as Swim Opt 2.10 (2.36) and pushed to staging for Jordan to try. Checks 1 to 3 PASSED, with no real iPhone or iPad keyboard tried (next step 20). Problem 19 stays open until Jordan has tried it.

Changes on 4 November 2026 (version d): Jordan tried Swim Opt 2.9 and said it is not how Jordan wants it to work: "Undo this change." 2.9 is undone (the app files are back as they were before it) and staging is pushed. Decision 151 withdrawn, next step 19 closed. The Marshal's name list running off the bottom of the screen is open again (problem 19). Question 69: how should it work instead? 2.9 stays the number of the undone build.

Changes on 4 November 2026 (version c): Swim Opt 2.9 pushed to staging (6ee32bd) and checked there. Main is still on 2.7 for the app, with the parent page from 2.8. Next step 19 is ready for Jordan.

Changes on 4 November 2026 (version b): Jordan found the Marshal's name list runs off the bottom of the screen from about lane 6 and approved the fix (decision 151). Swim Opt 2.9 built (2.35): a full-screen panel on a phone; on an iPad or MacBook the list opens upwards when there is more room above. Checks 1 to 3 PASSED, except that no real iPhone or iPad keyboard has been tried (next step 19). Committed on staging.

Changes on 4 November 2026 (version a): Jordan's iPad now works on both the app and the parent page ("all working fine"). The earlier "No connection" and "Offline" on that iPad were the iPad reaching Supabase, not the app; cause not pinned down (likely the network it was on). Next step 16 closed. Still worth checking on the day: staff devices on school wifi and at Mingara can reach supabase.co (signal test, to plan).

Changes on 3 November 2026 (version h): Jordan ran supabase/03-parent-results.sql. The parent page is live on the main link and shows the made-up day (checked: 110 races, no raw ids or device ids, no page errors). Next step 18 done.

Changes on 3 November 2026 (version g): Jordan asked for a results website for parents, on iPhone. Mock-up drawn (S1.43, https://claude.ai/artifact/DrC1TV8LsiH4FZdJ4Yh2NB) and built as Swim Opt 2.8 (2.34): a look-only page at /parents/ with Home, Events, Find a swimmer, Houses, Age champions and Records. Decisions 148 to 150. Check 3 PASSED on the second run (first run found names in student ids, device ids and full record-holder names; all fixed on the server). Jordan must run supabase/03-parent-results.sql in Supabase before the page shows anything (next step 18). New question 68 (media consent). S1.42 stays reserved for the HY3 export panel.

Changes on 3 November 2026 (version f): At Jordan's request the staging Supabase project (used by both links) now holds a made-up carnival day: 110 races in 74 groups (36 with a second heat), made-up slip photos, places, times, 4 DNS, 2 DQ, 2 judge swaps (pink), 2 ties across heats, and 74 made-up records (8 broken, 2 equalled). All 74 results Final, no page errors. Made by tools/simday.py. Next step 17: when Jordan has finished looking, run tools/simday.py undo (clears races, slips, photos and records; keeps the students and settings).

Changes on 3 November 2026 (version e): New timing equipment is organised (decision 147): a Swiss Timing Quantum Aquatics timer with a Colorado Infinity start. Times still reach the app by a photo of the printed slip. Question 30 and next step 3 now wait for a slip from the new timer, once the order arrives and is tested. Open problem: Jordan's iPad on the staging link gave "No connection. Try again." at the PIN (other devices fine; likely an old saved sign-in), next step 16.

Changes on 3 November 2026 (version d): Jordan ran the new supabase/01-setup.sql on the staging project. Swim Opt 2.7 pushed to main (4841c48): both links now run 2.7 (checked). Ask now: none.

Changes on 3 November 2026 (version c): Swim Opt 2.7 built (2.33): all of next step 13. Rules 143, 144, 145 and 138; A1 (Cancel this race, Re-swim this race, Set next race number), A2, A3, A4, A5 app parts, A6 (real downloads, full backup and restore), A7 (Clear practice data), A9, A11, A12, A13; B1 and B2. Checks 1 to 3 PASSED. Committed (c1d222a) and pushed to staging. Main waits until Jordan runs the new supabase/01-setup.sql on the staging project (ask now). Next step 13 done; new step 15.

Changes on 3 November 2026 (version b): Jordan answered questions 63 to 67 (decisions 142 to 146). No swap check, and the Recorder will not sign off every race, so Times checked becomes optional (143, Claude's call). A swimmer with no time gets participation points (144). No runner up beside joint champions (145). Claude picks the 2.7 list (146): next step 13. Ask now: none.

Changes on 3 November 2026 (version a): A review of the app by one reviewer per job plus a whole-day reviewer (2.31): 17 must-fix, 14 should-fix and a list of things to plan. Jordan answered the review's questions 1 to 9 (decisions 133 to 141). Swim Opt 2.6 built and pushed to staging (2.32): phone layouts for the Place Judge and Announcer, no Dead heat button, the Place Judge's order splits equal times in a heat. Checks 1 to 3 PASSED. Decision 94 replaced by 137 and 138. Devices changed: Announcer, Place Judge and Time Slips use iPhones (133; CLAUDE.md devices table updated). New questions 63 to 66. Main still on 2.4.

Changes on 2 November 2026 (version h): Swim Opt 2.5 part 1 built on staging (2.30): the HY3 writer (no screen change). A test HY3 from the 620 test students is in the SWIM 2027- App folder for Jordan to import into Meet Manager. Checks 1 and 3 PASSED; check 2 not run (no screen changed). Next step 7 under way.

Changes on 2 November 2026 (version g): Jordan answered question 62: HRIS (the next level) does not need a student ID. The app makes its own swimmer numbers at export (decision 132). Question 62 closed.

Changes on 2 November 2026 (version f): Jordan corrected version e: the 5-digit HY3 number is not the school student ID, and Jordan does not know what it is. Decision 131 withdrawn. Question 62 rewritten.

Changes on 2 November 2026 (version e): Jordan confirmed the HY3 swimmer ID is the school student ID (decision 131). The app's student list has no ID column today (Surname, First name, House, Sex, DOB), so how the ID gets in is question 62.

Changes on 2 November 2026 (version d): Jordan made a 7-line anonymised copy of the real HY3 file (through the school's Copilot) at SWIM 2027- App/hy3-sample-anonymised.txt, outside the repo. Column map and checksum rule worked out and recorded in 2.29. Question 3 now answered for the layout; the swimmer ID source and the two D1 numbers still to confirm.

Changes on 2 November 2026 (version c): Jordan sent two screenshots of a real HY3 file (the 2026 CCAS primary carnival's Merge Advancer Entries, opened in Excel). Read in 2.29. Question 3 partly answered: the plain .hy3 file itself is still needed for exact columns and the line checksum. No new decisions.

Changes on 2 November 2026 (version b): Jordan confirmed the carnival date: Wednesday 3 February 2027 (decision 130). Question 2 and next step 10 closed. The app's built-in default (10 February) is left as is; the date is set in Carnival Organiser.

Changes on 2 November 2026 (version a): Jordan tested Swim Opt 2.4 on the live link: the multitimer (100 m, 200 m, Next race back to a 50 m race), taps that scroll or slide not counting, two thumbs, placing and the Recorder, rotation mid-race, and the other jobs. All working. Next step 2 closed. No new decisions.

Changes on 30 October 2026 (version b): Jordan confirmed the iPhone screen stayed on during a long multitimer race on Swim Opt 2.4 (decision 128 works; next step 1 closed). Out-of-date lines fixed at Jordan's request: section 0 (Swim Opt 2.0 build steps replaced by where things stand now), problems 1, 6, 7, 10 and 12a, the empty "Ask now" list, section 7 (Done line and step 2) and section 8 (version). No new decisions.

Changes on 30 October 2026 (version a): Jordan tested Swim Opt 2.3 on the staging link on their iPhone in Chrome. Test 1 (a normal race) passed. Test 2: firm press, double tap and Fix splits passed, but starting a scroll on SPLIT adds a split (bug). Test 3: the clock kept time, but the phone went to sleep (the keep-awake request is ignored by Chrome on iPhone). Test 4: after the 100 m and 200 m races the phone stayed on the multitimer for 50 m races (bug). Decisions 125 to 128. Design S1.41 drawn (https://claude.ai/artifact/BYJZvCc65AfaiTUtr8adDw, source design/S1.41-multitimer-pinned.html), approved by Jordan (question 61 closed). Swim Opt 2.4 built on staging (2.28); checks 1 and 3 PASSED; check 2 run in the built-in browser because Claude in Chrome is not connected; Jordan accepted it (decision 129). Pushed to staging. Jordan tested 2.4 on their iPhone: "seems to be pretty good". Whether the screen now stays on was not confirmed. At Jordan's request, staging (Swim Opt 2.2 to 2.4) promoted to main.

Changes on 29 October 2026 (version t): Jordan approved S1.40 (question 60 closed, decision 123). Swim Opt 2.3 built on staging (2.27): the digital multitimer. Checks 1, 2 (built-in browser, decision 124) and 3 PASSED. Committed and pushed to staging (485a3f5). Jordan ran the new 01-setup.sql on the staging project (Success). Jordan must run the new supabase/01-setup.sql on the staging project so Time Slips can save places.

Changes on 29 October 2026 (version s): Jordan asked for a digital multitimer for 100 m and 200 m races that finish at the far end (decision 121). The marshal still sends those heats as normal, so race numbers stay in step (122). Design S1.40 drawn (2.26), waiting for Jordan's OK (question 60). To be built as Swim Opt 2.3.

Changes on 29 October 2026 (version r): Jordan answered question 59 (decision 120): keep the quiet clock check. Waiting for Jordan's test sheet PDF (macOS blocks reading Downloads; Jordan to move it into the SWIM 2027- App folder).

Changes on 29 October 2026 (version q): Jordan ran the new 01-setup.sql on staging (checked: the Recorder cannot make a race or change its number). Job order swapped (decision 119), on staging. Jordan confirmed how to read the slip with an annotated picture (same as decision 110); question 59 about the clock check.

Changes on 29 October 2026 (version p): Swim Opt 2.2 built on staging (decisions 113 and 114) with three small fixes (2.25). Check 3 found five small things; all fixed. Waiting for Jordan to run the new supabase/01-setup.sql on the staging project, then his own tests; check 2 still to run.

Changes on 29 October 2026 (version o): Section 7 (next steps) rewritten to match where things stand. No new decisions.

Changes on 29 October 2026 (version n): At Jordan's request, the latest Swim Opt 2.1 (reader with decision 118) promoted to main. Main and staging are the same again.

Changes on 29 October 2026 (version m): Jordan answered question 58: the reader should be fast, and anything odd is checked and accepted by the Recorder (decision 118). Reader rounds stopped. Check 3 runs 5 and 6 fixes built; odd slips are now sent with every lane yellow instead of refused. Promoted to main in version n.

Changes on 29 October 2026 (version l): Check 3 run 5 on 2.1 (main): look PASS, replace box PASS; reader FAIL only on two-slip photos that were flagged but not refused (2.23). Two small reader fixes on staging only. Question 58 open.

Changes on 29 October 2026 (version k): At Jordan's request, Swim Opt 2.1 promoted to main (the main link) before check 3 had passed in full on the reader; check 3 run 5 started in test mode at the same time while Jordan tests the site. Both links use the staging Supabase project (decision 108), made-up data only.

Changes on 29 October 2026 (version j): Jordan answered question 57: when a race already has a slip, a new photo asks "Replace the Race N slip?" first (decision 117). Built on staging; test mode flow and all 384 screens unchanged apart from the new box.

Changes on 29 October 2026 (version i): Jordan accepted the reader limits it cannot see (decision 115) and said no time-of-day check (decision 116). Check 3 run 4: look PASS; reader gaps fixed except faded race digits (2.22). Main now deploys with version-stamped files too (main app still Swim Opt 2.0). Question 57 open.

Changes on 29 October 2026 (version h): Checks 2 and 3 run on Swim Opt 2.1 (2.21). Check 2 passed. Check 3 ran three times: the look passed every time; the slip reader failed twice and was made much safer each time (2.21). Deploys now version-stamp the app files. Staging data cleared (620 test students kept). Waiting for Jordan to try 2.1 on staging and decide on the residual reader risks (question 56).

Changes on 29 October 2026 (version g): Jordan asked for a way to change marshalling after a race is sent (decisions 113 and 114). Planned as Swim Opt 2.2, after 2.1 is approved. Checks 2 and 3 on 2.1 under way (check 2 waiting for Claude in Chrome to reconnect).

Changes on 29 October 2026 (version f): Jordan approved the 48 px tap sizes (rest of question 55, decision 111), showed how to read the slip (question 30 answered with a simulated sample, decision 110) and asked for Slip added ticks and the slip photo on the Recorder (decision 112). All built as Swim Opt 2.1 on staging (2.20). Checks 2 and 3 on 2.1 still to run.

Changes on 29 October 2026 (version e): Jordan picked S1.39 Option A for the colours (decision 109). Built as Swim Opt 2.1 on the staging branch only (2.19); main stays Swim Opt 2.0. Tap sizes not decided yet. Checks 2 and 3 not yet run on 2.1.

Changes on 29 October 2026 (version d): S1.39 options drawn for question 55 (2.18). Nothing in the app changed; waiting for Jordan to pick.

Changes on 29 October 2026 (version c): Check 3 (fresh-eyes review) PASSED, see 2.17. All three checks now pass on the GitHub Pages build. New question 55: fix the contrast and small tap targets that were already in the approved look?

Changes on 29 October 2026 (version b): Check 2 (Claude in Chrome walk-through) PASSED on the staging link, see 2.16. Decision 108 recorded in version a's second save.

Changes on 29 October 2026 (version a): Jordan made the push token and pushed main and staging to https://github.com/hammerpest/ccas-swimming-carnival. The token is saved in the Mac Keychain, so Claude can push from now on. Repo set up in Chrome: Pages source GitHub Actions, staging allowed in the github-pages environment, email kept private. Question 54 answered by doing: the repo is public (decision 107). GitHub Actions was switched off on the new repo, so nothing published at first; Claude switched it on (Actions tab, Enable Actions on this repository) and ran the workflow. Both links are LIVE: https://hammerpest.github.io/ccas-swimming-carnival/ (main) and https://hammerpest.github.io/ccas-swimming-carnival/staging/ (staging). Both load with the staging Supabase project and no console errors. Swim Opt 2.0-c is DONE apart from checks 2 and 3. Decision 108: main uses the staging Supabase project for now.

Changes on 28 October 2026 (version u): Swim Opt 2.0-c started (2.15). The folder is now a git repo (branch main, first commit, then a staging branch). Added .gitignore and .github/workflows/pages.yml: every push to main or staging publishes main at the site root and staging at /staging/. Tested locally from a sub-folder: six-device flow no errors, Supabase mode loads with no errors. Waiting for Jordan's GitHub steps (account, repo, token, Pages setting). No look change. New question 54 (repo public or private).

Changes on 28 October 2026 (version t): HANDOVER TO A FRESH CLAUDE CODE SESSION. Section 0 and section 7 rewritten for where things stand now. No new decisions. CLAUDE.md updated with the repo layout, how to run and test, and check 1 against baseline-mac/ (decision 101).

Changes on 28 October 2026 (version s, second save): Jordan answered questions 51 and 53 and the two PIN and home screen points (decisions 102 to 105). PIN table bug fixed (103). Question 52 still open (Jordan asked for an example).

Changes on 28 October 2026 (version s): Jordan made the staging Supabase project (ccas-swimming-staging, Sydney ap-southeast-2; a first try landed in Mumbai and was deleted). The app now runs on it. Live tests written (tests/supabase_live.py) and three bugs found and fixed, see 2.14. Test mode still passes check 1 (384 of 384).

Changes on 28 October 2026 (version r): Jordan answered question 50 (decision 101): check 1 runs against baseline-mac/, shot on this Mac from the untouched Swim Opt 1.5. Swim Opt 2.0-a passes check 1 (384 of 384). Swim Opt 2.0-b (Supabase) written and tested locally, see 2.13. Waiting for Jordan to make the staging project (SETUP.md) before the live tests. New questions 51 to 53.

Changes on 28 October 2026 (version q): Swim Opt 2.0-a (port as is) built and tested, see 2.12. Engine tests and the six-device flow pass. The port draws every screen pixel for pixel the same as Swim Opt 1.5 on Jordan's Mac. But check 1 against baseline/ fails for the port AND for the untouched Swim Opt 1.5, by the same amounts, because this Mac smooths text differently from the machine that took baseline/ (problem 15, question 50). Supabase not started.

Changes on 28 October 2026 (version p): first Claude Code session. Jordan answered questions 49, 36 and 3 (decisions 98 to 100): keep the current look (no style option for now); relays and the 200 m freestyle have records (list to come); the next level takes a HY3 file, not RE1. Questions 30, 1 and 2 stay open for later. Out-of-date lines tidied: section 0 next task, the 74-race program, the PIN note in 2.5, and next step 9 (Supabase is set up now with made-up data, decision 97). No app change yet.

Changes on 28 October 2026 (version o): HANDOVER TO CLAUDE CODE. Jordan approved the plan (decision 97): a new GitHub repo, the app moved to Supabase (Sydney) and GitHub Pages with made-up data only, the look kept exactly and checked three times before he sees it. Handover package made (2.11). Swim Opt 1.5 published (test-mode fixes only: each browser tab is its own device, and test mode now shows locks between tabs). The next build is Swim Opt 2.0, in Claude Code.

Changes on 28 October 2026 (version n): Carnival years (decision 95): after the organiser PIN, the organiser picks the year; past years are kept whole and are look only. Start a new carnival now keeps the year before clearing. This changes decisions 6, 41 and 48 (see notes on them) and adds problem 14 (privacy). Event program added to the Announcer page (decision 96). Built and published as Swim Opt 1.4 (same link).

Changes on 28 October 2026 (version m): Jordan answered questions 44 to 48 (decisions 90 to 94). Relays are on the HRIS Team List; the Year 12 novelty race is removed from the app (the program is now 74 races; any older mention of the novelty below is out of date); Times checked stays blocked while a lane has no time; relay points count for house totals only; dead heats are allowed but flagged, and place judges must split the result. Built and published as Swim Opt 1.3 (same link).

Changes on 28 October 2026 (version l): One PIN per job (decision 88, replaces 85 and the switching part of 82). Recorder stays separate from the Carnival Organiser (decision 89). Built and published as Swim Opt 1.2 (same link).

Changes on 28 October 2026 (version k): Jordan asked for style ideas from Dribbble, Mobbin, Tailwind Application UI and shadcn, to compare with the current look. Claude made a style options canvas with the Recorder screen in four styles (2.10). Nothing changes in the app until Jordan picks. New question 49.

Changes on 28 October 2026 (version j): Jordan asked for the Recorder's race buttons above the lane table, with the right side kept for the race overall only (decision 87). Built and published as Swim Opt 1.1 (same link).

Changes on 28 October 2026 (version i): Design doc updated with decisions 11 to 86 (step 3 DONE). Swim Opt 1 built and published (step 4 DONE), see 2.9. The 620 test students are loaded in its shared store. New questions 44 to 48 about choices Claude made in the build.

Changes on 28 October 2026 (version h): Question 42 answered: no changes to Home or Carnival Organiser, both approved, the design canvas is complete (decision 86). Next: update the design doc (step 3), then build Swim Opt 1 (step 4).

Changes on 28 October 2026 (version g): handover brief for a new chat. Section 0 rewritten; canvas table, screens list and Carnival Organiser notes brought up to date. No new decisions.

Changes on 28 October 2026 (version f): Jordan confirmed the Carnival Organiser has its own PIN, different from the one shared helper PIN everyone else uses (decision 85). Already drawn that way; no board change.

Changes on 28 October 2026 (version e): Setup renamed "Carnival Organiser" everywhere (decision 84): home tile, header badge and Job drop-down. Still organiser PIN only; helpers never see it. Drawn S1.38 (Home and the Carnival Organiser board).

Changes on 28 October 2026 (version d): Question 43 answered: keep "Job" (decision 83).

Changes on 28 October 2026 (version c): Jordan liked a "Role: Marshal" drop-down pill for changing jobs. S1.37: the "Change job" link on every job screen is replaced by a "Job: Marshal" pill with a drop-down (decision 82).

Changes on 28 October 2026 (version b): Jordan answered question 41 a to f, all yes (decision 81). Setup S1.36 now uses the 620 test students (columns Surname, Firstname, House, Sex, DOB; 620 ready; first rows Ahmed, Ayla and so on).

Changes on 28 October 2026 (first save): Jordan added "CCAS XC test students 620.xlsx" to Project Knowledge. It is the test student list for this app (decision 80). Checked: 620 made-up students, all rows valid, swim age groups and houses listed in 2.8.

Changes in z12: Question 40 answered: Results link removed from the Recorder (decision 77). Announcer (S1.31), Home (S1.32), Results (S1.28) and Houses (S1.30) approved (78). Question 6 answered: the organiser types the organiser PIN on the same keypad and gets a 6th Setup tile (79). Drawn: S1.33, S1.34, S1.35.

Changes in z7 to z11: Houses board (S1.29, S1.30, decision 68); questions 34 to 37 answered (69 to 72); Announcer added as 5th job (73 to 75); parent live page parked (76).

Earlier (27 October 2026): reviewed S1.21 to S1.23; answered question 31 and review points B, C, D; Record S1.24 and Time Slips S1.25; boards approved; phone 2 by 2 home and wrong PIN message; Results redrawn S1.26; HRIS Team List rename S1.27; records broken in the announcer box S1.28; records upload and carry-forward rules.
Owner: Jordan (PDHPE Head of Department, Central Coast Adventist School, Erina NSW)

## 0. Where things stand (read first)

- Project is ONLY the swimming carnival app. Cross country (Opt 13) is a reference only. Athletics is out of scope.
- The look is approved and must not change (CLAUDE.md, decision 98). Design canvas COMPLETE at S1.38.
- Six PINs, one per job (decision 88). 6 digits since Swim Opt 2.32 (203; replaces 104). Test PINs 111111, 222222, 333333, 444444, 555555, 999999. Test mode (?mode=local) uses the test PINs in tests/pins.py. The staging PINs were changed by Jordan and are not the test PINs: never guess or write them anywhere. The live test scripts read them from ~/.ccas-swim-staging-pins.json on Jordan's Mac (196).
- Swim Opt 2.31 (two carnivals in one year, decisions 197 to 201) is on staging and main (bb92ea8, 21 November 2026; its SQL run on staging) and was confirmed by Jordan on a MacBook and an iPhone. Staging holds an empty made-up 2027 Primary carnival; Secondary is running.
- Made-up data only: the 620 test students (src/test-students.json). No real names until the principal and ICT approve (question 1, problem 14).
- The app is built in Claude Code, in the folder "SWIM 2027- App/ccas-swimming" on Jordan's Mac. Swim Opt 2.30 is live on main and staging (16 November 2026, 6b06779; its 01-setup.sql run on staging). 2.24 (12 November, the S1.46 landing look on the parents page and app home screens, plus the 2.21 landing page in landing/index.html): https://onlinecarnivals.au/swimming/ (main) and /swimming/staging/ (staging) since 13 November 2026 (repo renamed to swimming; before that hammerpest.github.io/ccas-swimming-carnival/). The Carnival Organiser badge shows the running version (decision 157); bump APP_VERSION in js/ui1.js with each release. The parent page is at /parents/. Jordan has run the latest supabase/01-setup.sql (2.11) and 03-parent-results.sql (2.19) on the staging project. Claude can push when Jordan says; each repo keeps its own token in the Keychain (credential.useHttpPath is on in the swimming and athletics repos).
  - Both links use the staging Supabase project ccas-swimming-staging in Sydney (decision 108), URL and publishable key in js/config.js. Made-up data only.
  - Built so far: 2.0 port, Supabase and GitHub Pages (2.12 to 2.15); 2.1 colours, tap sizes and slip reader (2.19 to 2.24); 2.2 change marshalling after sending, job order (2.25); 2.3 multitimer (2.27); 2.4 multitimer fixes (2.28); 2.5 part 1 HY3 writer (2.30); 2.6 phone Place Judge and Announcer, no Dead heat (2.32); 2.7 the job review's must-fix list, step 13 (2.33); 2.8 to 2.10 (2.34 to 2.36); 2.11 multitimer sends keep typed and DNS, DQ or No time lanes, server clock for updated_at, older re-swim sends ignored (2.37); 2.12 multitimer places skip DNS, DQ and No time, worked out live (2.38); 2.13 and 2.14 Replace box wording (2.39, 2.40); 2.15 version in the Organiser badge (2.41); 2.16 Place Judge Start again clears "fewer places confirmed" (2.42); 2.17 any place taken off clears it (2.43); 2.18 Primary or Secondary carnival and age switches (2.44, S1.44); 2.19 parents page names (off by default; first initial and surname when on), show before final and Organiser section 9 (2.46, S1.45); 2.20 slip reader settles a misread race number (2.47). Jordan confirmed on their iPhone that 2.4 works and the screen stays on during a long race.
  - Every build passes checks 1 to 3 before Jordan sees it. Check 2 for 2.3 and 2.4 ran in the built-in browser (124, 129); for 2.6 in the built-in browser and partly in Claude in Chrome (141). Claude in Chrome stays the rule. Chrome cannot hold phone or iPad widths (problem 18), so those sizes come from the Playwright runs and check 3. Chrome can cache old local files: fetch each script with cache 'reload', then reload the page.
- Check 1 compares a new build with the previous build's shots (not baseline-mac, which is the untouched 1.5 and now differs by the approved changes). The 2.24 shots are in the scratchpad of session 99f9f383 (b224/shots224b); if that folder is gone, shoot the current build first. Swim Opt 2.25 (job screens) compares job screens against the S1.46 version 4 mock-up shots (s146/C in the same scratchpad and the shared notes folder).
- Slip reader: it reads the decision 110 layout. Jordan's clean sample (tests/slip-sample-1.png) reads since 2.20; a phone photo of a photocopied slip (tests/slip-photo-2.jpg) does not (problem 24, planned as Swim Opt 2.23 when Jordan says). tests/slip220.py tests the reader. A real slip from the new Quantum timer is still wanted (question 30); also how it prints races over 99 (question 85).
- Live staging test (tests/supabase_live.py) is up to date (39 of 39, 10 November). It clears the carnival data; it now keeps the settings.
- Small app changes made in 2.0 (all need no design OK, or Jordan has OKed them): PIN checked on the server (ui1.js, ui5.js); new toast "No connection. Try again." (102); PIN table fix (103); refused-save toast now "Not saved. Calling Tech Boy to help you. Enjoy grandstand duty next year." (106).
- Next level export: a HY3 file, not RE1 (decision 100). Writer built (2.30); Jordan to import the test file into Meet Manager.
- Devices (133): Marshal on an iPad; Place Judge, Time Slips and Announcer on iPhones; Recorder, Results and Carnival Organiser on a MacBook.
- The job review (2.31) is the to-do list for the carnival. Its must-fix items (A1 to A17) come before anything new.
- Jordan is new to Supabase and GitHub. Jordan follows numbered click-by-click steps well and checks details like the region.

---

## 1. Project goal

Build an easy web app to run the CCAS swimming carnival (February 2027), replacing the old Excel way:

- Helpers enter the PIN, pick a job (Marshal, Place Judge, Recorder, Time Slips, Announcer) and work on any device, all linked live. The organiser enters the organiser PIN and also gets Carnival Organiser.
- Places, house points, age champions, the HRIS Team List and a newsletter article are worked out automatically.
- Feeds Hy-Tek Meet Manager (MM) for the next level of competition (RE1 file).
- Hosted on GitHub Pages with Supabase so anyone with the link and PIN can use it without a Claude account.

---

## 2. Work completed

### 2.1 Reference: cross country app (Opt 13, NOT part of this project)

- Live (Claude artifact): https://claude.ai/artifact/T2Q1iJZvt36RdPcHrzcTQ4. Source: claude/ccas-xc-app-opt13.html in Project Knowledge.
- Reused only for look and proven features: navy header, CCAS palette, Red Hat Display, subtle house colours, medals, student list import (paste or CSV, preview, problem rows), save lock between devices, offline queue ("X waiting to send"), Edit and Delete of latest entries, results lock, newsletter draft, CSV export, no DOB stored.

### 2.2 Swimming design (agreed)

Design doc (Claude doc): https://claude.ai/artifact/HZ925j4FKGWoxwPeJWE6cS, "CCAS Swimming Carnival App: Design". Updated 28 October 2026 with decisions 11 to 86: purpose, jobs and devices, how the day runs, entering results, points and records, screens, data and hosting, build plan, open questions. One old comment thread (on the timed finals line) was detached when that section was rewritten.

**Venue:** Mingara pool, 8 lanes, 50 m (long course, LCM in MM). Both are Carnival Organiser settings.
**Carnival date:** Wednesday 3 February 2027, confirmed (decision 130).

**Program (default; girls then boys within each event; 74 program events since the Year 12 novelty was removed, decision 91):**

| Start | Event | Groups | Program events | Event numbers |
|---|---|---|---|---|
| 8:55 am | 50 m butterfly | 13 & under, 14, 15, 16, 17, 18+ | 12 | 1 to 12 |
| 9:10 am | Carnival announcements | | | |
| 9:15 am | 50 m backstroke | 13 & under to 18+ | 12 | 13 to 24 |
| 10:00 am | 50 m freestyle | 13 & under to 18+ | 12 | 25 to 36 |
| 10:45 am | 100 m freestyle | 13 & under to 18+ | 12 | 37 to 48 |
| 11:30 am | 50 m breaststroke | 13 & under to 18+ | 12 | 49 to 60 |
| 12:15 pm | 200 m freestyle | Junior, Intermediate, Senior | 6 | 61 to 66 |
| 1:00 pm | 4 x 50 m freestyle relay, 2 teams per house | Junior, Intermediate, Senior (girls and boys alternate) | 6 | 67 to 72 |
| 1:25 pm | 4 x 50 m medley relay, 2 teams per house (if time allows) | Open girls, Open boys | 2 | 73 to 74 |
| 1:50 pm | (Year 12 novelty race REMOVED from the app, decision 91) | | | |
| 2:00 pm | Completion, clean up, presentation | | | |

- Printed program says "12:15am" for the 200 m freestyle; should be 12:15 pm.
- Age groups as at 31 December: 13 & under, 14, 15, 16, 17, 18+. Bands: Junior = 13 & under and 14; Intermediate = 15 and 16; Senior = 17 and 18+.
- Program event numbers (1 to 75) stay behind the scenes only, for MM and for joining heats into one result. On screen, people see RACE numbers, which climb with every heat sent (decisions 40 and 42). The printed program needs no numbers.

**Points (school information sheet, confirmed):**

| Result | Points | Counts for |
|---|---|---|
| 1st | 20 | House and age champion |
| 2nd | 15 | House and age champion |
| 3rd | 10 | House and age champion |
| 4th and below, finished | 5 | House and age champion |
| DQ / DNS | 0 | |
| Relay team (A and B score the same) | 20, 15, 10, 5 | House only |
| Year 12 novelty | No points | |

- Placegetters get only place points (not the 5 as well). All age groups count to house totals; highest total wins the perpetual trophy.
- Age champion = most individual points (no relay points) per age group and sex, plus runner up; equal points = joint champions.
- Equal times share the place and split the points.

**HRIS Team List:** top 2 in every race and group, relays included (top 2 teams) (decision 90). Names only, "Spot open" for gaps. Their times are the seed times.

### 2.3 How the day runs

Changing job (decision 82, S1.37): every job screen header has a pill on the right, "Job: Marshal" with a down arrow. Tap it: a drop-down "CHANGE JOB" lists 1 Marshal, 2 Place Judge, 3 Recorder, 4 Time Slips, 5 Announcer (Carnival Organiser too, only for the organiser), with the current job ticked, and "Sign out (back to PIN)" at the bottom. Picking a job goes straight there with no PIN. Results and Houses show "Job: Announcer". On the phone (Time Slips) the yellow job badge is dropped to make room; the pill shows the job. In the build, leaving the Marshal mid-heat with lanes filled should ask first.

Everything starts with the PIN. Home page "Swimming Carnival" shows 1 Marshal, 2 Place Judge, 3 Recorder, 4 Time Slips, 5 Announcer (decisions 54 and 73). If the organiser PIN is typed instead of the helper PIN, a 6th tile, Carnival Organiser ("Organiser only"), also shows (decisions 79 and 84). Wrong PIN: "That PIN is not right. Try again." (63, drawn S1.34). Any number of people per job, any device, anywhere, all live.

The whole day runs on one sequence: Race 1, Race 2, Race 3 and so on, from the first heat sent to the last. If the program order changes on the day, the marshal just picks the race being run and the sequence carries on (decision 42).

Order for every heat: Marshal sends it, starter starts it, Place Judge taps the top places, the printed time slip is photographed on a phone (or times are typed as a backup), the times appear on the Recorder page under that race number, the recorder checks them and presses Times checked.

1. **Marshal (S1.20, FINISHED; canvas boards (a) and (b)).**
   (a) Start screen, nothing picked at first, no headings, no times anywhere: Race buttons in program order (50 m fly, 50 m back, 50 m free, 100 m free, 50 m breast, 200 m free, Free relay, Medley relay, Year 12 novelty); Boys or Girls (hidden for novelty); Age (13 & under to 18+) or Junior/Intermediate/Senior (200 m free, free relay), Open (medley relay), Year 12 (novelty). Any race can be picked in any order. Check line above Go: large yellow RACE badge (the number this heat will get) plus the full name, for example "50 m backstroke, Girls 14". Missing choices: "NOT READY YET, Still to choose: ..."; pressing Go shows "Not ready yet" box ("You have not selected the race, boys or girls and the age.", "Go back and choose them (marked in yellow), then press Go.", "OK, go back"); missing rows get a yellow dashed outline. Same race and group already open on another marshal iPad: "Already selected" box ("50 m backstroke, Boys 14 has already been selected on another iPad. Please go back and choose another race or group.", Back).
   (b) Lanes screen looks like a pool from above: lanes 1 to 8 down the page, navy starting block with lane number, centre line, lane ropes. Lane 1 opens after Go. Tap a lane: drop-down list of that group's names only, in surname order (or the six house teams for relays); tap a name, it fills the lane and jumps to the next empty lane. List has "+ Not on the list", "Clear lane", "Close". Top bar: Back, RACE badge, race name and group, heat number, lanes filled, and two big buttons:
   - Next heat: sends this heat to the starter as the current race number, the number goes up by one, pool clears for the next heat of the same group. Bar: "Race 15 (Heat 1) sent to the starter". Swimmers in earlier heats greyed and cannot be picked again.
   - New race: if lanes are filled, "Confirm this heat" box ("Race 16 (Heat 2): 5 of 8 lanes filled. It will be sent to the starter, then you go back to choose a new race.", "< Back to lanes" / "Confirm this heat"). Then back to a blank start screen with a green line, for example "Races 15 to 16 sent to the starter (2 heats). Choose the new race below."
   Back returns to the start screen without sending.
2. Starter starts the heat. The pool's Swiss Timing system prints a slip with the race number, lane and time (decision 52). The slip's race numbers go 1, 2, 3 per heat, the same as the app (decision 57). No times are written by hand; the paper slip is kept as the backup (decision 53). The timing system may change later, so the slip reader must be easy to adjust.
3. **Place Judge (S1.20, rules settled).** Opens on the first race sent (Race 1) and shows it like the Marshal pool: names and house dots from the marshal (read only), yellow RACE badge, race name, group, heat. Each filled lane has a place spot at the right (wall) end. Tap spots in the order swimmers touch: first tap 1st, next tap 2nd, then 3rd, 4th (gold, silver, bronze, navy). After the top 4 (or fewer if the heat has fewer swimmers) other lanes show "By time". Tapping a placed spot removes it and later places move up. Dead heat (next tap gets the same place as the last), Undo last, Start again. Prompt line says what to do; turns green when done. Places save on every tap. Top bar:
   - Next race: goes to the next race the marshal has sent (a new heat or a new group). "Waiting for marshal" when nothing new. If fewer places are tapped than the heat needs, a simple "Confirm places" box ("Race 15, Heat 1: 2 of 4 places tapped.", "< Back to lanes" / "Confirm"). Times decide any untapped place.
   - Go to race: list of every race sent (badge, name, heat, "Top 4 done" / "2 of 4 placed" / "Not started"); tap to check or change ("Earlier race: changes save straight away").
   - Back to latest: shows when looking at an earlier race.
4. **Time Slips (S1.25; 4th job on the home page, phone screen, decisions 51, 54, 55, 57 to 59).** Shows the current race (yellow RACE badge, name, group, heat), starting at Race 1, with a big camera button. Take the photo: the app reads the lane and time for each lane and files them under that race number; they appear on the Recorder page under that race. A green message flashes for about a second ("Race 1 read, Sent to the Recorder"), then disappears and the Next race button appears. Next race goes to Race 2 with the camera button ready, so the person just rolls through every race. Check race is always available, to go back, check, or replace a slip with a new photo (new photo replaces that race's times). Race overall (all heats of the group) can also be viewed. The photo is kept with the race so the recorder can look at it.
   - Cannot read the photo (decision 58): red box "Could not read the slip. Hold the phone flat over the slip so all lanes and times are in the picture, with no glare. Then take it again." Camera button says "Take again". No Next race until a photo is read.
   - Wrong slip (decision 57): if the race number on the slip does not match the race on screen, red box "Wrong slip? This slip says Race 17. The screen is on Race 16. Find the Race 16 slip and take it again." Take again, no Next race.
   - No signal (decision 59): the photo is read and saved on the phone; amber flash "Saved on this phone. Sends when there is signal"; amber strip at the top "No signal. 1 photo waiting to send. It sends by itself when there is signal."; Next race still allowed. Check race shows "Waiting to send".
   - A slip read with some lanes missing still goes through; those lanes show "Not on slip" on the Recorder page.
5. **Recorder (S1.24, S1.33; rules settled by decisions 43 to 51, 60 and 77).**
   - Opens on Race 1, the first race sent. Shows the marshal's list (lane, name, house dot) plus the Place Judge's places, with the yellow RACE badge, race name, group and heat.
   - Header has the Job pill only. No Results link (decision 77); the Recorder sees the group's overall result in its own right panel.
   - Navigation like the Place Judge: Next race, Go to race (list of every race with its status: Waiting for slip, To check, Checked, On another device), Back to latest (decision 49). View slip photo shows the photo and what was read.
   - Times arrive from the phone photo and fill every lane of that race at once. The recorder can also tap a lane to type a time (digits only: 3412 = 34.12, 10234 = 1:02.34), or DNS / DQ, as a backup or to fix a lane. Each typed time saves straight away.
   - Times checked (decision 60): one big button at the bottom. Pressing it marks the heat as checked and moves to the next race to check. If a time is still marked to check (yellow), a box asks first: "< Back to times" or "Times are right" (keeps them and moves on). Changing a time later takes the race back to "To check". Button is grey when there are no times yet or the race is open on another device; green "Checked" once done.
   - Pink: any time moved by the Place Judge's ruling turns pink straight away, as it is typed or scanned. The slip time shows underneath.
   - Odd times ask for a second check using the starter limits in 2.3a. Never blocks; the recorder taps Keep or Fix. Typing a seconds part of 60 or more with no minutes (for example 7512) shows "Over 60 sec: add minutes" and cannot be saved until fixed (11512 = 1:15.12).
   - On the MacBook, the group's overall result (age, sex, distance, stroke) builds live as each heat comes in, shown beside the heat being entered.
   - Lock per heat: a race open on another Recorder shows "Being entered by another device. You can look, but times cannot be changed here until it is finished." Header shows "Online, all sent" (or the waiting count when offline). Offline queue and Edit as in the cross country reference.
6. **Working out results (two steps).**
   Step 1, each heat: the judge's order decides 1st to 4th. The heat's fastest recorded times go to the judge's top 4 in the judge's order; everyone else keeps the remaining times in time order. Any moved time shows pink. Example: timers have lane 4 22.00 and lane 5 22.05, judges have lane 5 first: lane 5 gets 22.00, lane 4 gets 22.05. A faster time outside the top 4 is a timing mistake and is swapped the same way.
   Step 2, the race overall: places across ALL heats of the group come from the times, using the swapped times (timed finals). Then points, house totals, champions. Live on every device, rebuilt every time a heat comes in or changes. The recorded time is always stored as typed or read; swaps are worked out, not stored.
7. **Results (S1.28 approved, S1.33).** Reached from the Announcer only (Full results link, decision 75). Header: RESULTS badge, Live, Back to Announcer, Job pill. One result per group, made of several races (for example "Races 13 and 14, 2 heats, timed final"). The announcer box "Records broken or equalled in this race" lists only records broken or equalled in that race (decisions 65 and 70): swimmer, house, new time, and the old record with holder and year (or "Shares the record with ..."), marked provisional until all heats are in and checked; otherwise "No records broken". The race header shows the current record. A broken record gets a NEW RECORD tag on the swimmer's row; an equal time gets EQUALS RECORD. Tabs: Race results, HRIS Team List, Newsletter draft; Export CSV.
8. **Records (decisions 65 to 67, 70, 71).** CCAS records (one per race and group) are uploaded in Carnival Organiser at some point before the carnival. When a new carnival is set up the next year, Carnival Organiser asks whether to bring in the updated records from all previous carnivals (old records plus any broken or equalled this year), so records carry forward year to year.
9. **Houses (S1.30 approved, S1.33 back link).** iPad landscape. Header: HOUSES badge, Live, Results, Back to Announcer, Job pill. Reached from the Announcer header (Houses link) and from the "Houses page" link on Results (decision 75). Status chip "Provisional, 26 of 75 results in" (final when every race is in and Times checked). Three house cards in rank order: medal-coloured rank, house dot with letter, name, total points, bar, "Individual 412, relays not swum yet". No points gap shown (decision 68). Left panel "Points by age group": each age group's points per house (girls and boys together), top score in each row bold, a Relays row, and a Total row. Right panel "Age champions": per age group, girls and boys, champion (gold) and runner up (silver) with house dot and points; joint champions and joint runners up both listed; status chip per age group ("Provisional, 2 of 6"). Legend underneath.
10. **Announcer (S1.31 approved; decisions 73 to 75).** 5th job on the home page, same helper PIN, iPad landscape or laptop at the microphone. Header: ANNOUNCER badge, Live, Full results (to Results), Houses, Job pill. Left: navy "In the water now" strip with the RACE badge, race name, group and heat the marshal last sent. Below it "Read out next": the next checked result to read (RACE badges, group name, "Races 15 and 16, 2 heats, timed final", Final chip), top 3 in big type with medal, name, house dot and house name, time, and a NEW RECORD or EQUALS RECORD tag; "2 more ready" or "Up to date" chip; buttons "< Earlier result" and "Next result" ("Waiting for the next result" when none). Checked results only. Right: "Records broken today" cards and House standings (rank, house, points, bar, Provisional, no points gap). No age champions (74).
11. **Carnival Organiser (was Setup; S1.35, S1.36, S1.38 APPROVED; decisions 79, 81, 84, 85, 86).** MacBook. Reached only with the Carnival Organiser PIN (6th tile on Home, "Carnival Organiser"). Header: CARNIVAL ORGANISER badge, "Job: Carnival Organiser" drop-down (lists the 5 jobs plus Carnival Organiser), "Organiser PIN only", "Online, all saved". Left list of 8 sections with a status line under each (warnings in amber):
   1. Carnival details: name, date (marked "Not confirmed yet"), age as at 31/12/2026, pool, lanes (- and + buttons, 4 to 10), pool length (50 m LCM or 25 m SCM), helper PIN and organiser PIN (each with Change), next race number (RACE 1; only goes back to 1 with Start a new carnival).
   2. Students: Paste list or Choose CSV file (columns Surname, Firstname, House B/J/N, Sex F/M, DOB, matching the test file, decision 81f); blue note that DOB is used on this computer only to work out the age group, never saved or sent; preview shows "620 ready", "No problems". A list with problems shows a red count, pink rows (for example "No house. Pick one.", "Sex not M or F. Fix it.") and Fix problems. Import students. Note that "+ Not on the list" still works on the day.
   3. Program: the 9 race types in swim order with up and down buttons, start time, groups, number of races and an on/off switch (medley relay and novelty can be turned off); total line "75 races on the program"; Print program and Print blank lane cards.
   4. Points: editable boxes for 1st 20, 2nd 15, 3rd 10, 4th and below 5, DQ or DNS 0, relay places; notes on relays, age champions (5 age races plus the 200 m freestyle) and novelty (no points).
   5. Odd-time limits: the 2.3a table with editable fast and slow limits; note about the 60-second and digit checks.
   6. Records: Upload records list and + Add one; amber note "Waiting for the CCAS records list"; table (race, group, time, holder, house, year); note that records broken this carnival are added automatically once their race is Final, and next year Start a new carnival asks whether to bring them in.
   7. Export: Meet Manager file (RE1): load the original student list with DOB on this computer, then Write RE1 file (greyed until the sample arrives); Results backup (CSV): every heat, time, place, points, house totals and age champions; note that there are no automatic backups.
   8. Lock and new carnival: Lock results switch (locked = helpers can look but not change anything; Unlock to undo); Start a new carnival (red box): clears the student list, heats, places and results, race number back to 1, keeps settings, program, points, limits and records; "Export the CSV first. This cannot be undone." Two-step box: step 1 lists what is deleted and kept and asks for the organiser PIN ("< Back" / "Clear and continue"); step 2 "Bring in the updated records?" ("No, I will upload a list" / "Yes, bring them in"); then a green line "New carnival ready. Race number back to 1. ...".

**2.3a Starter odd-time limits (Claude's suggestion, accepted by Jordan for now, decision 50; real limits later).** A time outside these asks "Check this time" with Keep or Fix. One set for all ages for now; age-based limits can be added later (for example from CCAS records).

| Race | Check if faster than | Check if slower than |
|---|---|---|
| 50 m butterfly | 26.00 | 1:30.00 |
| 50 m backstroke | 27.00 | 1:30.00 |
| 50 m freestyle | 23.00 | 1:30.00 |
| 50 m breaststroke | 30.00 | 1:45.00 |
| 100 m freestyle | 52.00 | 3:00.00 |
| 200 m freestyle | 1:55.00 | 6:00.00 |
| 4 x 50 m freestyle relay | 1:40.00 | 5:00.00 |
| 4 x 50 m medley relay | 1:50.00 | 5:30.00 |
| Year 12 novelty | No check | No check |

Also always checked: a seconds part of 60 or more without minutes (for example 7512), and a time with too many or too few digits. Limits editable in Carnival Organiser.

Other agreed points:
- Relays: each house has an A and B team (6 teams, one heat). Team = house plus letter; swimmer names optional.
- False start rule: whole heat on a warning; anyone who breaks on a warning is DQ. App only needs DQ.
- Swimmers can be added on the day ("+ Not on the list").

**Screens:** Home (PIN, then job; organiser PIN adds Carnival Organiser), Marshal, Place Judge, Recorder, Time Slips, Announcer, Results (results in swim order, medals, filters, HRIS Team List, Newsletter, Export CSV), Houses (standings, points by age group, age champions), Carnival Organiser (see 2.3 point 11). Each job sees only its own screen. Results and Houses are reached from the Announcer only (decisions 75 and 77). Carnival Organiser is reached only with the organiser PIN (79, 84).

**Data structure:**

| Record | Holds |
|---|---|
| config/main | Carnival name, date, age date, pool, lanes, pool length, points scale, odd-time limits, program order and on/off, lock, next race number |
| roster/F, roster/M | Students: id, name, house, sex, age group (no DOB) |
| extras/{id} | Swimmers added on the day |
| events/{no} | Program event number, age, sex, stroke, distance, relay or not, on or off |
| heats/{race-no} | Race number (given when sent), program event, heat number, lanes (swimmer id or relay team), time, status, time source (typed or photo); marshalled by and when; saved by and when; times checked by and when (cleared if a time changes) |
| slips/{race-no} | Photo of the time slip, the race number and the lanes and times read from it, taken by and when (replaced if a new photo is taken) |
| finish/{race-no} | Place Judge's top places: lane and place, dead heats; saved on every tap |
| years/{year}, archive/{year}-config, archive/{year}-roster, archive/{year}-data, photos/y{year}-{race} | Kept past years, look only (decision 95) |
| records/{event} | CCAS record for each race and group: time, holder(s), house (if known), year. Uploaded in Carnival Organiser; updated records carried into the next carnival (67) |
| entries/{event}/{id} | Pre-entries and seed times (not needed for 2027) |

Places, points, totals, champions and swapped (pink) times are worked out on each device, never stored. PINs are not stored in plain text in the app files.

### 2.4 Meet Manager research

- RE1 = MM registration file (athletes only), File > Import > Registration File. Semicolon-delimited. Header line with 5 fields (file title; date created; creator; software version; optional code). One line per athlete, 10 fields: ID; last name; first name; middle initial; sex (M/F); birth date (MM/DD/YYYY in the US spec); team abbreviation (max 5 characters); team name; preferred first name; registration type (optional). Source: https://hytek.active.com/user_guides_html/swmm8/importathletesfromreg.htm
- Swim MM does NOT import semicolon entry files; only .HY3 or SDIF .SD3. Source: https://hytek.active.com/user_guides_html/swmm7/importmeetentries.htm
- (Changed by 100.) The next level takes a HY3 file, not RE1. HY3 is Hy-Tek's own meet file: it carries the athletes (with DOB) and their entries with seed times, so it can hold the HRIS Team List in one file. The exact layout must be checked against a sample HY3 file (question 3).
- Old note: next level uses RE1 (confirmed). Jordan will send a sample.
- DOB never stored: at export the organiser loads the original student list; DOB is matched on the organiser's computer, the file is written, nothing is kept.

### 2.5 Storage (decided 27 October 2026)

- Supabase (chosen over Firebase), Sydney region (ap-southeast-2). One PIN per job, all typed on the same home keypad (88, which replaced the helper and organiser PINs of 85). Home page asks only for the PIN.
- Jordan sets it up from click-by-click steps Claude will write.
- Principal and ICT have NOT approved real student names yet. Privacy summary (Claude doc): https://claude.ai/artifact/W4ZLx85ckd3h6Y584Yueox, "Carnival Results App: Student Data Summary". Jordan to review and send.
- Supabase facts (checked 27 October 2026): free plan 500 MB per project, 2 active free projects, 200 live connections. Free projects pause after 7 days unused (data kept, one-click restore before the carnival). No automatic backups on free, so export CSV after. Pro US$25 a month (about $38 AUD, check rate), not needed. SOC 2 Type 2, AES-256 at rest, TLS in transit. Account, billing and logs (EU) can leave the region; student data only if support is asked for help. Sources: https://supabase.com/pricing, https://supabase.com/security, https://supabase.com/docs/guides/platform/regions, https://supabase.com/legal/privacy-resources/data-residency-and-transfers-faq

### 2.6 Design canvas (S1.1 to S1.38, COMPLETE)

All job boards from S1.37 have the "Job: ..." drop-down in the header. Board files keep their old names (Start.dc.html = Home, Setup.dc.html = Carnival Organiser).

Canvas: "CCAS Swimming App Design", https://claude.ai/artifact/XhQHZdJAwjyhP2K27GApn8 (made-up names only). Built as a Design artifact; boards are project/*.dc.html files plus project/canvas.json. A sticky note beside Home lists the demo PINs.

| Board (file) | Version | Status | Shows |
|---|---|---|---|
| Home (Start.dc.html), top row far left | S1.38 | APPROVED (86) | PIN keypad, then "Swimming Carnival" and 1 Marshal, 2 Place Judge, 3 Recorder, 4 Time Slips, 5 Announcer. Demo PINs: any 4 digits = helper; 9999 = Carnival Organiser PIN, adds a navy 6th tile "Carnival Organiser"; 0000 = red "That PIN is not right. Try again." and the dots clear |
| Place Judge (PlaceJudge.dc.html), top row | S1.20 | APPROVED, rules settled | Race 15, Girls 14 backstroke Heat 1, lane 5 placed 1st and lane 4 2nd (judge overruling times) |
| Marshal (a) (Marshal.dc.html), top row | S1.20 | APPROVED, FINISHED | Start screen, opens blank |
| Marshal (b) (MarshalLanes.dc.html), top row | S1.20 | APPROVED, FINISHED | Lanes screen mid-heat |
| Old Marshal (Main.dc.html) | S1.1 | REPLACED | Kept for comparison |
| Record (Record.dc.html), middle row | S1.33 | APPROVED | MacBook. Lane table with pink lanes, flagged lane, DQ, 7512 check, Times checked button, lock, race overall panel |
| Time Slips (TimeSlips.dc.html), middle row | S1.25 | APPROVED | Phone 390 x 844. Could not read, Wrong slip, No signal demos, Check race list and Race overall sheet |
| Results (Results.dc.html), bottom row left | S1.33 | APPROVED | MacBook. Groups in swim order, filters, tabs, records box with NEW RECORD and EQUALS RECORD |
| Houses (Houses.dc.html), bottom row | S1.33 | APPROVED | iPad landscape 1180 x 820 |
| Announcer (Announcer.dc.html), bottom row | S1.31 | APPROVED | iPad landscape 1180 x 820 |
| Carnival Organiser (Setup.dc.html), bottom row far right | S1.38 | APPROVED (86) | MacBook 1512 x 982. Uses the 620 test students |

Design rules for the pool: tap targets 48 px or more for wet fingers, tap not drag, high contrast light screens, subtle house colours with the house letter in the dot, header badge shows the job, no start times on job screens.

### 2.7 Time slip scanner research (27 October 2026)

- Printing stopwatches: Seiko S149 (about $660 to $970 AUD, check rate and Australian sellers); Ultrak 499 set (about $490 to $610 AUD). Swiss Timing PowerTime II is a pro handheld timer with a built-in printer. Phone timing apps (Swimmingly, Superior Swim Timing, Lane Timer) are another option; could become a Timekeeper job later.
- Sources: https://www.bsnsports.com/p/seiko-s149-stopwatchprinter-system/, https://morleyathletic.com/products/seiko-s149-stopwatch-with-printer, https://www.swim2000.com/products/ultrak-499-stopwatch-and-printer-set, https://nsw.swimming.org.au/sites/default/files/assets/documents/Timekeepers.pdf, https://blog.swimmingly.app/replace-stopwatches-with-the-swimmingly-timing-system
- Decision 3 rules out barcode scanners; reading a time slip with a phone camera is a different thing and is chosen (decision 51).
- The pool's Swiss Timing system prints race number, lane and time, and its race numbers go 1, 2, 3 per heat like the app (decisions 52 and 57). A plain printing stopwatch would not (finish order only, no lanes).
- Reading the photo: planned to run in the browser on the phone (for example Tesseract.js), so no extra service and no names involved. Misreads are caught by the "Could not read" message, the race number match, the odd-time check, the stored photo and the recorder's Times checked step.
- Volume: about 120 races per carnival, so about 120 photos. Kept small (resized on the phone), this should fit the Supabase free plan; confirm in the setup steps.

### 2.8 Test student list (added 28 October 2026)

File: "CCAS XC test students 620.xlsx" in Project Knowledge. All names are made up, so it is safe to load anywhere, including Supabase.

- Tab "Students": columns Surname, Firstname, House (B, J, N), Sex (F, M), DOB (a real date). 620 rows, no blanks or bad values.
- Tabs "Test finish order" and "Counts": cross country only. Not used for swimming.
- Ages as at 31/12/2026 run 12 to 18. Swim age groups from this file:

| Age group | Girls | Boys |
|---|---|---|
| 13 & under (ages 12 and 13) | 88 | 89 |
| 14 | 44 | 44 |
| 15 | 45 | 45 |
| 16 | 45 | 44 |
| 17 | 44 | 44 |
| 18+ | 44 | 44 |

- Houses: Bradman 196, Jackson 202, Newcombe 222.
- Every group has 44 or more swimmers, so tests should enter only some swimmers per race (a real carnival is about 120 races, decision 56).
- Two different students are both called Jack Smith (Bradman, age 13; Newcombe, age 15). The app must keep them apart by id, never by name.

### 2.9 Swim Opt 1 (built 28 October 2026; now at Swim Opt 1.1)

- Swim Opt 1.5 (28 October 2026): test-mode fixes for the handover. Each browser tab gets its own device id (it was shared by every tab in one browser), and in test mode a newly opened tab now hears which devices are on which race, so "Being entered by another device" shows. No change to the look or the rules.
- Swim Opt 1.4 (28 October 2026): carnival years (decision 95). After the organiser PIN a "Which carnival?" screen lists the current year (live) and every kept year (look only, with races and students counted). The header shows the year and a "Change year" button (organiser only). In a past year every screen opens but shows a look-only banner and nothing can be saved; slip photos from that year still open. Start a new carnival (section 8) now: keeps the whole year as archive/<year>-config (settings and records at the time), archive/<year>-roster (students and swimmers added on the day), archive/<year>-data (heats, times, places, slip readings, race counter), slip photos copied to photos/y<year>-<race>, and a years/<year> entry; only then clears the live data; then sets the new year (date +1 year, age as at 31 December of the old year, name year updated, date marked not confirmed). If that year is already kept, it stops and asks the organiser to fix the date first. Announcer page has a Program card (decision 96): each race type in swim order with start time, groups and status (In the water, x of y final, Done, To come). Also fixed: the Carnival Organiser home tile label was drawn outside the tile.
- Swim Opt 1.3 (28 October 2026): relays added to the HRIS Team List (90); Year 12 novelty removed, 74 races (91); dead heat flag (94): the Place Judge's Dead heat button asks "Place judges must split the result" with "Cancel, we can split it" or "Yes, a true dead heat"; the Recorder shows a yellow dead heat message and Times checked asks first ("Keep the dead heat"); Results and the race overall show a yellow DEAD HEAT tag.
- Swim Opt 1.2 (28 October 2026): one PIN per job (decision 88). A job PIN goes straight to that job (no tile screen); its Job pill offers only "Sign out (back to PIN)". The organiser PIN shows the six tiles and the full Job drop-down. Carnival Organiser section 1 has a PIN table: each job, "Test PIN" or "Changed", and a New PIN box with Change; every PIN must be different. Old helper and organiser PINs are no longer used.
- Swim Opt 1.1 (28 October 2026): Recorder layout changed (decision 87). Left column, top to bottom: RACE badge with race name, heat and status; a button row (Go to race, View slip photo, Back to latest, and Next race on the right); the lane table; the help line; Times checked. Right column: Race overall only.

Link: https://claude.ai/artifact/HwqWg91FJcq2coJe2eyiNA (private to Jordan until shared). Source: claude/ccas-swim-opt1.html in Project Knowledge.

- One self-contained page. Runs inside Claude on the shared store (db) plus live presence (room) for the locks. A swappable storage layer: the same calls will point at Supabase later. Opened outside Claude it falls back to "This device only (test)", where tabs on one device stay in step.
- Anyone who opens it must have the page shared with them as Contributor (or Editor) in Claude to save. The PIN only picks the job; Claude sharing is the real lock until Supabase.
- Test PINs until changed on the Carnival Organiser screen: Marshal 1111, Place Judge 2222, Recorder 3333, Time Slips 4444, Announcer 5555, Carnival Organiser 9999 (decision 88). Stored as a hash, not plain text.
- 620 test students already loaded (made-up names, ids t001 to t620, no DOB). "Load the 620 test students" button also on the Students section. "Add made-up test records" button on Records (holders start with "Test:").
- Built to the approved boards: Home (PIN, wrong PIN message, 5 tiles, 6th Carnival Organiser tile, phone 2 by 2 plus full-width tiles); Job pill drop-down with Sign out; Marshal start and pool lanes screens (Not ready yet, Already selected, Next heat, New race, Confirm this heat, + Not on the list, earlier-heat swimmers greyed, leave-mid-heat check); Place Judge (finish-order taps, Dead heat, Undo last, Start again, Confirm places, Go to race, Back to latest); Recorder (typed times, DNS, DQ, pink swaps with slip time underneath, odd-time Keep or Fix, 7512 block, Times checked with the check box, lock per race, race overall panel, View slip photo); Time Slips phone (camera, flash, Next race, Check race, Race overall, Could not read, Wrong slip, No signal); Announcer; Results (filters, HRIS Team List, Newsletter draft, Export CSV); Houses; Carnival Organiser (all 8 sections, Start a new carnival two-step with PIN and records carry-forward).
- Race numbers come from a shared counter with a short lease, so two marshals sending at once get different numbers with no gaps. "Already selected" and the Recorder lock use live presence, so they clear by themselves when an iPad drops out (problem 4).
- Slip reader is in TEST MODE: the photo is saved (shrunk to about 100 to 180 KB) and made-up times are filed, with buttons to test Read OK, Cannot read, Wrong slip and No signal. The real reader waits for slip photos (question 30). Phone OCR (Tesseract) cannot load inside a Claude page; it will work on GitHub Pages.
- Not possible inside a Claude page: printing (program and lane cards come with the GitHub version). RE1 export greyed until the sample arrives.
- Checked by Claude: rules engine tests (judge swap, faster time outside top 4, tie points 12.5, record, houses, 75 program races) and a full run with six devices in a test browser (organiser, marshal, judge, phone, recorder, announcer) with no errors.
- Small rules Claude added in the build: Times checked is blocked while a lane has no time at all (type it or mark DNS or DQ); a group becomes Final when every heat is checked and no marshal still has that group open; dead heat in the judge's order gives both swimmers the faster time; Year 12 novelty lists all 17 and 18+ students (no year level in the student file); HRIS Team List shows individual races only; relay teams 5th and 6th get 5 points. All in questions 44 to 48.

### 2.10 Style options (28 October 2026)

Canvas: "CCAS Swim Style Options", https://claude.ai/artifact/FrNio15kHRpDrY9ifVozzp. Same Recorder screen, same race (Race 15, Girls 14 backstroke) and made-up names in each, so they compare like with like. The gallery sites need a login (Dribbble shots, Mobbin, Tailwind Plus), so the options follow each site's well-known patterns, not copies of any one design.
- A. shadcn style: white, grey borders, left sidebar with the jobs and a "Races to check" list, small outline buttons, Geist font. Very calm; less school colour.
- B. Tailwind Application UI stacked shell: navy top bar with the jobs as tabs (yellow underline on the current job), white page heading with the actions on the right, a row of four status tiles, then table and race overall. Red Hat fonts. Closest to the current look.
- C. Dribbble style poolside scoreboard: dark navy, big condensed numbers (Barlow Condensed), each lane a coloured bar, podium cards for the top 3. Most striking; dark screens can be hard to read in bright sun.
- D. Mobbin real-app pattern: race list down the left (To check / All), lane entry in the middle with Times checked fixed at the bottom, race overall on the right. IBM Plex Sans. Fastest for a recorder working through many races.

### 2.11 Handover package for Claude Code (28 October 2026)

Saved to Project Knowledge as handover/ and given to Jordan as one zip (ccas-swimming-handover.zip):
- CLAUDE.md: rules for the repo (writing style, Swim Opt numbering, PROJECT-STATE updates, the look must not change, the triple visual check, privacy, devices).
- HANDOVER.md: what exists (files, data paths, test PINs), the decisions that shape the code, the build steps (2.0-a port as is, 2.0-b Supabase, 2.0-c GitHub Pages, Jordan's setup steps, triple check), the tests, known quirks, open questions and the first prompt to paste into Claude Code.
- PROJECT-STATE.md: this file.
- src/: the Swim Opt 1.5 source (core.js, store.js, ui1.js to ui5.js, styles.css, build.py) and test-students.json (620 made-up students, no DOB). build.py rebuilds the live app byte for byte.
- tests/: engine.test.js (rules engine, all pass), flow.py (six devices, full carnival, dead heat, new year, past year), baseline_shots.py (makes the screenshots), visual_diff.py (check 1, 0.1% threshold), slip.jpg.
- baseline/: 384 screenshots (48 screens and states x iPad landscape, iPad portrait, MacBook, phone x light and dark), taken with the real Red Hat fonts. A full retake matched with 0 differences, so the pixel check can be trusted.
- Known quirks in the baseline (not to be "fixed" without Jordan's OK): full-page shots can show the sticky header or a toast mid-page; on a phone a selected Recorder time box scrolls the lane table sideways; date fields follow the browser's language.

Triple visual check before Jordan sees any build: (1) pixel diff against baseline/; (2) Claude in Chrome walk-through of the full carnival at every device size in Jordan's Chrome; (3) a separate fresh-eyes review agent. A failure goes back to the build, never to Jordan.

### 2.12 Swim Opt 2.0-a: port as is (28 October 2026)

Repo layout (in the ccas-swimming folder; not a git repo yet, that comes with 2.0-c):
- index.html: the page shell from build.py with the head and fonts unchanged, plus a doctype, charset and viewport line (the Claude page added these around it).
- css/styles.css; js/core.js, js/store-local.js (was store.js), js/ui1.js to js/ui5.js: copied unchanged.
- js/test-students.js: the 620 test students, made from src/test-students.json exactly as build.py did.
- src/ is kept as the Swim Opt 1.5 reference for now.
- tests/engine.test.js now loads js/core.js (was src/core.js). No other test change.
- The files load as separate scripts. They were checked first: no two files declare the same name, and no name clashes with the browser's own.

Tools on Jordan's Mac (no Homebrew, no admin): a Python environment in SWIM 2027- App/.venv with Playwright, Chromium and Pillow. Node comes from Playwright's own copy for now.

Results:
- tests/engine.test.js: all pass (time parser, judge swap, faster time outside the top 4, tie points 12.5, record and house totals, age champions, student parser, 74 races).
- tests/flow.py (six devices: full carnival, dead heat, new year, past year): no errors. It checks that every step runs, not the results on screen.
- Port against the untouched Swim Opt 1.5, both shot on this Mac: 384 of 384 screens match with 0 pixels different. One full run had a one-off text smoothing change on every iPad portrait dark shot; two re-runs of both pages matched exactly.
- Check 1 against baseline/: 384 of 384 over the 0.1% limit (0.25% to 3.71%), only at the edges of letters. The untouched Swim Opt 1.5 gets the same 384 failures by the same amounts on this Mac, so it comes from the screenshot machine, not the port (problem 15).
- Check 1 against baseline-mac/ (decision 101): 384 of 384 pass.

### 2.13 Swim Opt 2.0-b: Supabase (28 October 2026, not yet run on a real project)

Files:
- supabase/01-setup.sql: one table per collection (id, doc, updated_at), row-level security, the PIN functions, next_race(), doc_update() (deep merge, the same as test mode), the private "slips" photo bucket, and live updates. Safe to run again.
- supabase/02-seed-test-students.sql: the 620 test students (made by tools/make_seed.py).
- js/store-supabase.js: the same calls as store-local.js. Loads the Supabase library (js/vendor/supabase.js, version 2.117.3) only when js/config.js is filled in, so test mode runs exactly as before. ?mode=local still gives test mode.
- js/config.js: the project URL and public key (empty until Jordan's setup).
- SETUP.md: Jordan's click-by-click setup steps.
- tests/sql_test.py: tests 01-setup.sql on a throwaway Postgres on this Mac with stand-ins for Supabase's own parts. 49 checks, all pass.

How it works:
- Each browser tab signs in anonymously on its own, so each tab is its own device (as in test mode).
- The PIN is checked on the server: claim_role() compares the PIN hash with a private table and records the device's job. No job can read a PIN hash. When the organiser changes a PIN, the server keeps the hash and config/main only shows "set" for that job.
- Rules: Marshal writes heats and swimmers added on the day; Place Judge writes places; Recorder writes times; Time Slips writes times, slip readings and photos; Announcer reads only; Organiser writes everything. Nobody reads anything without a job. When results are locked only the organiser writes. A past year cannot be written. The organiser cannot write while a past year is open.
- Race numbers: next_race() locks the counter row, so two marshals at once get different numbers with no gaps (tested with 50 at once).
- Wrong PINs: 5 wrong in 5 minutes and that device must wait; 100 wrong in 10 minutes in total and every device must wait.
- Presence ("Already selected", the Recorder lock) uses a private Realtime channel that only a device with a job can join. A device that drops out is removed by Realtime.
- Offline queue kept from store.js; queued changes show on the device straight away.

Small logic changes in the screens (only when Supabase is on; test mode unchanged, check 1 passes):
- ui1.js: connect() tries Supabase first; the PIN keypad asks the server; Sign out tells the server; picking a year tells the server; a job the server does not know is forgotten on load.
- ui5.js: Start a new carnival checks the organiser PIN on the server.

Tested so far: rules (sql_test.py, 49 of 49), engine tests, six-device flow in test mode, check 1 (384 of 384), and the page loads with Supabase turned on and no errors.

### 2.14 Swim Opt 2.0-b on the staging project (28 October 2026)

- Project: ccas-swimming-staging, Sydney (ap-southeast-2), free plan. URL and publishable key in js/config.js. Anonymous sign-in on, limit 100 per hour. 01-setup.sql and the 620 test students loaded.
- tests/supabase_live.py (staging only): clears the carnival data, runs the six-device flow and checks what it saved (kept year with its heats, times, places and photos; live data cleared; race number back to 1), then two marshals at once (30 numbers, no gaps or repeats), a heat showing live on another iPad, presence, two Recorders on one race (second locked, freed when the first drops out), the phone offline (photo waits, header shows the count, sends by itself, Recorder sees it live and can open the photo), and the security rules over the API (no PIN, wrong PIN, Marshal cannot write times or photos, Announcer cannot write, past year cannot be written, signed out reads nothing). It puts the 620 test students back at the end.
- Bugs found by the live tests, all fixed:
  1. The Supabase library shares a sign-in between tabs in one browser, so a new tab took over the other tabs' sign-in and their live updates stopped. Each tab now has its own.
  2. A PIN typed while the page still said "Connecting" was checked the old test-mode way, then thrown away. The keypad now waits for the connection.
  3. Fast taps (Place Judge) could be undone for a moment by the server's echo of an earlier tap, so Next race could show a wrong "Confirm places" box. A device now ignores echoes of its own saves still on the way, then reads the record again.
- Result (28 October 2026, after all fixes, decisions 103 and 106 in): tests/supabase_live.py 30 of 30 pass on staging. Test mode: flow passes, check 1 384 of 384. Swim Opt 2.0-b is DONE apart from checks 2 and 3 of the triple check, which run on the GitHub Pages build (2.0-c).
- Each run of the live tests signs in about 25 test devices, so only about 3 runs fit in an hour (the limit is per hour, per internet address). At the carnival each device signs in once per browser tab, so 100 an hour is plenty; raise it if many devices show "Connecting" at once.

### 2.15 Swim Opt 2.0-c: git and GitHub Pages (28 October 2026, in progress)

- git repo in the ccas-swimming folder. Branches: main (live link) and staging (test link), both on the same first commit. GitHub account hammerpest, repo https://github.com/hammerpest/swimming (public; named ccas-swimming-carnival until 13 November 2026). Commits use the GitHub no-reply email (email kept private on GitHub). Pages source is GitHub Actions; staging is allowed in the github-pages environment.
- .gitignore: .DS_Store, Python caches, diff-report/, flow-shots/, shots/, _site/.
- .github/workflows/pages.yml: runs on every push to main or staging. Puts main at the site root and staging at /staging/ (index.html, css/, js/ only; tests, baselines, src and docs are never published) and deploys with GitHub Actions.
- Links: https://onlinecarnivals.au/swimming/ (main), https://onlinecarnivals.au/swimming/staging/ (staging), https://onlinecarnivals.au/swimming/parents/ (parents).
- Both links use the Supabase project in js/config.js (staging) until the live project exists (step 2 in section 7).
- Pushing uses HTTPS with a fine-grained token that only reaches this repo. Jordan pastes the token in the Terminal; Claude never sees it. macOS keeps it in the Keychain. Since 8 November 2026 each repo keeps its own Keychain entry (credential.useHttpPath), so the athletics token no longer replaces this one. A 403 "Permission denied to hammerpest" means the wrong or an expired token: regenerate it on GitHub and push once in the Terminal.
- Checked locally: the site served from a sub-folder (as Pages does) runs the six-device flow with no errors, and Supabase mode loads with no console errors.

### 2.16 Check 2: Claude in Chrome walk-through (29 October 2026, PASSED)

Run in Jordan's Chrome on https://hammerpest.github.io/ccas-swimming-carnival/staging/ with the staging Supabase project. Jordan's Chrome window could not be resized (it stays 1512 x 670), so each device was a tab holding the app in a frame of the exact device size; the app lays out to the frame's size.
- Organiser, MacBook 1512 wide: wrong PIN 0000 and organiser PIN 9999 checked on the server; year pick; 6 tiles; student import; test records (48); all 8 sections; lock and unlock.
- Marshal, iPad landscape 1180 x 820: Not ready box, Race 3 (8 lanes, Girls 14 backstroke), Next heat, Race 4 (3 lanes), Confirm this heat, green sent line.
- Place Judge, iPad portrait 820 x 1180: places 5, 4, 1, 2 on Race 3; Dead heat box and a true dead heat on Race 4.
- Time Slips, phone 390 x 844: Check race, Cannot read, Read OK, Next race, Wrong slip, No signal.
- Recorder, MacBook 1512 x 982: phone times and judge places arrived live; pink swaps; 7512 "Over 60 sec"; 2100 "Check this time" with Keep and Fix; a second Recorder (organiser tab) was locked out of Race 3 ("On another device"); Times checked on Race 3; dead heat box and Keep on Race 4.
- Announcer, Results (all three tabs) and Houses, iPad landscape: Race 3 and 4 final result, NEW RECORD, DEAD HEAT, HRIS tags, house standings, age champions, program; the results lock showed live.
- Compared with baseline-mac: Home PIN, organiser Students, Marshal lanes, Place Judge placed, Time Slips read OK and No signal, Recorder odd time, Announcer. Same layout, text and colours. Only expected differences: the header pill says "Online, all sent" (not "This device only (test)"), race numbers start at 3 (staging already had Races 1 and 2), names and times differ where the test slip times are random, and staging already had the 620 students loaded.
- No sideways scroll on any screen at phone width (390) or iPad portrait (820): Home, year pick, tiles, all 6 jobs, all 8 organiser sections, Results (3 tabs), Houses.
- Console: no errors in any tab. Network: every request 200 (app files, Red Hat fonts, PIN check, all Supabase reads and saves).
- Not covered here: dark theme (it follows the Mac's own setting, which Claude may not change; check 1 covers dark pixel for pixel); Start a new carnival and past years (skipped so the staging year was not archived; tests/supabase_live.py covers them on staging); the main link (same files as staging).
- Staging now holds test Races 1 to 4 from this walk-through. tests/supabase_live.py clears them.

### 2.17 Check 3: fresh-eyes review (29 October 2026, PASSED)

- 384 new screenshots taken from the live staging link in test mode (tests/baseline_shots.py). Against baseline-mac: 0 different (so check 1 also passes on the published build).
- A separate agent that did not build the app compared them with baseline/. Verdict: PASS, the look has not changed. Only differences: text edge smoothing (problem 15) and the date fields showing in Australian order (the known "date fields follow the browser's language" quirk). It also rebuilt the untouched Swim Opt 1.5 and shot the live page itself: pixel-identical.
- No sideways scroll at phone width on any of the 48 screens, both themes. Dark theme fully dark on every screen.
- Found, but ALREADY IN THE APPROVED LOOK (same in Swim Opt 1.5; css/styles.css is unchanged), so not fixed without Jordan's OK (question 55):
  - Dark theme contrast below WCAG AA: white text on the green buttons (Go, Confirm this heat, Times are right, the slip flash) 1.83:1; white on the red Start a new carnival button 2.24:1; house dot letters 2.03 to 2.80:1.
  - Both themes: bronze medal number 3.14:1; NEW RECORD tag 3.44:1.
  - Tap targets under 48 px: the Job pill and header links (39 to 40 tall), Sign out link (31), organiser fields and small buttons (30 to 45), Recorder time boxes (43), DNS and DQ (40), Keep and Fix (36), Results tabs and filters (44), Marshal list buttons on a phone (36), Time Slips test buttons (44).
- Not covered: real iPads and Safari (step 6), hover and focus states.

### 2.18 S1.39 options: contrast and tap sizes (29 October 2026, waiting for Jordan)

Canvas "CCAS Swim S1.39 Options": https://claude.ai/artifact/4RQVvLyyJjPp9REjWEBwnS. Four boards:
- Now (approved S1.38), dark theme: green buttons 1.8:1, red Start a new carnival 2.2:1, house dot letters 2.0 to 2.8:1, bronze 3.1:1, NEW RECORD 3.4:1.
- Option A, dark letters on bright colours (dark theme only): letters on the green and red buttons and the house dots turn near-black #0b1222; the fills stay as now. Green 10.2:1, red 8.4:1, dots 6.7 to 9.2:1.
- Option B, white letters on deeper colours (dark theme only): buttons and house dots use the light-theme colours (green #17744a, red #ad2a20, houses #c8302a, #23824a, #2f5fc4). Green 5.8:1, red 6.7:1, dots 4.8 to 5.9:1.
- Both options, both themes: bronze medal #9a5b1c (5.4:1) and NEW RECORD tag #b83a0c (5.8:1).
- Tap sizes (with either option): header links and Job pill 48 px (header 8 px taller), Recorder time box, DNS, DQ, Keep and Fix 48 px (lane rows about 5 px taller), Results tabs, Marshal list buttons, organiser fields and small buttons 48 px.
- Light theme buttons and dots already pass and do not change.
- Once Jordan picks: build as Swim Opt 2.1, new baseline-mac and baseline shots for the changed screens, all three checks.

### 2.19 Swim Opt 2.1: S1.39 Option A (29 October 2026, on staging only)

- Branches from now on: new work goes on staging first; main only gets it after Jordan approves on the staging link.
- css/styles.css: new tokens --on-ok, --on-bad, --on-house (white in light, #0b1222 in dark), used by the green buttons and slip flash, the red button and pressed DNS/DQ, and the house dots. --bronze is now #9a5b1c and the NEW RECORD tag uses a new --rec #b83a0c (both themes); --flame stays for the orange record borders. index.html comment says Swim Opt 2.1.
- Check 1 against baseline-mac: 218 of 384 screens identical; 166 differ, none changed size. The 48 light-theme changes are only screens with a bronze medal or NEW RECORD tag; the dark changes are those plus the green and red buttons and house dots. Checked by eye before and after (Recorder dark, Results light, Marshal Go dark).
- Contrast measured on the page: light 4.8 to 6.7, dark 5.4 to 10.2. All pass 4.5.
- Still to do before Jordan approves: checks 2 and 3 on 2.1; then new baseline-mac and baseline shots once Jordan approves, so check 1 compares with the new look.

### 2.20 Swim Opt 2.1, more (29 October 2026, on staging only)

- 48 px tap sizes (111): header links and Job pill, small buttons (min 48 x 48), DNS and DQ, inputs and selects, Results tabs, the Marshal name search, Time Slips test buttons, the Date confirmed row. The on/off switches keep their look with an invisible 48 px tap area. Audit on all 384 screens and states: nothing under 48 px, no sideways scroll.
- Slip reader (110): js/core.js parseSlip() turns the slip text into race, lanes, finish order, and "unsure" lanes (time does not match the clock check). js/slip-reader.js reads the photo on the phone with Tesseract.js 5.1.1 (js/vendor/tesseract, about 11 MB, loaded only on the Time Slips phone in live mode): reads in grey first, then a black and white second look if anything is missing or doubtful. Engine tests for the text, including 1:12.34 and common misreads.
- Tested on Jordan's simulated sample and 5 harder copies (blurred, tilted 4 degrees, shadowed, small, on a bench): all 6 read exactly, nothing silently wrong, under 1 second each on the Mac. A phone will be slower, and the first read downloads the reader.
- Live mode: the phone reads the photo for real ("Read the photo", picked by default); the four practice buttons stay. Test mode (?mode=local) is unchanged. An unsure lane is filled but shows the yellow "Check this time: slip hard to read" on the Recorder with Keep and Fix, and counts for the Times checked box.
- Tested on staging: the sample slip on Race 2 gave "Wrong slip? This slip says Race 1"; on Race 1 it filled lanes 2, 3, 4 and 6, with lanes 1 and 5 "Not on slip"; the Recorder showed the photo under Race overall; no errors.
- Ticks and slip photo (112): built as asked. Only the 7 Recorder screens change in the baseline set.
- Noticed, not changed: on the Recorder, the "Not on slip" placeholder is cut to "Not on sl" in the time box (same in 2.0); "Not on slip" shows in full underneath.

### 2.21 Checks 2 and 3 on Swim Opt 2.1 (29 October 2026)

- Check 2 (Claude in Chrome, staging link, frames at each device size): PASSED. Marshal sent Race 11 (iPad landscape), Place Judge tapped places (iPad portrait), the phone read a drawn slip for real (390 wide) with the green tick, Recorder (MacBook) had every lane's own time, the photo and the lane 8 warning; Announcer, Results (3 tabs) and Houses counted Race 11. Sweep of 18 screens at 390 and at 820 wide: no sideways scroll, nothing under 48 px, no errors, no failed requests.
- Found in check 2 and fixed: after a deploy, Chrome kept old app files for up to 10 minutes and could mix old and new. .github/workflows/pages.yml now adds ?v=<commit> to every script and the stylesheet in index.html.
- Check 3, run 1 (fresh agent): look PASS; reader FAIL. Slip times for lanes with no swimmer were used in the judge swap (a wrong time on Sophie Brooks); a hard photo could be wrong with no warning. Fixed: only marshalled lanes count; the Recorder warns "The slip has a time for lane N, but no swimmer was marshalled"; a lane whose clock check cannot run is unsure.
- Check 3, run 2 (new agent): look PASS; reader FAIL on 82 copies: a smudged lane digit moved a time to another lane; warnings lost when the two readings were combined; a stop line with no time dropped silently; race number disagreement ignored. Fixed: the photo is always read twice (grey and black and white) and compared; the reader's own confidence (0 to 100) for each lane number, time and the race number is used (a smudged digit scored 17, clean ones about 90; under 70 is unsure); a lane twice or found by one reading only is unsure; a disputed race number asks for the photo again; empty lanes say "Not read: check the photo" when any of the slip was in doubt.
- Check 3, run 3 (new agent): look PASS (every difference is an approved change; tap, scroll, contrast and dark theme all pass); reader FAIL on 15 of 118 new attacks. Fixed: a photo showing two slips (a continuous roll) is refused ("This photo shows more than one slip..."); a "sec" line with no readable time is reported; when the slip's lanes do not match the marshalled lanes (some slip lanes with no swimmer and some swimmers with no slip time), the phone gives an amber "check it is the Race N slip" and the Recorder shows "Lanes do not match marshalling" and "Not read: check the photo".
- Graded after the fixes, on all 208 hard slips from the three testers (truth known for each): 33 exact, 125 flagged, 42 refused. The other 8 cannot be seen in the photo: a lane fully covered or cut off (3; Times checked stays blocked for a marshalled lane with no time, decision 92), a pen stroke turning 3 into 8 (2; caught by the lane-match warning when marshalling is right), a torn race digit read as another race (3; the phone says "Wrong slip?" unless it is on that exact misread race). Check 3 has not been run a fourth time on these last fixes (question 56).
- Speed: about 0.8 to 1.3 seconds per photo on the Mac (two readings). A phone will be slower; not yet measured.
- Staging data cleared with the reset step of tests/supabase_live.py: no races, times, slips, records or kept years; 620 test students; race counter back to 1. PINs unchanged.

### 2.22 Check 3, run 4, on Swim Opt 2.1 (29 October 2026)

- New agent, test mode only, nothing written to the staging database. Look: PASS (DOM and style compared element by element with main: only the approved changes).
- Reader: FAIL on 147 new attacks. Fixed: two slips side by side (joined on one line), or any printed lane or time above the "LANE MODE" line (a cut roll), are refused; a race number found by only one of the two readings, or with more than one number after the slash (a number written on the slip), asks for another photo. A start-time check was built, then removed at Jordan's request (decision 116).
- Graded on all 355 hard slips from the four testers: 41 exact, 208 flagged, 85 refused, 3 lanes fully covered (accepted, decision 115; Times checked stays blocked), 5 lane digits half covered to look like another clean digit (lane-match warning fires), 13 faded or torn race digits read as another race (for example 23 read as 3). Those 13 are safe in the normal flow (the phone is on Race 23, so it says "Wrong slip?") and only a risk if the phone has been taken back to the misread race (question 57).
- Found by the tester: main's deploy did not version-stamp the files. Fixed: .github/workflows/pages.yml is the same on main and staging now.
- Engine tests 34 of 34; six-device flow in test mode no errors. Live slip test on staging not re-run (Jordan may be testing there).

### 2.23 Check 3, run 5, on Swim Opt 2.1 (29 October 2026, main)

- Test mode only; nothing written to the database. Look PASS (element by element against 2.0: only approved changes; the phone header grows 7 to 26 px where pills wrap). Main and staging served identical files.
- Replace box (117): PASS at all 4 sizes and both themes.
- Reader, 122 new slips: 19 exact, 48 flagged, 44 refused, 2 accepted (faded race digit), 9 photos with two slips flagged but not refused. In all 9 every time from the other slip was yellow; none passed as sure. In the worst (#203, another slip with its header covered placed to the left) every time came from the other slip, all yellow, and the lane-match warning fires; pressing Keep or "Times are right" on all of them would save the wrong race's times.
- Fixed on staging only (main unchanged while Jordan tests): a misread "MODE" no longer gives the wrong "more than one slip" message (it now says Could not read); two stop lines read on one line count as two slips. Engine tests 36 of 36.
- Also noted: 16 of 28 damaged photos refused (safe, but the phone may often ask for another photo); a low-confidence lane read the same way by both readings passes as sure (no wrong value found); the No signal practice button could overwrite a replaced slip within 8 seconds (practice only).

### 2.24 Reader after check 3 run 6 (29 October 2026, staging)

- Check 3 run 6 (196 new photos, test mode only): staging pixel-identical to main; reader FAIL on two-slip photos with the other slip's header folded away (times all yellow) and lanes dropped silently when "stop" or "sec" was garbled; 3 of 24 fair photos refused.
- Fixed: finish order, a lane twice and two times on one line used as two-slip signs; a stop clock more than 10 seconds from its time in both readings means two slips; any line with a clock or a time that cannot be used is reported, never skipped; clocks read with a space ("08:04:00. 339") are accepted; a lost slash before the race number is allowed. Engine tests 45 of 45.
- Graded on all 673 fake slips from the six testers: no time is wrong without a warning; the 24 fair photos: none refused (8 exact, 16 flagged). One two-slip photo (heats seconds apart) gives one foreign time, marked yellow.
- Decision 118 then changed the phone: a photo that looks like two slips or is muddled is no longer refused. It is sent with every lane yellow, an amber "the photo may show more than one slip. The Recorder will check it." and a slip panel chip "May show more than one slip: check the photo". The phone only refuses when it cannot tell the race (race number unreadable or unsure) or the slip is for another race ("Wrong slip?").
- Not re-run after 118: check 3 (Jordan asked to stop the rounds); a live read on staging (Jordan testing there).

### 2.52 Swim Opt 2.31: two carnivals in one year and clearer Which carnival cards (21 November 2026; branch claude/adoring-cerf-5aae2a, not pushed)
Decisions 197 to 200, design S1.49 version 3 (https://claude.ai/artifact/CfwXdYhjUHPP4QMaSK3Ydp). Scoring, results, house points, HRIS and HY3 are unchanged.
- How it is stored: the first carnival keeps its ids (config main, counter race, heats r0001, photo r0001.jpg); the second carnival's start with b_ (b_main, b_race, b_r0001, b_r0001.jpg; kept as b_2027, photos b_y2027-r0001.jpg). config running holds the running carnival's key. Existing data needs no change.
- js/carnival.js (new): the store wrapper, so every screen keeps plain paths and sees only the carnival open on that device; the Which carnival cards (fill and 3 px outline always on, navy under the mouse, no gold outline); Add a carnival (asks first; the other level; same pool, lanes and age date; PINs shared); the morning question; the running box in 1. Carnival details; a job device on the wrong carnival loads the page again on the running one (also when the Organiser switches it while helpers are signed in). Presence ("Already selected", the Recorder lock) counts only devices on the same carnival.
- Server (supabase/01-setup.sql, safe to run again): a job writes only to the running carnival and only while that carnival is unlocked (can_write_row); next_race and clear_practice take the carnival; b_main cannot hold or change PINs (decision 198); public.running_key(). supabase/03-parent-results.sql: the parents page shows the running carnival, with plain ids. Old pages (2.30) keep working with the new SQL, and 2.31 works with the old SQL for one carnival (Add a carnival asks for the SQL first).
- Check 3 first run FAILED on two points, both fixed: (A) "Change carnival" is longer than "Change year" and reflowed the header on iPad portrait and some past-year screens, so the header says "Change carnival" only when a year has two carnivals (with one, every screen is as in 2.30); (B) a Primary date in an earlier year relabelled it "2026 Primary", so the second carnival's date cannot be before the first carnival's year (toast).
- Check 1 PASSED: tests/baseline_shots.py on 2.30 (c5ae75d) and 2.31, 376 screens each, no errors, no screen changed size. 60 over 0.1%: the 16 Which carnival shots (the approved cards) and the Organiser header at MacBook and iPad landscape (badge v2.31 only). The MacBook set was re-shot once for text smoothing.
- Check 2 PASSED in Claude in Chrome (test mode, MacBook size): Add a carnival, open 2027 Primary (header "2027 Primary", Change carnival), not running box and its question, Make Primary running, a Marshal PIN in a new tab opens Primary, switching back moves the Marshal to Secondary by itself, an early Primary date refused; no app console errors, every file 200. The test Primary carnival was removed from Chrome's test data afterwards.
- Check 3 PASSED on the rerun (fresh-eyes agent): every difference approved; new chips, boxes and card text 4.97:1 or more in both themes; cards, buttons and the Add link 48 px or more; no sideways scroll at 390 px with two carnivals. Note: an old kept year saved before 2.31 shows only its year ("2027"), with no level.
- Other: the Program level switch cannot make both carnivals the same level; PIN changes made in the second carnival go to the shared PINs; Start a new carnival keeps only the carnival it is pressed in (question 99); "Change carnival" in the header, the lock bar and the Start a new carnival box. Badge v2.31. css/styles.css: new token --lt-card and the card rules (the gold pill rule removed).
- Tests: tests/sql_test.py (18 new checks: writes, race numbers, Recorder, photos, lock, clear, PINs, parents page, all per carnival), tests/store230.py (2 new), new tests/flow231.py (29 checks: cards, Add, open Primary, its own races, morning question once per sign-in, Marshal and a new Place Judge follow the running carnival, the details button, level switch, shared PIN change, Start a new carnival on Primary and its kept year). All other suites pass: engine, ages, hy3, slipmerge, flow, flow27, flow216, flow218, flow230, multitimer, parents_test, slip220, slip223.

### 2.51 Swim Opt 2.30: the half-day simulation fixes (16 November 2026; on staging (b37c0bf) and main (d710846) the same day)
All 11 findings of work/half-day-sim-findings.md. Scoring, results, house points, CSV, backup contents and HRIS are unchanged.
- 1 (problem 26, Must fix). Cause: Supabase closes a device's channel after more than 5 presence updates in 30 seconds ("Client presence rate limit exceeded"; the run's log has it before all 17 Recorder closes, 2 Marshal and 1 relief Marshal). The Recorder sent one for every race it opened. js/store-supabase.js now: sends a presence update only when it changes, at most 4 in any 30 seconds (a later one waits; only the newest goes), joins a closed or failed channel again by itself (1, 2, 4 ... 30 seconds), and again at once when signal comes back or the page is shown, then reads every table again so nothing missed is lost. The header says "Reconnecting" while it is down (192).
- 2 (problem 27, Must fix). The log shows the Recorder's typed save (INSERT) reached the server about 2 seconds before the phone's late send (UPDATE), so the save was not the problem; yet lane 4 ended as the multitimer time. Replaying the same records on a local copy of 01-setup.sql keeps the typed time (new test in tests/sql_test.py), so staging's trigger may be older than the file: Jordan's read-only check in SETUP.md section 6. Fixed in the app either way: a slip or multitimer send now merges with the server's copy at the moment it goes (store-supabase.js write()), not the copy the phone had when Send was pressed. The server trigger still does the same.
- 3 (problem 28) and 11. New public.clear_practice(run_id) in supabase/01-setup.sql (safe to run again): one all-or-nothing call clears races, times, places, slips and added swimmers, race number 1, unlocks, new run id; students, settings, records and kept years stay; Organiser only, not in a past year. The page then removes this carnival's slip photos (r*.jpg; a kept year's y* photos stay) by listing the bucket. Until the SQL is run, the old record-by-record clear is used. "Clearing..." stays until done (192).
- 4. Checked, not changed: the race number "1" is refused when both readings see it with low confidence, the same rule that stops a blurred race 10 being read as 19. Jordan's real samples read race 1 first time (tests/slip220.py and slip223.py pass). Look again with real Quantum slips (question 30).
- 5 (193). Place Judges announce the race they are on; two on one race both see the note; a phone whose places were replaced is told (toast).
- 6. Cause: every tap saves the whole places record, and fast taps were saves on the road at once, so a slower earlier one (3 places) could land after the 4th tap's. Saves of one record now go one after another, in order.
- 7. Two rules in slipMerge (js/slip-reader.js): a time found by one reading only is sure when that reading was sure of it (confident digits and its stop clock agrees to the hundredth) and the other reading has that time under no other lane; a time both readings agree on is sure when either clock agrees. Readings that differ stay yellow (every misread). Bench of 70 slips drawn like the simulation's (old rules): 89 right times yellow of 321, 16 misreads all yellow; the new rules on those readings would clear 73 of the 89 and no misread. New bench of 70 fresh slips with 2.30: 9 right times yellow of 344, 13 misreads, all yellow. To check again with real Quantum slips (question 30).
- 8 (194). Time Slips shows the sent layout with "Race N times are in from the Recorder. No photo needed." and Next race once the Recorder has typed every lane.
- 9. The full backup (and Start a new carnival) no longer asks for a photo for multitimer races.
- 10 (195). Not changed; check on a real iPhone.
- Tests: tests/store230.py (new: store against a stand-in Supabase: presence limit, rejoin, reread, save order, late-send merge, clear), tests/flow230.py (new: two judges, Time Slips, Clearing...), tests/slipmerge.test.js (new), tests/sql_test.py (race 43 replay and Clear practice data added). All pass, with engine.test.js, ages, hy3, flow.py, flow27.py, flow216.py, flow218.py, multitimer.py, parents_test.py, slip220.py and slip223.py.
- SQL step for Jordan: run the 2.30 supabase/01-setup.sql on staging (SETUP.md section 6), plus the read-only check there.
- Check 1 PASSED: tests/baseline_shots.py on 2.29 (last commit) and 2.30, 376 screens each, no errors. 338 identical; the 38 over 0.1% are Organiser screens (ipad-land and macbook, both themes) where only the badge changed (v2.29 to v2.30, which moves the title about 1 px). Check 3 also found 4 Recorder shots with a 4 x 1 px text-smoothing spot (not visible).
- Check 2 PASSED in Claude in Chrome (test mode, MacBook size; phone and iPad sizes from the Playwright runs, problem 18): Organiser loads students, Marshal sends a 50 m and a 100 m race, Place Judge places, Time Slips sends a photo slip and a multitimer race, Recorder keeps, types and checks both (pink judge-order times, typed time kept), Announcer reads the result, Clear practice data. No console errors.
- Check 3 PASSED (fresh-eyes agent): the three new states match the existing styles in both themes, contrast 4.97:1 to 15.9:1, buttons 48 px or more, no sideways scroll, no console errors. Fixed from it: the two-judge note moved below the prompt so the phone prompt keeps its tight style. Left for Jordan (not faults): with the two-judge note showing, the phone Place Judge screen needs a scroll for Start again; the phone toast is half the screen wide, so "Another Place Judge changed the places for Race N." wraps to 3 lines for its 3 seconds (the toast style is unchanged since 1.5); the Time Slips button still says "Replace this slip with a new photo" when the Recorder typed the race.

### 2.50 Swim Opt 2.29: darker dashed lines and outlines (13 November 2026; on staging and main the same day, f424a84)

Decision 189. Only the --lt-line token changes: light rgba(20,32,63,.3) to .5 (contrast 1.9 to 3.2 to 1 on #f3f5fb); dark rgba(255,255,255,.28) to .4 (2.5 to 3.8 to 1 on #0b1226), in css/styles.css (light, prefers-color-scheme dark, data-theme dark) and parents/parents.css (light, prefers-color-scheme dark; it has no data-theme rule). Badge v2.29 (js/ui1.js, index.html).
- Check 1: tests/baseline_shots.py before (2.28) and after, 376 screens; plus 20 parents page shots (phone and MacBook, both themes, off, home, events, event, houses). Every screen changed (the lines are on every screen); no screen changed size. A control run of 2.29 with the old line colour forced matched the 2.28 shots except the Organiser badge, so nothing else moved. The only pixels that got lighter in light (or darker in dark) were the badge text and the parents page clock.
- Check 2: built-in browser on the local test page (Claude in Chrome not used for this one-token change): app and parents page read the new token, v2.29, no sideways scroll, no console errors, all files 200. Tests: engine and parents_test pass.
- Check 3: PASS. Every difference is a line or outline, or the badge; both themes right; nothing too heavy. Note: on the light parents and Announcer screens the dashed dividers now sit a little stronger than the pale table row rules.

### 2.49 Swim Opt 2.28: "In the water now" label navy in the light theme (13 November 2026; on staging and main the same day, 447de58)

Decision 187. css/styles.css only (html.jobs .water .label #1d3160 in light; dark keeps var(--navy-muted)). Badge v2.28.
- Check 1: against the 2.27 shots, only the label on the 8 light Announcer screens and the badge on the Organiser screens changed.
- Check 2: Claude in Chrome, local test page: label rgb(29, 49, 96), v2.28, no sideways scroll, no console errors.
- Check 3: PASS; contrast 11.6 to 1 (was 1.6 to 1); dark label unchanged (10.5 to 1); nothing else moved.

### 2.48 Swim Opt 2.27: 2.22, 2.23, 2.25 and the landing finish line (13 November 2026; on staging and main the same day, b0e7cdb)

Decisions 171, 172, 179 to 182, 185, 186. Badge v2.27.
- 2.22: parents page, two swimmers with the same first initial and surname (among swimmers in heats) show two letters of the first name, everyone else one; in supabase/03-parent-results.sql and the test-mode copy in parents/parents.js. Slip reader (core.js parseSlip): "LANE MODE 1/105" reads race 105; "1.105" (slash read as a point before three digits) is taken as "1/105"; two-digit races unchanged.
- 2.23: js/slip-reader.js slipSecondTry, only when the first try finds no race and no lane. Four cleaned readings (3 x 3 median, divide by local paper brightness, Otsu; 1000 and 1200 px, grey and black and white). Start clock from the lanes (12 ms window, 3+ lanes); a lane is sure only if one time fits that start within 10 ms, two readings give it and no other lane has the same time and clock. Race needs three votes (two whole readings) with no rival. Jordan's photo (tests/slip-photo-2.jpg): race 1, 6 lanes sure and right, lane 5 yellow, lane 2 missing ("Some lines not read"); about 14 s on the Mac, longer on a phone. A 2 degree tilted copy is asked for again. Jordan's paused js/core.js work (clocks and start returned) is now committed as part of it.
- 2.25: css/styles.css html.jobs (set in renderHeader) carries the S1.46 version 4 job screen layer (jobs.css from the mock-up), under the navy header. No ticker on job screens.
- Landing page (landing/index.html, copied to ../onlinecarnivals-site and committed there, not pushed: no token): S1.47 B finish line; dot positions in % of the lane.
- Tests: engine (race 100+), sql_test (name clash), new tests/slip223.py; flow218 and parents_test read words as written (job screens show some uppercase). All suites pass.
- Check 1: new reference of 2.26 shot first (the 2.24 shots were gone). Home screens match 2.26; every job screen matches the S1.46 version 4 mock-up shots at all sizes and both themes (MacBook dark re-shot once for text smoothing). Shots in this session's scratchpad (ref226, new, new2, mock/shots).
- Check 2: Claude in Chrome on the local test page: every job screen and Organiser section has the new look, navy header, no sideways scroll, no button under 48 px, Marshal Go 104 x 260 px, no console errors, all files 200. Screenshots in Chrome timed out (extension problem), so the look was compared from check 1 shots.
- Check 3: PASS, no new defects against the mock-up. Notes: Announcer "In the water now" label is low contrast in light theme (in the approved design, question 90); disabled "Waiting for the next result" button and the dark 4th place circle are faint (as drawn); Recorder "Fix" button clipped on MacBook, phone results table POINTS column scrolls, Recorder DNS/DQ/No time about 47 px: all already in 2.26.

### 2.47 Swim Opt 2.20: slip reader settles a misread race number (10 November 2026; on staging and main the same day, c04d3ae)

Decision 170. js/slip-reader.js only; no screen change; APP_VERSION 2.20.
- readSlipPhoto still reads the photo twice (grey, black and white). New: when the two readings give different race numbers (or only one finds it), slipRaceClose reads the LANE MODE line again close up, digits and "/" only: from each reading's prepared picture (2 and 3 times larger, the surer counts once) and from the original photo (grey, and black and white set for that piece). slipRaceText drops a "7" straight after the "/" (the printer's "/ " often reads as "/7"). slipRaceVote accepts a number only when a close-up at the usual confidence (70) agrees with one of the two readings, it has two readings, and no other number has two. When both readings agree but are not sure, the photo is still refused, as before.
- Jordan's sample now reads as race 1 with all 8 times right (some lanes yellow for the Recorder because one reading differed; their times are right).
- Tests: new tests/slip220.py (the sample, 8 harder copies, a race 3 copy and check 3's race 10 blurred copy): the sample, both tilted, dim and shadowed copies read race 1, the race 3 copy reads 3; the blurred, smaller and heavy JPEG copies and the race 10 copy are refused (asked again); none wrong. All other tests pass.
- Check 1: 44 Organiser shots differ, MacBook and iPad landscape only, all in the header strip (badge v2.20). Reference shots for the next build: scratchpad of session ec55a5e7 (shots220).
- Check 2: Claude in Chrome on the live staging page: the real reader reads the sample as race 1 with all times right, no console errors. Nothing saved (staging has a Race 1 of Jordan's, left as it was).
- Check 3: run 1 FAIL (a blurred, tilted race 10 slip accepted as 19, where 2.19 refused it). Fixed by running the close-up only when the readings disagree. Run 2 PASS: 340 test reads of 20 race numbers, 2.20 adds no wrong race; 16 reads settled by the close-up, all right; about 180 ms more on a laptop when it runs.

### 2.46 Swim Opt 2.19: parents page names, show before final and Organiser section 9 (10 November 2026; on staging and main the same day, bf08a26; SQL run on staging)

Design S1.45 (https://claude.ai/artifact/2yzUeX8uMwzpZtsdcfPUvS), decisions 165 to 169.
- Carnival Organiser, new section 9 Parents page (js/ui5.js): on/off switch (off to start), the link with Copy link, six ticks (House points, Points by age group, Event results, Find a swimmer, Age champions, Records broken; all ticked to start), names choice No names (default) or First initial and surname (J Smith), "show results before an event is final" tick, consent warning. Status in the section list: Off, On, no names, or On, names shown. Text changed from the mock-up after check 3: "Then the page shows only what is ticked below" and "Never sent to parents: PINs, device names, slip photos, dates of birth and student ids" (each lane's slip time is sent, so the page can show "Slip differs").
- supabase/03-parent-results.sql (safe to run again; replaces 2.8 and 2.18's version): names leave the server only when parentsNames is "short" (first initial and full surname; record holders the same); otherwise "Swimmer" and "A swimmer". Unless parentsProv is true, times and places of every heat of an event that still has a heat not in are held back (the rule is never stricter than the app's own, so a finished event always shows; held heats say whether they are in, for the "1 of 2 heats in" count). Values read like the app (private.jnum, private.jtrue), so one odd record cannot break the answer. Row-level security on private.parent_secret. Unknown ids hashed, empty lanes left out.
- parents/parents.js: names off shows Swimmer and A swimmer, no Find tab; Find searches by surname; tabs and home cards follow the ticks; a saved link to a hidden screen goes to Home; Provisional events with a yellow note when the tick is on; test mode (?mode=local) builds the same answer from this browser's test data.
- APP_VERSION 2.19, index.html comment.
- Tests: tests/sql_test.py 31 parent checks (all pass); new tests/parents_test.py, 31 checks (all pass); tests/supabase_live.py has a new parents block (run after the SQL is on staging). Engine, ages, HY3, flow, flow27, flow216, flow218 all pass.
- Check 1: 91 shots differ, all Organiser screens: the new "9. Parents page" item makes the section list 72 px longer (20 px on iPad landscape, where jobmenu, lock, points, students and new-carnival-records now scroll a little), and the badge reads v2.19. Nothing else moved (checked by shifting each shot). Reference shots for the next build: scratchpad of session ec55a5e7 (shots219).
- Check 2: Claude in Chrome on the MacBook size: section 9, switch, names choice, parents page names off and on, held-back results; no console errors; network only the page's own files and Google Fonts. Chrome screenshots still time out (hidden window), so the page was read by script; phone and iPad sizes come from Playwright and check 3.
- Check 3: run 1 FAIL (panel said slip readings are never sent; "only what is ticked" wording; odd values like gen 1.0 could break the answer; a heat with no race number or a missing sex could hold an event back; test mode differed from the server; old comment). All fixed. Run 2 PASS.
- Notes from check 3, not fixed: each swimmer keeps one code all day, so in a small age group someone could follow a code from event to event (by design; for the privacy summary); the Records section status says "1 records" (older wording bug); the clear (x) in the Find box is the phone's own search box (as in 2.8).
- Privacy summary (https://claude.ai/artifact/W4ZLx85ckd3h6Y584Yueox): four suggestions laid for Jordan: the Students and parents row (two), a new section "The results page for parents (swimming)" (names off by default, what is and is not sent, results wait until final, Google Fonts, not listed by search engines), and a new risk row (a name on the public page). Not accepted yet. The summary still says the carnival is "around 10 February 2027"; the date is 3 February (decision 130).

### 2.45 Parents page like athletics: comparison (10 November 2026, nothing built)

Jordan asked for a parents results page like the athletics one (Aths Opt 1.7, read only, ATHS 2027- App/ccas-athletics). Swimming already has one (2.34). Compared piece by piece:
- Already done in 2.8: public page /parents/ with no PIN or sign-in; parent_results(have) callable by anon, {"off": true} unless config/main parents is true; swimmers as p plus 10 letters of a salted hash (private.parent_secret); only swimmers in a heat; an id the roster does not know is hashed too (codes come from the heats, relay teams keep their house names); record holders shortened; config sent as an allow list (safer than athletics, which sends the config minus some keys); no PINs, devices, slip readings or photos (swimming has no chief official name); version from count and latest updated_at of each table, tiny {v, same} answer; server clock (2.11); same look, light and dark, phone first; last results kept offline; same engine as the app (js/core.js).
- Missing: (a) names choice parentsNames none or short, default none (2.8 always sends first name and initial); (b) unfinished results are held back on the page only: their times leave the server (decision 149); (c) parentsProv tick; (d) Organiser section with the on/off switch, names choice, show before final tick, copy link and tick boxes (parentsShow); tabs follow the ticks; (e) test mode (?mode=local) for the page, so tests and check 1 run without Supabase; (f) tests: a parents Playwright test, more sql_test checks (names off, held back, unknown id), a supabase_live check; (g) small hardening from athletics: row-level security on private.parent_secret, a guard when a heat has no lanes object.
- Swimming differences: Times checked is optional here (143), so "checked" cannot be the rule; Final (every heat in) is. The Organiser has 8 sections, so Parents page is section 9. The ticks map to swimming's screens: House points (Home and Houses), Points by age group (Houses table), Event results (Events, Latest results), Find a swimmer, Age champions, Records broken.
- Plan: Swim Opt 2.19, design S1.45 (Organiser section 9, and the parent page with names off, provisional marks and tabs that follow the ticks), one new supabase/03-parent-results.sql (also covers next step 30). Waiting on questions 79 to 82 and the S1.45 OK.

### 2.44 Swim Opt 2.18: Primary or Secondary carnival and age switches (9 November 2026, local staging, not pushed)

Design S1.44 (decision 164), rules 160 to 163. No SQL table change; supabase/03-parent-results.sql now also sends level and agesOff to the parent page (run it again on the staging project before the parent page is used for a primary carnival).
- js/core.js: LEVELS (secondary 13 to 18, bands J, I, S; primary 8 to 12, bands PJ Junior 8 to 10, PS Senior 11 and 12). Config keeps level ("primary" or secondary when not set) and agesOff per level. applyAges(cfg) points GROUPS.age, GROUPS.band, BAND_AGES and BAND_OF at the carnival's ages (in place, so every screen follows) and makes the medley relay Junior and Senior for primary. typeOn() leaves out the 200 m freestyle at primary. A student's g is their age kept in the carnival's range; ageGrp(g) gives the group they swim in (an age turned off swims with the youngest age on if younger, else the next age up). grpName: youngest age on "& under", oldest "+". parseStudents takes the level. HY3 age ranges follow the ages on (youngest 0, oldest 109; Junior 0 to 10, Senior 11 to 109).
- Carnival Organiser, Program: the Carnival choice, Age groups table and switches as drawn; 200 m freestyle row greyed "Not swum at primary"; choice and switches are fixed once the first race is sent. Toasts: "Primary carnival saved" (plus "Import the student list again." if students are loaded), "Ages saved", "Keep at least one age on." Points text: primary age champions count the 5 age races. Students table and preview, Marshal age buttons ("& under", "and over"), Marshal lists, Announcer program, results and parent page labels follow the ages. Test students for primary: the same 620 made-up names with ages 8 to 12.
- Tests: tests/ages.test.js (29 checks) new; engine 75 and HY3 29 still pass; the secondary HY3 test file is unchanged. tests/flow218.py (28 checks) PASSED; flow, flow27 and flow216 PASSED; sql_test passed.
- Check 1: against the 2.17 shots, only org-program (8 images, the approved change) differs, after re-running the MacBook light set once (text smoothing). PASSED.
- Check 2: Claude in Chrome, MacBook size, test mode: Primary chosen, 620 primary test students, Marshal ages 8 & under to 12 and over, no 200 m, relays Junior and Senior, two races sent, Place Judge, Recorder (the odd-time box came up for a 1:35.50 relay, as it should), Announcer read out "50 m freestyle, Girls 8 & under"; choice and switches fixed after race 1. No console errors; every file 200. Screenshots still time out in Chrome (window hidden), so the look comes from checks 1 and 3. PASSED.
- Check 3 (a separate agent, both themes, all four sizes, primary shot by the reviewer): run 1 FAILED: the Races table said "Junior, Senior" (the mock-up says "Junior (8 to 10), Senior (11 and 12)"); a list loaded for the other carnival only got a toast; after the first race the fixed choice and switches looked the same and the note still said "Choose..."; the Houses note and the parent champion note still named the 200 m at primary. All fixed: relay labels as drawn; a yellow note in Program and Students "The student list was loaded for a ... carnival. Import the student list again." and an amber Students status "Import the list again"; after the first race the choice and age switches dim (CSS rule for these two controls only) and the note reads "Races have been sent, so the carnival and ages are fixed."; the 200 m words dropped at primary; primary test students spread the 18s over 8 to 12. Run 2 FAILED on a side effect (the dimming rule also faded the greyed 200 m switch); rule narrowed. Run 3 PASSED. Final check 1 on the finished code: only org-program differs (8). All tests passed again.
- Left as drawn (for Jordan): "Not swum at primary" is grey on a greyed row (contrast about 2.4 to 1 in light, 3 to 1 in dark), as in the approved mock-up. With only one age on, group lists say "17+" while the panel says "17 and over". A middle age turned off (say 15) swims in the next age up (16) with no label to say so.
- Note for Jordan: the odd-time limits (section 5) are set for secondary swimmers. A primary carnival will see more "slower than" checks; the organiser can change them in section 5.

### 2.43 Swim Opt 2.17: any place taken off clears "fewer places confirmed" (9 November 2026; on staging and main the same day, 4c260d8)

- Decision 159 (question 73). js/ui2.js saveFinish: when the new order has fewer places than the saved one (Undo last, tapping a placed lane, Start again), ok is cleared, so the race is not done until the judge presses Next race and confirms again. Adding a place keeps ok. Undo of a place added after confirming also asks again (stricter, but safe). The multitimer writes its own finish doc and is not affected. APP_VERSION "2.17"; index.html comment Swim Opt 2.17. No SQL change, no look change apart from v2.17 in the Organiser badge.
- tests/flow216.py now 17 checks (2.16 and 2.17), all pass. Engine (75), flow and flow27 pass.
- Check 1: against the 2.16 shots: 0 of 376 changed. PASSED.
- Check 2: Claude in Chrome, test mode, one tab (Organiser PIN): confirm 2 of 4, done; Undo, not done, the Confirm places box shows again; confirm, done; tap lane 2 off, not done; confirm, done; add lane 3, still done; Start again, not done. No console messages; all app files 200. Chrome still would not take screenshots, so the look came from the Playwright shots. PASSED.
- Check 3: fresh-eyes agent: PASS. Covered re-swims (an old gen doc is ignored), pre-2.7 docs (the seq path clears ok), two devices (last write wins, as before), the multitimer. Its one untested case (Undo of an added place) was then added to the test.

### 2.42 Swim Opt 2.16: Place Judge Start again clears "fewer places confirmed" (9 November 2026; on staging and main the same day, f92443d)

- Decision 158 (next step 23). js/ui5.js jresetok: Start again now saves the empty order with ok:false. Before, the "fewer places confirmed" flag (ok) was carried over, so after Start again a race could count as done with no places (2.38 note). Undo last still puts the places back but not the flag: the judge presses Next race and confirms fewer places again. A full top 4 never needs the flag. APP_VERSION "2.16"; index.html comment Swim Opt 2.16. No SQL change, no look change apart from v2.16 in the Organiser badge.
- New test tests/flow216.py (test mode, 10 checks): confirm 2 of 4, done; Start again, not done and ok cleared; Undo, places back, not done; confirm again, done; Start again then all 4 places, done. All pass. Engine, flow and flow27 pass.
- Check 1: against the 2.15 shots: the MacBook dark set was over by 0.10% to 0.47% on 28 screens (text smoothing); that set re-shot: 0 of 376 changed. PASSED.
- Check 2: Claude in Chrome, test mode, the same steps by hand on one tab (Organiser PIN): Start again leaves race 1 not done with ok false; Undo brings back 2 places, not done; confirm again, done. No console messages; all app files 200. Chrome still would not take screenshots (window hidden), so the look came from the Playwright shots. PASSED.
- Check 3: fresh-eyes agent: PASS. Supabase has no trigger that keeps ok; the parent page, Recorder and Announcer use the same core.js rule. Also better for multitimer races (Start again now clears the multitimer's ok too). Not covered: a 2.15 doc already saved with ok and no places stays done (staging was cleared, so none exist); a Supabase live run. Raised question 73.

### 2.41 Swim Opt 2.15: version in the Carnival Organiser badge (9 November 2026; on staging and main the same day, 44e9f10)

- Decision 157. js/ui1.js: new APP_VERSION constant ("2.15"); the header's yellow job badge adds <small class="ver">v2.15</small> on the Carnival Organiser job only. css/styles.css: .jobbadge .ver (0.78em, weight 600, opacity 0.8, 10 px gap); hidden below 900 px wide. index.html comment now Swim Opt 2.15. No SQL change.
- Bump APP_VERSION in js/ui1.js with every release from now on.
- Why the 900 px rule: at 820 px (iPad portrait) the wider badge pushed "Swimming Carnival 2027" onto two lines and the header grew 20 px. Hidden there, the iPad portrait header matches 2.14 exactly. At in-between widths no carnival device uses (980 to 1080 and 1220 to 1240 px) the header wraps a little sooner than before; never a sideways scroll.
- Tests: engine passes.
- Check 1: against the 2.14 shots: 46 of 376 differ, all org-* screens on MacBook and iPad landscape, every changed pixel inside the header's top band (badge and the title beside it). iPad portrait, phone and all other jobs unchanged. Expected. PASSED.
- Check 2: Claude in Chrome, test mode, Organiser 9999: badge reads "CARNIVAL ORGANISER v2.15"; Marshal, Place Judge, Time Slips, Recorder and Announcer badges unchanged; dark theme colours the same; no console errors; all app requests 200 or 304; Supabase not loaded in test mode. Chrome would not take screenshots (window hidden), so the look was checked from the Playwright shots. PASSED.
- Check 3: fresh-eyes agent: PASS. Version readable and clearly secondary; header keeps its rows and height; contrast 5.37:1 (needs 4.5); phone unchanged; no em dashes or emojis. Note: on iPad landscape the subtitle now breaks after "2027 ·" instead of before "ONLY" (still two lines, same height).

### 2.40 Swim Opt 2.14: photo slip Replace box wording (9 November 2026; on staging and main the same day)

- Decision 156. js/ui3.js MODALS.replaceSlip: after "This photo will replace its times." the box adds "Typed times and DNS, DQ or No time are kept for the Recorder to check." Same sentence as the multitimer box (155). index.html comment now Swim Opt 2.14. No SQL change.
- Tests: engine, flow and multitimer.py pass.
- Check 1: against 2.13: the first run showed 33 screens of the iPad landscape dark set over by 0.11% to 0.60% (text smoothing); that set re-shot: 0 of 376 changed. PASSED.
- Check 2: Claude in Chrome, test mode: the box shows the new sentence; buttons 48 px or more; no sideways scroll; dark colours correct; Back closes it. No console messages, all requests 200. PASSED.
- Check 3: PASSED. Box in light and dark at all four sizes, against the 2.13 wording and the multitimer box: only the first paragraph is longer (two lines more on the phone, one on larger sizes); buttons 48 px; no sideways scroll; contrast 6:1 or better. The sentence matches what the code does (lateSlip, and the server merge for queued photos). Notes, not failures: "typed times" means only times the Recorder typed (an accepted photo lane is still replaced, decision 136); "kept for the Recorder to check" only raises Slip differs when the new time is different; a lane the new photo has no time for keeps its old photo time.

### 2.39 Swim Opt 2.13: Replace box wording (8 November 2026; on staging and main 9 November 2026)

- Decision 155. js/ui3.js MODALS.mtReplace: after "These multitimer times and places will replace them." the box adds "Typed times and DNS, DQ or No time are kept for the Recorder to check." Only the multitimer box; the photo slip box got the same sentence in 2.14 (decision 156).
- Tests: multitimer.py checks the text, no sideways scroll on the phone and 48 px buttons; engine, flow and flow27 pass.
- Check 1: against 2.12: 0 of 376 changed (the standard screens never open this box). PASSED.
- Check 2 (9 November 2026): Claude in Chrome, test mode, fresh copies of every file. The Replace box shows the new sentence, with and without Place Judge places; both buttons 48 px or more; no sideways scroll; dark theme colours correct; Back closes it. No console messages, all requests 200, test mode never loaded Supabase. Chrome still cannot hold phone or iPad widths (problem 18), so those sizes were covered by check 3 and tests/multitimer.py. PASSED.
- Check 3: PASSED. Box checked in light and dark at all four sizes: fits the phone (16 to 374 px), buttons 48 px tall, wording matches what 2.11 and 2.12 do.

### 2.38 Swim Opt 2.12: multitimer places skip DNS, DQ and No time (8 November 2026, staging)

- Decision 154. js/ui3.js mtSend: the finish doc now carries the whole tap order (taps), the number of places (n) and multi:true; its stored places leave out lanes the Recorder marked DNS, DQ or No time.
- js/core.js compute: for a multitimer finish doc the places are worked out each time from taps, leaving out lanes marked DNS, DQ or No time and lanes the Marshal has emptied, first n. So Use slip on a DNS lane gives the swimmer back their place and their own time; a DNS marked after the send takes the place away. The parent page uses the same core.js.
- js/ui2.js judgeFin: the Place Judge sees those live places on a multitimer race; a judge change then saves the judge's own places, which take over from the multitimer's (after that, a later DNS or Use slip no longer moves places).
- supabase/01-setup.sql: new trigger private.multi_places on finish (Time Slips phone only) keeps the stored places right for a late send. supabase/03-parent-results.sql: also passes multi, taps (lane numbers only) and n to the parent page.
- Tests: sql_test.py (3 new), multitimer.py (5 new: places skip the DNS lane on the phone and the Recorder, Use slip gives back the place and own time, the Place Judge sees the live places); engine, flow and flow27 pass.
- Check 1: against 2.11 shot the same way: 0 of 376 changed. PASSED.
- Check 2: Claude in Chrome, test mode: re-swim, DNS and DQ marked, multitimer send (places skip both), Use slip (place back, own time, nothing pink), DNS on and off, Place Judge screen and Undo last. No console errors. Chrome kept an old core.js in its cache at first; refreshed (the GitHub Pages links stamp file versions, so this cannot happen there). PASSED.
- Check 3: run 1 found Use slip gave wrong times (fixed by working places out live); run 2 found the Place Judge screen still used the stored places (fixed); run 3 PASSED, phone both themes, no sideways scroll, nothing under 48 px.
- Note from check 3, not fixed (already so before 2.11): a judge save keeps the "fewer places confirmed" flag (ok), so after Start again a race can count as done with no places. Worth a small fix later.

### 2.37 Swim Opt 2.11: late multitimer sends merge, server clock, old re-swim sends ignored (8 November 2026, staging)

- js/ui3.js mtSend: multitimer times go through lateSlip (as photo slips, decision 136), on the phone and again on the server. A lane the Recorder typed, or marked DNS, DQ or No time, keeps its value; the multitimer time sits beside it and the Recorder sees "Slip differs" (Use slip or Keep typed). Places from the multitimer still replace the Place Judge's (decision 121).
- js/core.js lateSlip: a send with an older gen (from before a re-swim) is ignored.
- supabase/01-setup.sql: times_slip_merge also handles src "multi" and ignores an older gen; new trigger private.slips_keep_newer on finish and slips (Time Slips phone only, older gen ignored); new trigger private.touch on every document table sets updated_at to the server clock. Safe to run again.
- Tests: sql_test.py (8 new checks, all pass), engine.test.js (1 new, 0 failures), multitimer.py (new resend check; passed 3 runs in a row), flow.py and flow27.py pass.
- Check 1: baseline-mac/ is the untouched 1.5, so it was run against Swim Opt 2.10 shot the same way: 0 of 376 screens changed (the 8 dead heat screens per set were removed in 2.6). PASSED.
- Check 2: Claude in Chrome on test mode: Organiser, Marshal (100 m race), Recorder (DNS and a typed time), Time Slips multitimer send with the Replace box, Recorder Slip differs and Keep typed, then a re-swim and a new multitimer send. No console errors, all requests 200, test mode never loaded Supabase. Chrome would not resize its window below 1470 px and screenshots time out (problem 18), so phone and iPad sizes were covered by the Playwright runs. PASSED.
- Check 3: fresh-eyes reviewer, two runs. Look: 0 pixels changed; phone screens no sideways scroll, no tap target under 48 px, contrast fine in both themes. First run found a late send from before a re-swim could replace the re-swim's results (fixed) and a flaky test (fixed). PASSED on the second run.
- Notes from check 3, not fixed: (a) a lane missing from a new send keeps its earlier time (the photo path already did this); (b) a parent page poll could miss a change for a moment when two saves overlap; it catches up on the next save; (c) if the Recorder re-swims a race while offline and the Organiser clears practice data before that queue sends, the new race's slips could be ignored (very unlikely); (d) questions 70 and 71.

### 2.36 Swim Opt 2.10: Marshal name list, down for lanes 1 to 4, up for 5 to 8 (4 November 2026, staging)

- js/ui5.js fitPicklist, css .picklist.up. The top half of the pool opens down, the bottom half up, on every device. Change an earlier race does the same. The Recorder's Add swimmer box is unchanged.
- An upward list stops below the bar with Next heat and New race, and keeps its height while typing so the find box stays put.
- Check 1: compared with 2.8, 376 screens, 4 differ, all Marshal on a phone. The reviewer proved them to be page scroll position and a test step, with no change to the look: re-shot at the same scroll, 0 pixels differ.
- Check 2: built-in browser at 1180 x 820, picks through lanes 1 to 6, Next heat clear, no console errors. Phone sizes were driven by Playwright. Claude in Chrome not used (decision 141).
- Check 3: run 1 FAIL (at 375 x 667 a scrolled page could leave an upward list with no names showing; the find box jumped on a short list). Both fixed. Run 2 PASS.
- Engine, flow and flow27 pass.
- Known limits: on an iPhone, lane 5's upward list shows just over 2 names before scrolling or typing, because the find box and buttons take 173 px of the 272 px free. Lanes 3 and 4 on a phone still open below the screen, and lane 4 on a landscape iPad ends about 11 px past it; the page scrolls to reach them. No real keyboard tried. If a list is open and the Marshal scrolls it under the header, the next screen update pulls the page back.

### 2.35 Swim Opt 2.9: the Marshal's name list (4 November 2026, UNDONE at Jordan's request, version d; kept as a record)

- Under 700 px wide: a full-screen panel for every lane, with Lane N, the race name, Close, the find box, + Not on the list and Clear lane, then the names. It is sized to the space above the keyboard.
- 700 px and wider: the list stays beside its lane. It opens upwards when there is more room above, is cut to fit the screen and the keyboard, and never covers the bar with Next heat and New race. Direction and height are held while typing, so the find box does not move.
- Change an earlier race gets the same list. The Recorder's Add swimmer box is unchanged.
- Phone only: after Next heat the "Race N (Heat H) sent to the starter" message shows as a toast, because the panel covers the green bar. The page now starts at the top after Go, so Back is no longer hidden under the header.
- Check 1: compared with 2.8 on the same script, 376 screens, 12 differ, all Marshal and all expected: iPad landscape confirm heat (list cut to fit) and five phone screens (panel, page starts at the top, toast). Each phone shot was checked by eye.
- Check 2: built-in browser at 390 x 844 and 1180 x 820 (Chrome cannot go below 500 px, decision 141): pick names, find, Close, Next heat, no console errors.
- Check 3: run 1 FAIL (list behind the iPad keyboard, list flipping while typing, a stale height after rotating, no sent message on a phone, Back under the header). All fixed. Run 2 PASS.
- Engine and flow27 pass. tests/flow.py passed 10 of 11 runs; one run stopped with an error that was not saved and did not come back.
- Known limits: keyboard tests used a simulated keyboard. At sizes that are not carnival devices (844 x 390, 700 x 500) the list on lane 2 can cover the bar; Close clears it. Three phone baseline shots catch the 3-second toast, so they depend on timing.
- Testing note: port 8103 has an old server from an earlier session serving Swim Opt 2.6. Use another port for a before-and-after comparison.

### 2.34 Swim Opt 2.8: results for parents (3 November 2026)

- Page: https://hammerpest.github.io/ccas-swimming-carnival/parents/ (staging copy at /staging/parents/). Files parents/index.html, parents.css, parents.js. It reuses js/core.js, so places, points, ties, records and champions match the app exactly. Same look as the app (navy, yellow, Red Hat, house colours, medals), light and dark, iPhone first, bottom tab bar.
- Screens: Home (house points with bars, records broken, age champions link, latest 5 Final events), Events (Girls or Boys, age, every event with Final / x of y heats in / To come), one event (every swimmer: place, heat, house, time, points, record line; DNS shows "Did not swim", DQ "Disqualified"), Find a swimmer (type a first name; their events, points, wins, age champion), Houses (totals, points by age group), Age champions, Records broken today.
- Rules: an event's names show only once every heat is in (Final). Age champions count Final events only. Names are first name and surname initial. House points are Provisional until all events are final.
- Server: supabase/03-parent-results.sql adds parent_results(), callable with no sign-in (so the 100 sign-ins an hour limit never applies). Returns nothing unless config/main has "parents": true. Swimmers go out as a fixed code (a salted hash of the id; ids hold the full name), only swimmers in a heat, surnames cut to the initial, record holders shortened, and only the fields results need (no PINs, devices, slip readings or photos). The page asks every minute with its version; an unchanged answer is tiny. A full answer is about 125 KB (about 16 KB compressed).
- Offline: the last results are kept on the phone and show with "Offline, saved results".
- Tests: tests/sql_test.py has 14 new parent checks (all pass). The page was tested at 390 x 844, 375 x 667 and 820 x 1180, light and dark, fed by the real SQL run on a copy of the made-up staging day: no sideways scroll, nothing under 48 px, no console errors. The app itself did not change.
- Check 3: run 1 FAIL (full names inside student ids, the Recorder's device id, full record-holder names, unescaped text, 44 px Back link, champions counting unfinished events, the keyboard closing on update, ties shown 1 2 3, contrast of table headings). All fixed. Run 2 FAIL (swimmer numbers could shift during the day). Fixed with fixed codes. Then PASS.
- Not done: no switch on the Carnival Organiser screen to turn parent results on or off (needs Jordan's OK on the look); for now Claude sets it.

### 2.33 Swim Opt 2.7: the job review's must-fix list (3 November 2026, staging)

Built (all of next step 13, no design change; new controls use the approved buttons, links, boxes and chips):
- Rules (js/core.js):
  - 143: Times checked is optional. A heat is done when every filled lane has a time or a status (DNS, DQ, No time) and the places are in (the top 4 of the swimmers with a time, or fewer that the Place Judge confirmed with Confirm), or the Recorder checked it. A group is Final when every heat is done. A late slip that differs (A3) holds the heat until the Recorder picks.
  - 144: "No time" button on the Recorder (column now "DNS / DQ / No time"): no place, not on the HRIS list, 4th-and-below points for the swimmer and the house. Shows "No time" in Race overall, Results and the CSV.
  - 145: joint age champions have no runner up (Houses, newsletter, CSV).
  - 138: the HRIS Team List shows every swimmer tied for 1st or 2nd (one line each in the cell).
- A1: on the Recorder (and the Organiser using the Recorder screen), two links under Times checked:
  - "Cancel this race (not swum)", with a box. The race keeps its number but no longer counts; its swimmers can be marshalled again; the Place Judge, Time Slips and Next race skip it; "Bring this race back" undoes it.
  - "Re-swim this race", with a box. It clears the places, times and slip and keeps the race number (134).
  - Carnival Organiser, 1. Carnival details: "Set next race number", forward only (up to 50 ahead), to match the timing console.
- A2: a place change after Times checked sends the race back to To check. The Place Judge's phone saves the Times checked it saw, so no clocks are compared.
- A3 (136): a late slip never overwrites typed times or a status. The lane shows "Slip differs: 35.10" with Use slip and Keep typed. A checked race stays checked when the slip changes nothing. This is done on the phone and again on the server (new trigger in supabase/01-setup.sql), for photos that wait in the queue.
- A4: on the real site the Time Slips practice buttons show only for the organiser PIN. Test mode is unchanged.
- A5 app parts:
  - The photo queue waits until the phone has a job again (after a flat phone or a closed tab) before sending, so a slip is never dropped for that.
  - Queued photos are kept in IndexedDB, not localStorage.
  - "Waiting to send" and the amber strip show the real queue.
  - The green "Sent" flash shows only once the slip has gone; otherwise it shows the amber "Saved on this phone".
- A6:
  - Export CSV downloads a real file (local date in the name).
  - Carnival Organiser, 7. Export: "Download full backup" saves one .json file with the students, races, places, times, slips with photos, records and settings.
  - "Restore a backup" asks for the organiser PIN and puts it all back. Past years are not touched.
- A7 (140): Carnival Organiser, 8. Lock and new carnival, a new box "Clear practice data" under Start a new carnival. It asks for the organiser PIN first.
  - It clears every race with its places, times and slip photos, the swimmers added on the day, and the Not swum marks. The race number goes back to 1 and results are unlocked.
  - It keeps the students, settings, PINs, program, points, odd-time limits and records. Nothing is kept as a year, so the real 2027 is not blocked.
- A9: Carnival Organiser, 3. Program, "Groups not swum": mark a group with no heats sent as Not swum (Undo to take it off). It then counts as final. The HRIS Team List shows all 74 groups: "Spot open", and a "Not swum" or "Not started" chip for groups with no heats.
- A11: the Announcer's "already read" list belongs to the carnival (cleared by Clear practice data and Start a new carnival) and is cleared on Sign out.
- A12 (139): "In the water now" is the first race sent with no places and no times; "Waiting for the next race" when every sent race has results.
- A13: Undo last puts back a removed place, or all the places after Start again; Start again asks first.
- B1: a relief device or a reload opens where the job is up to:
  - Place Judge: the race after the last one with places.
  - Time Slips: the race after the last one with a slip.
  - Recorder: the first race not done (a missing time, a yellow time or Slip differs), else the latest.
- B2: the Marshal's unsent lanes are kept on the iPad (this tab) and come back after a reload.
- Server (supabase/01-setup.sql, safe to run again):
  - The Recorder may also cancel and re-swim a race (still only lanes otherwise).
  - New trigger: a late slip photo keeps the Recorder's typed lanes.
  - JORDAN MUST RUN IT on the staging project before the Recorder can cancel or re-swim there, and before main gets 2.7.

Tests:
- Engine: 25 new checks, 74 pass.
- Server rules: 8 new checks, 63 pass.
- New tests/flow27.py walks every item above: all checks pass, no console errors.
- flow.py and baseline_shots.py now take the Recorder to Race 1 on purpose (B1). Flow PASSED. HY3 tests pass.

Checks:
- Check 1 against Swim Opt 2.6 shots made with the same script on this Mac: 140 of 376 screens changed, all expected. The changes are the Recorder links and No time column, the Organiser boxes, the HRIS list of 74 groups, and "In the water now".
  - Two differ by timing only: a toast and a 13 px scroll offset.
  - The iPad portrait dark set failed as a whole by text smoothing; re-shot, then clean.
  - One fix made during check 1: the Multitimer button no longer hides while a slip sends, so the Time Slips screen scrolls as before. PASSED.
- Check 2:
  - Claude in Chrome at MacBook width: the full carnival flow, Marshal reload (B2), Undo and Start again, a slip, No time, Cancel and Bring back, the Announcer, the 74-group HRIS list, Set next race number, Not swum and Clear practice data. No console errors.
  - Chrome served an old cached ui3.js at first; it was refreshed (on GitHub Pages the files are version-stamped).
  - Chrome would not hold iPad or phone widths, and its screenshots timed out (problem 18). The built-in browser did 390 x 844 (light and dark), 820 x 1180 and 1180 x 820: no sideways scroll on any job. PASSED.
- Check 3 (fresh-eyes agent): PASSED with 2 should-fix items, both fixed:
  - The restore box and file names used UTC; now local time.
  - A race with Slip differs counted as done; now it waits for the Recorder.
  - Notes: the Recorder's lane table is a little wider (it already scrolled inside its box on a phone or iPad in 2.6); new tap targets are all 48 px or more; contrast fine; writing rules met.
- Committed on staging (c1d222a) and pushed to staging 3 November 2026. Not on main yet.

### 2.32 Swim Opt 2.6: phone Place Judge and Announcer, no Dead heat (3 November 2026, staging)

- Phone (window under 700 px wide; not the past-year view): the slim banner from S1.41 (signal dot and Job pill) and a bar fixed to the bottom of the screen (141).
  - Place Judge: Undo last and Next race in the bar. Go to race, Back to latest and Start again under the lanes. Lanes 48 px, place spots 48 px; "Heat 1 · Earlier race" shortened on phones. All 8 lanes fit above the bar at 390 x 664 (a real iPhone Safari height).
  - Announcer: Earlier result and Next result in the bar. Full results and Houses move from the banner to just under the result. Race badges sit under the group name. The top 3 fit above the bar at 390 x 664.
  - Turning the phone sideways (wider than 700 px) gives the normal layout.
- Dead heat button, its box and its state removed from the Place Judge on every device (137).
- Results (core.js): equal times in one heat follow the Place Judge's order; equal times across heats stay a tie with shared points (137, 138). Equal times in one heat that the judge did not place (5th and below) stay a tie (question 66). Old saved dead-heat taps still give a shared place.
- Tests: 4 new engine checks (49 pass); baseline_shots.py and flow.py no longer press Dead heat (shots judge-race2-placed and recorder-race2 replace the dead-heat shots); HY3 tests 29 pass; flow PASSED.
- Check 1: against 2.5 part 1 shot with the same script: 18 of 384 changed, all expected (judge-race1-placed and judge-race2-placed on every device, announcer phone). PASSED.
- Check 2: built-in browser at 375 x 812 in both themes, and Claude in Chrome at 500 to 606 px wide plus desktop width (141). No console errors. PASSED.
- Check 3: run 1 FAILED (at 390 x 664 lanes 7 and 8 behind the bar; toast 1 px over the Announcer bar). Fixed. Run 2 PASSED.
- Committed 3742c9e and pushed to staging 3 November 2026. Main still on 2.4.

### 2.31 Job review (3 November 2026)

Eight reviewers each played one job for a whole carnival day in test mode on 2.4: Organiser, Recorder and Results on a MacBook; Marshal on an iPad; Place Judge, Time Slips and Announcer on an iPhone; and one across the whole day. Full reports: side-session notes folder, job-review/ (COMBINED.md and one file per job). LOOK means the fix changes the approved look and needs Jordan's OK.

Must fix before the carnival:
- A1. Race numbers can drift from the Swiss Timing slips (a heat sent in error, a console restart). A sent heat cannot be removed: an emptied heat stays "Waiting for slip" and its group never goes Final. Fix: "Cancel this race (not swum)" for the Recorder and Organiser (135), "Set next race number" for the Organiser, a "Re-swim this race" step that keeps the number (134).
- A2. A place change after Times checked leaves the race Checked and Final. Fix: send it back to "To check" (like 113).
- A3. A late slip replaces the Recorder's typed times and clears Times checked. Fix: 136.
- A4. The Time Slips practice buttons show on the real site and make up times. Fix: organiser only, or hidden on the real site.
- A5. No signal stops the day: the Marshal cannot send, the page cannot load offline, queued photos can be lost after a flat phone, and "Sent" shows when nothing was sent. Fix: test the signal (135), an offline copy of the page, a safer photo queue, a true "Waiting to send".
- A6. Export CSV only copies to the clipboard on GitHub Pages; it is the only backup. Fix: a real file download, a full backup file and a restore.
- A7. A practice run cannot be cleared without using up 2027. Fix: "Clear practice data" (140).
- A8. DONE in 2.6 (137): equal times in one heat follow the judge.
- A9. HRIS Team List: a 3-way tie for 2nd shows only two; a group nobody swam is missing; a group with no swimmers never goes Final. Fix: list every tied swimmer (138), show all 74 groups, let the organiser mark a group "Not swum".
- A10. DONE in 2.6: Announcer phone layout.
- A11. The Announcer phone's "already read" list is never cleared (not tied to the carnival). Fix: clear it with the carnival and on Sign out.
- A12. "In the water now" shows the last race sent, which runs ahead of the pool (139). Fix: show the first sent heat with no places or times.
- A13. Place Judge on iPhone: layout DONE in 2.6. Still to fix: Undo cannot undo a removed place; Start again needs a confirm.
- A14. Times checked works with no places from the judge; big swaps (8 seconds, even a NEW RECORD) are never questioned. Fix: warn "No places yet"; mark big swaps yellow (question 63).
- A15. Multitimer false start: four taps to reset; a missed gun cannot be fixed. Fix: "Reset clock" while running; "Started late: add seconds". LOOK.
- A16. Devices stay signed in for good. Now NICE (140): an Organiser "Sign out every device".
- A17. Nothing prints (program, lane cards, results for the presentation). LOOK.

Should fix: B1 a relief person or a reload opens on Race 1 (Place Judge, Recorder, Time Slips); B2 the Marshal's half-filled heat is lost on reload; B3 Marshal list keeps swum names and does not show which groups are sent (LOOK for the tick); B4 "+ Not on the list" makes duplicates; B5 re-importing students with a fixed spelling breaks marshalled swimmers; B6 no Organiser "where every job is up to" panel (LOOK), no confirm on Delete record, no warning about test PINs; B7 Place Judge cannot mark a no-show or flag a DQ; B8 Recorder has no count of races left to check; B9 "Records broken today" shows unchecked times; B10 Announcer says Online with no signal, sleeps, and a corrected result has no mark; B11 Time Slips: a lane with no time flashes green, a missed multitimer split shifts later times, an unreadable photo is thrown away; B12 tied house totals rank 1 and 2, newsletter edits are lost on reload, no swimmer search; B13 export the records list as a file each year (free Supabase pauses); B14 on an iPhone the Recorder's job menu runs off the left edge.

Nice to have: names cut short on the phone Place Judge; dark-theme place circles hard to see; Announcer program chips cut off on phones; program breaks and running-late times; newsletter counts DNS as swum; CSV status and Final column; "Results locked" line on Results; house names on the points table; typing a time clears a DQ quietly; relay lane says "swimmer"; a turned-off event's points still count; a display view for a big screen; age champions in presentation order.

To plan (not app changes): test signal on the Mingara pool deck with the school's own internet and Mingara's wifi (134); power for the iPad and MacBook; phones on Auto-Lock Never, Do Not Disturb, light theme, power banks, waterproof pouches; a paper fallback (printed program, lane cards, keep the slips); someone keeps the Swiss Timing console and the app's race number in step; a one-page card and a 10-minute practice per job; a backup person with the organiser PIN; a second person calls the finish order for the multitimer; who walks a paper slip to the Recorder; end of day: lock, back up, sign out.

### 2.30 Swim Opt 2.5 part 1: HY3 writer (2 November 2026, staging, no screen change)

- js/core.js: hy3File(R, cfg, dobOf) writes the HRIS Team List as a Merge Advancer Entries HY3 to the 2.29 column map: A1, B1, B2, then for each race in program order and each top-2 row, C1 (house as team) and D1 plus E1 for a swimmer, or F1 for a relay (no relay swimmer lines). Repeats C1 and D1 for each entry, as the sample does. Windows line ends, plain ASCII (accents removed, curly quotes made straight).
- Numbers (132): swimmer number 10101 up, the two D1 numbers n and n-1 (n from 101). Event numbers are the app's program order (1 to 74). Course L for a 50 m pool, S for 25 m.
- Age ranges: 13 and under 0–13, 14 to 17 single ages, 18 and over 18–109, Junior 0–14, Intermediate 15–16, Senior 17–109, Open 0–109 (109 is Meet Manager's "and over", to be confirmed by the import test). Strokes: A free, B back, C breast, D fly, E medley. Relays: 50 m legs.
- DOB from dobOf(id) at export, never stored. Swimmers with no house or no clear DOB are left out and listed (missing); races not final are listed (provisional). The export screen must show both (not built yet).
- tools/make_test_hy3.js: a made-up carnival with the 620 test students (140 races, top 2 in all 74), made-up DOBs to fit each age group. Test file: SWIM 2027- App/CCAS test HRIS 2027.hy3 (and .zip), 431 lines, 148 entries, 123 swimmers.
- tests/hy3.test.js: 29 checks (checksum on real Meet Manager lines with no student details, every line type column by column from made-up values, ties, unfinished race, unknown swimmer, bad DOB, names, 25 m pool, the full file). Engine and flow PASSED.
- Check 1: against Swim Opt 2.4 shots (baseline-mac is the untouched 1.5, so 368 screens differ there since 2.1's approved changes): 0 of 384 changed after re-running the iPad landscape dark set (text smoothing). PASSED.
- Check 2: not run; no screen changed. To run when the export screen is built.
- Check 3: run 1 FAILED (sample lines copied into the test; unfinished races, unknown swimmers and bad DOBs not reported; curly apostrophes dropped; test gaps). All fixed. Run 2 PASSED.
- To find out from Jordan's Meet Manager import: whether the repeated D1 lines, the app's event numbers (1 to 74) and the age ranges (0–14, 18–109) are accepted.
- Still to build (part 2, needs design S1.42 and Jordan's OK): the Export section's Meet Manager panel (load the student list with DOB, show missing and not final, write the file, rename the button from Write RE1 file).

### 2.29 HY3 sample (2 November 2026, screenshots only)

Jordan's sample: "Merge Advancer Entries" made by Meet Manager MM5 7.0Gb on 27 October 2026 from the CCAS Primary Swimming Carnival 2026 (12 February 2026, "PLC Location"). 313 lines. Excel collapsed the spaces, so exact column positions are not known yet. What it shows:
- A1 (file header): type 08, "Merge Advancer Entries", Hy-Tek, Ltd, MM5 7.0Gb, date and time made, school name.
- B1 (meet): carnival name, pool, start date, end date, age-up date 12312026 (31 December, same as the app's ageDate). B2: meet codes (040101L1) and course L.
- C1 (team): the houses are the teams: BRA Bradman, JAC Jackson, NEW Newcombe. A C1 line comes before every swimmer and every relay.
- D1 (swimmer): sex, swimmer number (5 digits), last and first names (shown as LastName and 1stNAME in the sample), two numbers that differ by one, DOB (MMDDYYYY), age, then N.
- E1 (individual entry): sex, swimmer ID, first 5 letters of the last name, sex and group (FG girls, MB boys), distance and stroke (100A = 100 m freestyle), age range (0 8 = 8 and under, 9 9 = 9 years), event number, seed time in seconds with course (e.g. 75.12L), the same time again, and the carnival place (1 or 2).
- F1 (relay entry): house code, relay letter A, group, 50A (50 m legs, freestyle), age range, event number, seed time, place. No F3 swimmer lines: relay swimmers are not named.
- Every line ends with a 2-digit checksum.
- Matches decisions 64 and 90: top 2 per event and top 2 relay teams, with their carnival times as seed times.
- Still unknown: exact columns and widths, the checksum rule (to be checked against real lines), what the two D1 numbers are, where the 5-digit swimmer ID comes from, and the secondary event numbers and age ranges.
- Privacy: the sample may hold real student details (DOBs, the start of surnames in E1 lines). Never commit it to the public repo; keep it outside ccas-swimming.

Plain file read (version d): SWIM 2027- App/hy3-sample-anonymised.txt (7 lines, names, DOB and IDs replaced by X and 1; never copy it into the repo).
- Every line is exactly 130 characters, spaces only (no tabs), Unix line ends in this copy. Columns below are 1-based.
- Checksum (columns 129–130), confirmed on the 5 untouched lines: add the character codes of columns 1–128, counting odd columns once and even columns twice; divide by 21 (whole number), add 205; take the last two digits and swap them.
- A1: 1–2 A1, 3–4 file type 08, 5–29 "Merge Advancer Entries", 30–44 "Hy-Tek, Ltd", 45–58 "MM5 7.0Gb", 59–66 date made MMDDYYYY, 67–75 time made (right aligned, e.g. "  9:05 AM"), 76 on school name.
- B1: 3–47 meet name, 48–92 pool, 93–100 start date, 101–108 end date, 109–116 age-up date (all MMDDYYYY), 120 a 0.
- B2: 93–100 040101L1 (meet codes, L = 50 m pool), 101–106 "  0.00".
- C1: 3–7 team code (BRA, JAC, NEW, left aligned), 8 on team name (the house), 119 and 122 zeros.
- D1: 3 sex, 4–8 swimmer ID (5 digits), 9–28 last name, 29–48 first name, 70–72 a 3-digit number, 86–88 a second 3-digit number, 89–96 DOB MMDDYYYY, 97–99 age (right aligned), 105 a 0, 125 N.
- E1: 3 sex, 4–8 swimmer ID, 9–13 first 5 letters of last name, 14–15 sex and group (FG, MB), 18–22 distance right aligned plus stroke letter (100A), 23–25 lowest age, 26–28 highest age, 29–32 "  0U", 33–38 fee "  0.00", 39–42 event number (right aligned), 43–51 seed time and course ("   75.12L"), 52–60 the same again, 61–68 and 69–76 "    0.00", 77–81 "  0NN", 88 place (1 or 2).
- F1: 3–7 house code, 8 relay letter A, 12 a 0, 14–15 group, 18–22 leg distance and stroke (50A), 23–25 and 26–28 lowest and highest age, then the same as E1 from column 29 (event number 39–42, time 43–51 and 52–60, place 88).
- Seed times are in seconds with two decimals (134.56 = 2:14.56), right aligned.

### 2.28 Swim Opt 2.4: multitimer fixes from Jordan's phone tests (30 October 2026, staging)

Built to S1.41 and decisions 125 to 128.
- Camera or multitimer picked by the race (125): mtWanted in js/ui3.js. Hand switches (Multitimer, Back to slip photo) are kept per race, event and heat, and cleared on sign-out and Start a new carnival.
- Slim banner on the phone multitimer only (under 700 px wide): signal dot and Job pill, which still opens the job menu. The clock is pinned (sticky) under the banner, which sets --hdrh. A resize only redraws when the banner must change, so typed text is never lost.
- Taps (127): START, SPLIT and STOP take the time when the finger lands, but count only when it lifts without moving more than 12 px or being cancelled (a scroll). One pending tap per finger, so two thumbs both count. The click the browser sends after a dropped tap is ignored.
- Keep awake (128): a hidden, muted, looping silent video (from NoSleep.js, MIT, full licence in js/vendor/silent-video.js) plays from START to STOP, alongside the browser's keep-awake request. Confirmed on Jordan's iPhone (30 October 2026): the screen stayed on during a long race.
- Tests: tests/multitimer.py now has 36 checks (screen by race both ways, hand switches, slim banner phone only, pinned clock when scrolled, scroll and slide do not count, two thumbs, typed text survives a resize). PASSED. Engine and flow PASSED.
- Check 1: pixel diff against Swim Opt 2.3: 0 screens changed (the standard screens use 50 m races). PASSED.
- Check 2: Claude in Chrome was not connected. Run in the desktop app's built-in browser: 100 m race opened on the multitimer with the slim banner; the Job menu works; 8 splits from 8 clicks; scrolling while running keeps the clock under the banner; placing and Send; Next race to a 50 m race opened the camera with the full banner; Recorder shows all 8 "From multitimer"; no console errors. PASSED (accepted by Jordan, decision 129).
- Check 3: run 1 FAILED (slim banner also at iPad and MacBook sizes; a slide could still count through the click; two overlapping thumbs lost a split; licence text; banner height on rotation). All fixed. Run 2 found that the resize redraw wiped typed text; fixed. Run 3 PASSED.
- Jordan tried it on their iPhone (30 October 2026): "seems to be pretty good", and the screen stayed on. Auto-Lock Never stays the backup on the day.

### 2.27 Swim Opt 2.3: multitimer (29 October 2026, staging)

Built to S1.40 (decisions 121 to 123), on the staging branch.
- Time Slips: new Multitimer button. Multitimer screen: START, SPLIT, STOP, tap lanes in finish order, Send to Recorder, Next race. Code in js/ui3.js (renderMulti and the mt functions), actions in js/ui5.js, styles at the end of css/styles.css.
- START, SPLIT and STOP act when the finger lands (pointerdown), not on release. Times are cut to hundredths, never rounded up. The clock counts from the START time and the phone stays awake while it runs. The clock and splits are kept on the phone, so a reload mid-race keeps them.
- Send writes times (src "multi"), finish (the first 4 taps) and a slips record (multi: true, the splits; no photo). A race that already has times asks "Replace the Race N times?" first.
- Recorder: "From multitimer" under each time; View slip photo is grey; the slip panel shows the splits.
- Supabase: Time Slips may now write finish (01-setup.sql). Run on staging by Jordan, 29 October 2026.
- New test: tests/multitimer.py (25 checks: one tap one split, STOP asks, places, Fix splits, Next race, marshal on race 3 after two 100 m races, Recorder, reload mid-race comes back on the race being timed, phone width, tap sizes). PASSED. Engine, SQL and flow tests PASSED.
- Check 1: baseline-mac/ is from Swim Opt 1.5, so 2.1 and 2.2 changes already differ there (368 screens). Compared instead with Swim Opt 2.2 shot on the same Mac: only the 48 slips-* screens differ, all from the new Multitimer button. PASSED as the approved S1.40 change.
- Check 3 (fresh-eyes agent): run 1 FAILED (a reload mid-race could lose the clock when an earlier race had no slip) plus 4 should-fix items. All fixed: the race being timed stays on screen; stored state kept apart for test mode and live, and tied to the race's event and heat; Send also asks when the Place Judge has places ("Replace the Race N results?"); wake lock taken again after switching apps; Recorder no longer says "paper slip" for multitimer races; the clock stops at the STOP tap; changing splits clears the tapped places. Run 2 PASSED; its one live-only item (a reload on the sent screen could drop to ready while tables load) was then fixed.
- Check 2: Claude in Chrome could not screenshot or read any page, even a plain page with no scripts (an extension fault). At Jordan's request this once (decision 124) it ran in the desktop app's built-in browser instead, with real clicks: organiser loads 620 test students; Marshal (iPad 1180 x 820) sends 100 m Girls 13 heats of 6 and 4; Time Slips (phone 390 x 844, light then dark) times Race 1 (START, splits one per click, STOP asks with 5 of 6, Keep timing, 6th split, STOP), places 4, 2, 1, 6, 3, 5, sends; Next race, times Race 2 in dark, places, sends; Marshal's next race is 3; Recorder (MacBook 1512 x 982) shows the places, "From multitimer", View slip photo grey, the splits panel. Stored times and places checked against the taps. No console errors. PASSED.
- Notes for Jordan: not yet tried on a real phone (a long firm press, or trying to scroll from the START/SPLIT buttons, counts as a tap); long names are cut short in the phone lanes, as on the Place Judge; small additions not on the S1.40 boards: Check race and Race overall on the ready screen, an info line when a race already has results, Back to slip photo on the sent screen, the Recorder's Multitimer splits panel.

### 2.26 S1.40 Multitimer design (29 October 2026, approved by 123)

Canvas "CCAS Swim S1.40": https://claude.ai/artifact/NoiC1YVYqq57op4Lqf28m9 (source `design/S1.40-multitimer.html`). Six phone boards, light and dark:
1. Time Slips screen as now, plus a full-width "Multitimer" button under the camera.
2. Ready: big clock 0:00.00, green START, SPLIT grey, "Back to slip photo".
3. Running: START becomes red STOP; yellow SPLIT adds a time to the split list in finish order; "Undo last split".
4. After STOP: pool lanes like the Place Judge; tap lanes in finish order and each tap takes the next split time. Top 4 get medal colours and count as the Place Judge's places; 5th and on get a plain solid ring.
5. All placed: "Send to Recorder" (green). Times reach the Recorder like a slip, marked "From multitimer", no photo.
6. Sent: Next race (stays on the multitimer), Check race, Race overall.
Also: STOP with fewer splits than swimmers asks first; Fix splits deletes a double tap or adds a missed time; the clock counts from the START time so it survives a screen lock.

### 2.25 Swim Opt 2.2 (29 October 2026, staging)

- Marshal (113): "Change an earlier race" link at the bottom of the start screen once a race is sent (hidden when locked or in a past year). It lists sent races ("N lanes filled"); picking one opens that race's pool screen with Done, the RACE badge and an amber "Changing Race N. Changes save straight away. A time already in a lane stays with that lane." The usual name list (+ Not on the list, Clear lane, Close); swimmers in other heats are greyed ("Other heat"). Saves straight away to heats/<race> (lanes and an "edited" time); the race keeps its number; nothing is sent to the starter again. A race already Times checked goes back to "To check" (allowing 2 minutes for device clocks). A save the server refuses is undone on screen.
- Recorder (114): the warning for slip times in lanes with no swimmer has "Add swimmer to lane N" buttons; each opens "Add swimmer to lane N" with the name list for that race; picking fills the lane, the slip time becomes theirs, and the warning clears. The organiser can do both.
- Server (supabase/01-setup.sql): private.recorder_heat lets the Recorder change a heat only if it already exists, not when locked or in a past year; a trigger lets the Recorder change only lanes (and the edit time). The Marshal and organiser are unchanged. tests/sql_test.py: all passed, including 5 new checks. Jordan must run the new 01-setup.sql on the staging project (SQL Editor) for the Recorder's Add swimmer to save in live mode.
- Small fixes: "Not on slip" placeholder fits the Recorder time box; the Time Slips "Check race" box is titled "Check race"; the No signal practice button can no longer overwrite a newer slip, and its banner clears on Replace.
- Check 1 style: 384 screens against the last 2.1 set: only the Marshal start screen changed (the link); nothing under 48 px; no sideways scroll. Engine tests 45 of 45; six-device flow no errors.
- Check 3 (fresh agent, test mode): FAIL on small things, all fixed and retested: stuck No signal banner after Replace (new in 2.2), "Earlier heat" label while changing a race, the Recorder could change more than lanes on the server, a refused save stayed on screen, device clock differences.
- Not yet: check 2 in Chrome on staging (needs the new server rules); check 3 not re-run after the fixes.

---

## 3. Important decisions (all kept)

1. A web app, not Excel.
2. Boys and girls in one system, with filters.
3. No barcode scanners.
4. Times recorded; places from time across all heats (timed finals), except the Place Judge decides the top 4 in each heat (28, 37, 38).
5. Offline safety net and results lock, as in the cross country reference.
6. Privacy: DOB used only on the organiser's computer, then discarded. Only name, house, sex and age group stored. (Changed by 95: each year's student list and results are now kept, look only, after the carnival. Needs principal and ICT approval, problem 14.)
7. Hosting: GitHub Pages plus Supabase (Sydney), helper PIN plus organiser PIN, Jordan sets up. Real names only after principal and ICT approve.
8. Points, bands, relays, champion and next-level rules as in 2.2.
9. Next level: RE1 file, top 2 per event, all except novelty. (File type changed to HY3 by 100.)
10. Designed for iPad (Marshal, Place Judge, Houses, Announcer, Home), MacBook Pro (Recorder, Results, Carnival Organiser) and phone (Time Slips); every screen must also work on the others.
11. PIN first, then pick a job: 1 Marshal, 2 Place Judge, 3 Recorder (4 Time Slips added by 54, 5 Announcer by 73, Carnival Organiser for the organiser by 79 and 84). All linked live.
12. Home page minimal: PIN, "Swimming Carnival", the jobs. Nothing else.
13. Marshal flow from Jordan's sketch: pick the group, Go, tap each lane, pick from that group's list.
14. Any number of people per job, any device, anywhere; link plus PIN; all live.
15. Scope is swimming only.
16. Marshal start screen includes a race choice; after sending, the marshal goes back to the top for the next race.
17. Marshal start screen plain: no step headings, no times on buttons; keep the check line and Go.
18. Go with anything missing shows a warning naming what is missing; start screen opens blank.
19. Marshal lanes screen looks like a pool; tap a lane, drop-down names, pick, move to the next lane.
20. Age buttons "13" and "18" mean 13 & under and 18+.
21. Same race and group already open on another marshal iPad: Go blocked with a reason and Back.
22. After a heat: "Next heat" and "New race". New race returns to a blank start screen, no pre-picking.
23. Name lists in surname order. Any current iPad, landscape or portrait.
24. Next heat stays on the pool screen for the same group; New race goes back to the blank start screen.
25. New race asks "Confirm this heat" when lanes are filled; Next heat does not ask.
26. The race number is shown large (yellow RACE badge) on every job screen so everyone matches it with the announcer.
27. No start times on any Marshal or Place Judge screen.
28. The Place Judge's order beats the times for the top 4 only; times decide the rest; times are handed out in the judge's order (22.00 / 22.05 example).
29. Recorder sees lane, name, place and time; times changed by the judge's ruling show in PINK.
30. Place Judge screen looks like the Marshal pool, with a place spot at the wall end of each lane.
31. Place Judge navigation: opens on Race 1 once sent, records places on the same screen, Next to the next race, a way back to any earlier race, and Back to latest.
32. Any number of Place Judges; places save on every tap and show live on all devices.
33. Place Judge Next button is one general button ("Next race"), because the next race may be a new heat or a new group.
34. Word "event" replaced by "race" on all screens (RACE badge, Next race, Go to race, New race).
35. Race wording everywhere, including Results.
36. Place Judge taps in finish order: one tap for 1st, one tap on the next lane for 2nd, and so on.
37. Top places judged in each heat; overall result from times across all heats, using the swapped times.
38. A faster time outside the judge's top 4 is a timing mistake, swapped the same way, shown pink. Rule: in each heat the fastest recorded times go to the judge's top 4 in the judge's order; others keep the rest in time order.
39. Simple "Confirm places" box when Next race is pressed with fewer places than the heat needs; a heat with 3 swimmers needs only 3.
40. Race numbers climb with every heat sent: first heat of the day = Race 1; each heat any marshal sends gets the next free number, shared live across all marshal iPads, fixed when sent. Program event numbers kept behind the scenes for MM and grouping.
41. (Changed by 95: Start a new carnival first keeps the whole year, then clears.) When the organiser clears the students and the list (Start a new carnival), the race number goes back to 1. The same button also clears heats, places and results, asks to confirm, organiser PIN only.
42. The Race 1, Race 2, Race 3 sequence is essential and runs all day without a break. Program event numbers are never shown. If the program order changes on the day, the marshal picks whatever race is being run and it takes the next race number. The printed program needs no numbers.
43. Recorder opens on Race 1 (the first race sent), showing the marshal's list plus the Place Judge's places.
44. Times can also arrive from the time slip photo, filling every lane of a race number at once (settled by 51).
45. Pink swapped times show straight away, as the time is typed or scanned.
46. Odd times: checked against time limits by distance and stroke (age limits possible later). Claude's starter limits (2.3a) used for now.
47. Overall results build live: each heat updates the group's overall result. The Recorder sees the overall result building beside the heat.
48. The student list is never cleared during a carnival. Race numbers keep running all day; the race number only goes back to 1 on a full clear for a new carnival. Swimmers can still be added on the day with "+ Not on the list".
49. Recorder moves between races like the Place Judge: Next race, Go to race, Back to latest.
50. Starter odd-time limits in 2.3a are fine for now.
51. Time slips are photographed on a phone: screen shows the race (starting at Race 1), Photo button, the app reads lane and time and files them under that race number. Race overall also viewable. Next race only after the photo is taken. Check race always available. Typing times stays as a backup.
52. The pool currently uses a Swiss Timing system that prints a slip with the race number, lane and time. The slip reader must be easy to adjust to a new slip layout.
53. Timekeepers do not write times by hand. The printed slip is kept as the paper backup. If a slip arrives before the Place Judge finishes, the times still go in and pink appears when the places arrive.
54. The photo screen is a 4th job on the home page, "4 Time Slips", part of the Recorder role.
55. After the photo, a short message flashes for about a second, then Next race appears. No review step on the phone.
56. About 120 races (heats) in a carnival; the app and photo storage must handle that comfortably.
57. The race number printed on the slip goes 1, 2, 3 per heat, the same as the app. Mismatch shows "Wrong slip?" with Take again, and no Next race.
58. If the photo cannot be read, the phone shows a red "Could not read the slip" message with Take again, and no Next race until a photo is read.
59. If the phone has no signal, the photo is saved on the phone and sends by itself later. Next race is still allowed.
60. The Recorder has one button at the bottom, "Times checked". If a time is still flagged, a box asks "Back to times" or "Times are right" first.
61. Home (S1.23), Record (S1.24) and Time Slips (S1.25) boards approved as drawn.
62. On a phone, the home page shows the job tiles as a 2 by 2 grid (see problem 9 for 5 and 6 tiles).
63. Wrong PIN shows "That PIN is not right. Try again." and clears the dots.
64. The next-level team (top 2 per group) is called "HRIS Team List" on every screen and file. The tag on a top-2 swimmer's row says "HRIS".
65. The announcer box on Results lists only records broken (or equalled) in that race.
66. Records are uploaded in Carnival Organiser at some point (format to come, question 36).
67. When a new carnival is set up (the next year), Carnival Organiser asks whether to bring in the updated records from all previous carnivals.
68. House cards show no points gap.
69. A group shows Provisional until every heat is in and Times checked, then Final. Same rule on the HRIS Team List tab and the Houses page.
70. A swimmer who equals a record time shares the record (joint record). Both holders are kept.
71. Jordan will send the CCAS records list on another day.
72. 200 m freestyle points count toward each swimmer's own age group champion, for now.
73. Announcer is a 5th job on the home page, "5 Announcer", using the same helper PIN.
74. The Announcer screen shows the latest checked result to read out (top 3, house, time), records broken today, house standings and the race in the water now. NOT age champions.
75. Job screens get no Results link. Results (and Houses) are for the Announcer only.
76. Parent live results page parked for now. Notes kept in problem 11.
77. The Results link is removed from the Recorder header. Results and Houses say "Back to Announcer".
78. Announcer (S1.31), Home with 5 tiles (S1.32), Results (S1.28) and Houses (S1.30) approved as drawn.
79. The organiser types the organiser PIN on the same home keypad. That shows the 5 jobs plus a 6th tile (now "Carnival Organiser"). Helpers never see it.
80. "CCAS XC test students 620.xlsx" is the test student list. Use it whenever Jordan is testing or using any part of the site: Swim Opt 1 demo data, the test file (step 6), multi-device tests and any redrawn board's names.
81. Setup assumptions all confirmed: (a) helper and organiser PINs can be changed; (b) pool length 25 m (SCM) or 50 m (LCM); (c) Start a new carnival keeps settings, program, points, limits and records, and asks for the organiser PIN; (d) records broken or equalled are added automatically once their race is Final; (e) once results are locked, helpers can look but not change anything until the organiser unlocks; (f) student file columns are Surname, Firstname, House, Sex, DOB.
82. Changing job uses a header pill drop-down ("Job: Marshal") on every job screen. Lists the jobs with the current one ticked, plus "Sign out (back to PIN)". Drawn S1.37.
83. The header pill says "Job", not "Role".
84. The Setup screen is called "Carnival Organiser" on the home tile, the header badge and the Job drop-down. Drawn S1.38.
85. (REPLACED by 88.) Two PINs only: one shared helper PIN for everyone else (all 5 jobs), and a separate Carnival Organiser PIN. Both can be changed on the Carnival Organiser screen.
86. (Answers question 42, 28 October 2026) No changes to Home or Carnival Organiser (S1.38). Both approved. The design canvas is complete.
87. (28 October 2026) Recorder: the race buttons (Go to race, View slip photo, Back to latest, Next race) sit directly above the lane table where names and times are entered. The right side shows only the race overall. Built in Swim Opt 1.1.
88. (28 October 2026, replaces 85 and the free switching in 82) One PIN per job. Each PIN opens only its own job: Marshal, Place Judge, Recorder, Time Slips, Announcer (the Announcer PIN also opens Results and Houses). The Carnival Organiser PIN opens every job. With a one-job PIN the Job pill shows the job and offers only Sign out; to change job, sign out and type another PIN. All six PINs can be changed on the Carnival Organiser screen and must be different. Built in Swim Opt 1.2.
89. (28 October 2026) The Recorder stays a separate job from the Carnival Organiser, so other staff can be given the Recorder PIN to help check times. The organiser PIN still opens the Recorder, so the organiser can also act as chief recorder.
90. (Answers question 44, 28 October 2026) The HRIS Team List includes relays as well as individual races (top 2 teams per relay group).
91. (Answers question 45, 28 October 2026) The Year 12 novelty race is removed from the app. It is not timed and its result does not matter. The program is now 74 races.
92. (Answers question 46, 28 October 2026) Times checked stays blocked while a lane has no time: type it from the paper slip, or mark DNS or DQ.
93. (Answers question 47, 28 October 2026) Relay points count for house totals only, never for individual points or age champions. Relay teams use the same scale (20, 15, 10, then 5 for 4th to 6th).
94. (REPLACED 3 November 2026 by 137 and 138) (Answers question 48, 28 October 2026) A dead heat tapped by the Place Judge is allowed: both swimmers get the faster time and share the place and points. It must be flagged: place judges HAVE TO split the result if they can, so the Dead heat button asks them to confirm, the Recorder gets a dead heat check before Times checked, and Results show a DEAD HEAT tag.
95. (28 October 2026) Carnival years. Only the organiser picks the year, right after the organiser PIN; every other job PIN always works on the current carnival. Past years are look only (Results, Houses, HRIS Team List, Announcer, records, Export CSV); nothing can be changed. Everything is kept for each year: students, heats, places, times, slip photos, results and the records as they were. Start a new carnival keeps the year first, then clears the live data and starts the next year. Built in Swim Opt 1.4.
96. (28 October 2026) The Announcer page shows the event program: each race type in swim order with its start time, groups and status. Start times show only here, not on the Marshal or Place Judge screens (decision 27 still holds). Built in Swim Opt 1.4.
97. (28 October 2026) The app moves to a Claude Code project: a new GitHub repo, hosted on GitHub Pages, with Supabase (Sydney) set up now using the 620 made-up test students only. Plain HTML, CSS and JS (no framework), so the look and rules move across unchanged. Security moves into Supabase: anonymous sign-in plus a PIN check sets each device's job, and row-level security decides what each job can read and write. The look must stay exactly as Swim Opt 1.5 and pass the triple visual check before Jordan sees it. First Claude Code release: Swim Opt 2.0.
102. (Answers question 51, 28 October 2026) With Supabase on, a PIN typed with no signal shows the toast "No connection. Try again."
103. (Answers question 53, 28 October 2026) Fix the PIN table: only a job whose PIN was changed shows "Changed". Fixed in ui5.js (Change now saves only that job's PIN; the table compares with the test PIN). Checked in test mode. No baseline screen changes a PIN, so check 1 is not affected.
104. (28 October 2026) Keep 4-digit PINs (replaced by 203, 13 December 2026: 6 digits). The server limits wrong tries (5 in 5 minutes per device, 100 in 10 minutes in total).
108. (29 October 2026, answers section 7 step 2) The main link uses the staging Supabase project (ccas-swimming-staging) for now, the same as the staging link. Testing on either link changes what both show. Make the live project (SETUP.md, then change js/config.js on main only) when real names are approved or before the term 1 staff run-through, whichever comes first, and change all six PINs on it.
107. (29 October 2026, answers question 54) The repo is public, so GitHub Pages is free. All data in it is made up. Change all six PINs before any real names go in.
106. (Answers question 52, 28 October 2026) The refused-save message is now "Not saved. Calling Tech Boy to help you. Enjoy grandstand duty next year." (was "Not saved. This page needs Contributor access to save."). Changed in ui1.js and ui5.js and checked on staging. The no-signal message "Not saved. Check the connection and try again." is unchanged. Anonymous sign-in limit stays at 100 per hour.
109. (29 October 2026, answers part of question 55) S1.39 Option A for the colours: in the dark theme, near-black letters on the bright green, red and house colours; in both themes, a deeper bronze medal and a deeper orange NEW RECORD tag. The tap sizes part of question 55 is still open.
110. (29 October 2026, answers question 30 for the layout) Reading the slip: "LANE MODE x/ N": ignore x; N is the race number for the day (1, 2, 3 all day). Ignore "start" and the clock times. Each "stop L" line gives lane L; the "sec" line under it is that lane's time. Lines are in finish order; a lane with no stop line is not on the slip. A time over a minute prints as 1:12.34. Claude also uses the clock times as a check (stop minus start should equal the time).
111. (29 October 2026, answers the rest of question 55) Every tap target 48 px or more (S1.39 tap sizes).
112. (29 October 2026) Time Slips Check race list and the Recorder's Go to race list show a big green tick and "Slip added" for every race with a slip. The Recorder shows the slip photo under Race overall, so times, result and slip are on one screen ("View slip photo" stays for a bigger view).
113. (29 October 2026) Marshal start screen: a small, out-of-the-way "Change an earlier race" at the bottom. It lists every race already sent; picking one opens that race's pool screen to fill a missed lane, change a swimmer or clear a lane. Changes save straight away; the race keeps its number and is not sent to the starter again. A time already in a lane stays with the lane. A race already checked goes back to "To check". Swim Opt 2.2.
114. (29 October 2026) Recorder alert when something does not add up, for example "Lane 7 has a time on the slip but no swimmer", with an "Add swimmer to lane 7" button that opens the Marshal's name list on the Recorder (option A). The time drops in and the alert clears. The server rule changes so the Recorder can fill or change lanes, but only on races already sent. The Carnival Organiser can do both (113 and 114). Swim Opt 2.2.
115. (29 October 2026, answers question 56) Accepted: the reader cannot see a lane whose lines are fully covered or cut off, a pen stroke that turns one digit into another clean digit, or a race digit torn off. Other safeguards cover them (Times checked blocked, lane-match warning, Wrong slip).
116. (29 October 2026) No time-of-day check on slips: the slip's clock time is never compared with when the race was sent.
117. (29 October 2026, answers question 57) When a race already has a slip, a new photo is read and then the phone asks "Replace the Race N slip?" ("Race N already has a slip. This photo will replace its times. Check the race number on the paper slip says N.") with "< Back" and "Replace the slip". So a slip read as the wrong race after going back to an earlier race never overwrites a good one without a yes. Built in Swim Opt 2.1.
118. (29 October 2026, answers question 58) The slip reader should be fast. When a slip is odd or unclear, its times go through marked yellow and the Recorder checks them against the photo and accepts them; the phone only asks for another photo when it cannot tell which race the slip is for. No more reader test rounds for now; real slip photos at the pool (question 30) are the next test.
119. (29 October 2026) Job order follows the day: 1 Marshal, 2 Place Judge, 3 Time Slips, 4 Recorder, 5 Announcer (6 Carnival Organiser). Home tiles, the Job menu and the organiser's PIN table follow it. PINs unchanged (Time Slips 4444, Recorder 3333). Swim Opt 2.2.
120. (29 October 2026, answers question 59) The slip's clock numbers are never shown or used as times, but stay as a quiet check: stop clock minus start clock should equal the lane's time; a mismatch makes the lane yellow for the Recorder and helps spot a second slip.
105. (28 October 2026) Before a PIN is typed, the home screen header shows the default carnival name. That is fine.
101. (Answers question 50, 28 October 2026) Check 1 runs against baseline-mac/: screenshots shot on Jordan's Mac from the untouched Swim Opt 1.5. baseline/ stays as the record of the approved look and is still used by check 3.
98. (Answers question 49, 28 October 2026) Keep the current look. None of the four style options (2.10) is used for now.
99. (Answers part of question 36, 28 October 2026) Relays and the 200 m freestyle have CCAS records. Jordan will upload the records list later.
100. (Answers question 3, 28 October 2026) The file for the next level is a HY3 file, not RE1. This replaces the RE1 plan in 2.4 and the Write RE1 file button on Carnival Organiser section 7 (to be renamed once the sample is checked; the board label stays until Jordan OKs the change). DOB is still matched on the organiser's computer at export and never stored.

---
121. (29 October 2026) Digital multitimer for 100 m and 200 m races that finish at the far end: one person on the Time Slips phone presses START, SPLIT for each touch, STOP, then taps lanes in finish order to give each split a lane, then sends to the Recorder and presses Next race. Design S1.40; build as Swim Opt 2.3.
122. (29 October 2026) For multitimer races the marshal still marshals and sends every heat as normal, so the shared race counter keeps race numbers in step when the 50 m races start again.
123. (29 October 2026, answers question 60) S1.40 approved as drawn. For multitimer races the multitimer person's first 4 taps are the places (they replace the Place Judge for that race). Next race stays on the multitimer until Back to slip photo. Swim Opt 2.3.
124. (29 October 2026) Check 2 for Swim Opt 2.3 ran in the desktop app's built-in browser instead of Claude in Chrome, because the Chrome extension could not screenshot or read pages. A one-off: Claude in Chrome stays the rule.
125. (30 October 2026, replaces part of 123) The Time Slips phone picks the screen from the race the marshal sent: 50 m races (fly, back, free, breast) open the camera; 100 m, 200 m and both relays open the multitimer. The Multitimer and Back to slip photo buttons stay as a manual override for one race (Back to slip photo is hidden while the clock runs or lanes are being placed).
126. (30 October 2026) On the phone's multitimer screen the blue banner is made as small as possible, and the running clock stays pinned at the top when scrolling; START/STOP and SPLIT scroll with the page (Jordan chose clock only). Design S1.41.
127. (30 October 2026) Fix: a SPLIT, START or STOP only counts if the finger lifts without the page scrolling; the time is still taken when the finger lands.
128. (30 October 2026) Keep the phone awake on iPhone (Chrome and Safari) while the clock runs: a tiny silent, hidden looping video, started by START and stopped by STOP, alongside the browser's keep-awake request. Backup on the day: Settings, Display and Brightness, Auto-Lock, Never.
129. (30 October 2026) Check 2 for Swim Opt 2.4 ran in the desktop app's built-in browser, as Claude in Chrome was not connected; Jordan accepted it. Claude in Chrome stays the rule.
130. (2 November 2026, answers question 2) The carnival is on Wednesday 3 February 2027 at Mingara pool. The date is set in Carnival Organiser, not in the code: the built-in default (10 February) stays so the approved screens do not change.
131. (2 November 2026) WITHDRAWN the same day: the 5-digit HY3 number is not the school student ID. See question 62.
132. (2 November 2026, answers question 62) HRIS does not need a student ID. At HY3 export the app makes its own numbers: a unique 5-digit swimmer number for each swimmer (the same in the D1 and E1 lines), and fills the two 3-digit D1 numbers to match the sample's pattern. No student ID is loaded or stored.
133. (3 November 2026) Devices: the Marshal uses an iPad; the Place Judge, Time Slips and Announcer use iPhones (390 x 844); the Recorder, Results and Carnival Organiser use a MacBook. Helpers use phones and iPads. Replaces the iPad for the Place Judge and Announcer.
134. (3 November 2026, review question 1) A re-swim reuses the same race number: the Swiss Timing printer prints over the old race. The app needs a "Re-swim this race" step that clears the old places and times and keeps the number (A1).
135. (3 November 2026, review questions 2 and 3) Internet at Mingara: the school's own or Mingara's wifi; test both on the pool deck before the day. Only the Recorder or the Organiser may cancel a race sent in error (A1).
136. (3 November 2026, review question 4) When the Recorder has typed times and a late slip arrives, the typed times win; the Recorder sees "Slip differs" lane by lane and picks (A3).
137. (3 November 2026, review question 5, replaces 94) The Place Judge always splits a heat, even on equal times: no Dead heat button. Inside one heat, equal times follow the judge's order. Built in 2.6.
138. (3 November 2026, review question 5, replaces 94) Equal times in different heats of the same group stay a tie: same place, shared points, and every tied swimmer goes on the HRIS Team List when the tie is in the top 2. Built in 2.6 (the HRIS list part is A9).
139. (3 November 2026, review question 6) The Marshal sends each heat as soon as its names are in, often several heats ahead of the pool. "In the water now" must show the first sent heat with no places or times (A12).
140. (3 November 2026, review questions 7 and 8) Security is not a concern on the day: all staff are approved to see this information, so helpers' own phones and iPads are fine ("Sign out every device" drops to nice to have). The staff practice run is on the live site and its data is thrown away: add "Clear practice data" to the Carnival Organiser (A7).
141. (3 November 2026, review question 9) Build the phone layouts for the Place Judge and Announcer straight away, without a design board (Swim Opt 2.6). Check 2 for 2.6 ran in the built-in browser and partly in Claude in Chrome: Chrome would not hold a phone width (500 px at least, and the window widened by itself) and its screenshots timed out.
142. (3 November 2026, answers question 63) No check on the size of a swap between the slip time and the judge's order, and a record stands on the swapped (pink) time like any other. A14's swap warning is dropped.
143. (3 November 2026, from question 63; Claude's call, Jordan: "do whatever you think") The Recorder checks things but will not sign off every race. So Times checked becomes optional: a heat is done when every filled lane has a time or a status (DNS, DQ, No time) and the Place Judge's places are in (or the heat is checked). A group is Final when every heat is done. Times checked stays as a "reviewed" mark, and a change after it still sends the race back (113, A2). Replaces the "checked results only" part of 43 to 47 and 92 for going Final; the Announcer still reads only Final groups.
144. (3 November 2026, answers question 64) A swimmer who swam but has no time (the timekeeper let a slow swimmer go): the Recorder marks the lane "No time". The swimmer gets no place and is not on the HRIS Team List, but gets participation points (the 4th and below points) for themselves and their house, and counts towards age champion points the same way.
145. (3 November 2026, answers question 65) Joint age champions: no runner up is shown beside them.
146. (3 November 2026, answers questions 66 and 67) Equal times in one heat that the judge did not place stay a tie (as built). Jordan wants the project finished and left the 2.7 list to Claude: next step 13.
155. (8 November 2026, answers question 71) The multitimer "Replace the Race N results?" box adds "Typed times and DNS, DQ or No time are kept for the Recorder to check." Built as Swim Opt 2.13.
164. (9 November 2026) Jordan approved S1.44 ("S1.44 all ok"): the age groups setting in Carnival Organiser section 3 Program, as redrawn in version t (Primary or Secondary choice, then a switch per age). To be built as Swim Opt 2.18.
163. (9 November 2026, answers question 78) Primary relays have two groups: Junior (ages 8, 9, 10) and Senior (ages 11, 12). Read as applying to both the freestyle and medley relays.
162. (9 November 2026, answers question 77) Primary results go to the same next level as high school, in the same HY3 file layout (2.29, 2.30).
161. (9 November 2026, answers question 76) Primary students swim every 50 m race (fly, back, free, breast), the 100 m freestyle and the 4 x 50 m relays. No 200 m freestyle for primary.
199. (21 November 2026, answers question 97) Primary and Secondary never run at the same time (usually a day apart). Only one carnival runs at a time; the Organiser chooses which.
198. (21 November 2026, answers question 96) Primary and Secondary use the same six PINs.
197. (21 November 2026) Jordan said "ok do both but remove the gold outline around the 2027 carnival": build S1.49 version 2 (https://claude.ai/artifact/CfwXdYhjUHPP4QMaSK3Ydp). (a) Which carnival cards: pale yellow fill always on plus a 3 px outline (navy in light, white in dark), rounded, navy on hover; no gold outline round the year title. (b) One year can hold two carnivals, Secondary and Primary, each with its own students, program, races, results and house points; cards read "2027 Secondary" and "2027 Primary" with "Running now" or "Not running"; "Add a carnival for 2027 (Primary or Secondary)". Visible change approved.
203. (13 December 2026) Every job PIN is 6 digits, the Carnival Organiser too, in swimming, athletics and cross country; the PIN screen shows 6 dots. Replaces 104. With the server limit (5 wrong tries per device in 5 minutes, 100 in 10 minutes in total) trying every 6-digit PIN takes about 10 weeks, so set new PINs a week or two before each carnival. Jordan said "ok lets change to 6" and picked all jobs 6, all three apps now, 6 dots OK.
202. (27 November 2026) The carnival stays a website (Supabase, PINs, row-level security), not a claude.ai app builder artifact. Jordan said "ok we wont make it an app and will keep as is".
201. (21 November 2026, answers question 99) Start a new carnival keeps and moves on only the carnival it is pressed in; the other carnival is not touched. Jordan wants to switch between the two carnivals easily and keep each separate. As built in 2.31.
200. (21 November 2026, answers questions 95 and 98) Jordan said "OK, build it": every job PIN opens the running carnival; the Organiser switches it with the morning question (on the other carnival's date, once per sign-in, Not yet or Make running) or the button in 1. Carnival details; it never switches by itself. The header names the open carnival; Change year becomes Change carnival. Built as Swim Opt 2.31.
196. (21 November 2026) The test scripts get the new staging PINs, kept on Jordan's Mac only (in ~/.ccas-swim-staging-pins.json, made by tools/set_staging_pins.py), never in the repo. Staging keeps Jordan's new PINs. Test mode keeps the test PINs.
195. (16 November 2026, answers finding 10) The Place Judge phone's bottom bar (Undo last, Next race) stays as it is. Jordan checks on a real iPhone in the solo run whether it covers Go to race and Start again; the page already scrolls them clear.
194. (16 November 2026, answers finding 8) Time Slips: once the Recorder has typed every lane of a race (or checked it), the phone shows the sent layout with the green line "Race N times are in from the Recorder. No photo needed." and Next race, even after refused photos. Built in 2.30.
193. (16 November 2026, answers finding 5) Two Place Judges on one race: both phones show the amber note "Another Place Judge is on Race N. Only one phone should place each race.", and a phone whose places were replaced by the other phone's save shows the toast "Another Place Judge changed the places for Race N." Built in 2.30.
192. (16 November 2026, answers findings 1, 3 and 11) The header shows "Reconnecting" (amber, like "waiting to send") while a device's live updates are down; it rejoins by itself. Clear practice data: "Clearing..." stays until done, and a failed clear says "Not cleared. Check the connection and try again." Built in 2.30.
191. (15 November 2026) The landing page moves to its own PROJECT-STATE (SWIM 2027- App/onlinecarnivals-admin/PROJECT-STATE.md, local only). onlinecarnivals.au becomes a school sign-in page (Supabase email and password in ccas-athletics-staging, web_ tables), design S1.48 version 4, Web Opt 1.0. landing/index.html in this repo is the old page: do not upload it again; the source is SWIM 2027- App/onlinecarnivals-site.
190. (13 November 2026) Jordan said "lest get athlewtics to nearly ready like swimming,. then get cross country to the same level as the others. Go": athletics main gets the app and the landing page Athletics buttons open /athletics/ and /athletics/parents/ again (replaces the stop-gap in 188). Done the same day.
189. (13 November 2026, cross country decision 5) Jordan approved darker dashed lines and outlines (--lt-line rgba(20,32,63,.5) light, rgba(255,255,255,.4) dark) and said all three carnival apps should be similar. Built as Swim Opt 2.29.
188. (13 November 2026) Jordan said "staging": the landing page's Athletics buttons open athletics staging (/athletics/staging/ and /athletics/staging/parents/) until athletics main has the app.
187. (13 November 2026, answers question 90) Jordan said "yes change": the Announcer "In the water now" label is navy in the light theme. Built as Swim Opt 2.28.
186. (13 November 2026) Jordan said to do 2.22 (decisions 171, 172), 2.23 (slip reader, problem 24) and 2.25 (job screens, S1.46 version 4) together, plus more items Jordan is adding. Wait for Jordan's "Go" before building any of it.
185. (13 November 2026, built in Swim Opt 2.27) Jordan picked S1.47 option B for the landing page runner dot: a thin chequered finish line at the right end of each lane; the dot keeps its speed, crosses the line (the line flashes yellow) and fades as it runs off the lane edge. It never stops under Staff sign in. No dot or line under reduced motion. Sample: design/S1.47-landing-runner.html. Not built.
184. (12 November 2026) Change year shows only on Choose your job and the Carnival Organiser screen (Organiser PIN), and while a past year is open. Not on job screens. Swim Opt 2.26.
183. (12 November 2026, answers question 88) Keep the yellow runner dot that runs once along each house points bar (parents page and House points screen), still under reduced motion.
182. (12 November 2026, answers question 87) The yellow ticker shows on the parents page and the PIN, Which carnival and Choose your job screens. Not on the job screens.
181. (12 November 2026, answers question 86) Build the whole S1.46 version 4 look before the February carnival, in time for the practice sit-down: Swim Opt 2.24 (parents page and PIN screens), then 2.25 (job screens).
180. (12 November 2026) Jordan said "Version 4 OK": S1.46 version 4 is approved as the look for the redesign (parents page, app PIN and job choice screens, and every job screen), including the calls Claude made for screens without a note. Not built; the build waits on questions 86 to 88.
179. (12 November 2026, answers question 89) Jordan's picks on S1.46, screen by screen. Use new as drawn: parents page (home, one event, all events, houses, find a swimmer), app PIN screen, Recorder. New with changes: every other job screen keeps the navy CCAS header; the Marshal Go button is much bigger (about 104 px tall, up to 260 px wide); the Time Slips camera button keeps its navy inside (with a dashed yellow edge); Which carnival puts an oval around the chosen year; Choose your job on a Mac (mouse or trackpad, not under reduced motion) gets the landing lane effects (slide in, name scramble, navy fill, number flicker, runner dot); the PIN, Which carnival and Choose your job screens keep the brand bar. Drawn as S1.46 version 4. Not built.
178. (12 November 2026) Jordan said "evrything looks great" to S1.46 parts A and B (the parents page, and the app PIN and job choice screens). Not built.
177. (12 November 2026) Jordan said "Keep both": the landing page keeps the darker light-theme Cross Country green (#15783e) and the lanes drawn above the pointer glow.
176. (12 November 2026) Jordan said "Yes, fix all four" to the landing page fixes (small screens, light "MARKS.", Athletics hover text, focus rings). Built in Swim Opt 2.21.
175. (12 November 2026) Selling to other schools and the multi-school work are parked. Testing the apps comes first.
174. (12 November 2026) The business is planned to be called "On Your Marks". Name and trade mark searches still to do.
173. (12 November 2026) Jordan bought the domain onlinecarnivals.au from Crazy Domains. Addresses use paths: onlinecarnivals.au/swimming, /athletics, /crosscountry.
172. (11 November 2026, answers question 85) The timer prints races over 99 as "LANE MODE 1/105". The race is always the number after the "/"; the number before it (for example "2/105") is ignored. The reader should read races 100 and up (problem 23). Not built yet.
171. (11 November 2026, answers question 84) Jordan said "yes do that": on the parents page with names on, when two swimmers share a first initial and surname, those two show the first two letters of the first name ("Le Bell", "Lu Bell"); all other names stay first initial and surname. Not built yet.
170. (10 November 2026) Jordan said "Yes, build 2.20": when the slip reader's two readings disagree on the race number, read the LANE MODE line again close up to settle it (Swim Opt 2.20).
169. (10 November 2026, answers question 83) Jordan said "ok" to S1.45: build it as Swim Opt 2.19.
168. (10 November 2026, answers question 81) Jordan said "J Dennis and start off": when the Organiser turns names on, parents see first initial and surname (J Dennis); names start off, and with names off parents see place, house and time with "Swimmer" in place of the name. Record holders follow the same choice ("A swimmer" when off). Replaces decision 149's first name and surname initial for the parents page. Check media consent (question 68) before turning names on.
165. (10 November 2026, answers question 79) Jordan said "GO": the parents page parts missing against athletics are built as Swim Opt 2.19, drawn first as S1.45 (Organiser section 9 Parents page).
166. (10 November 2026, answers question 80) With "show before final" unticked, only Final events (every heat in) leave the server; Times checked is not the rule (143).
167. (10 November 2026, answers question 82) Six tick boxes, all ticked to start: House points, Points by age group, Event results, Find a swimmer, Age champions, Records broken.
160. (9 November 2026, answers question 75) The primary carnival is separate from the secondary carnival: its own day, results and house points. The age on and off setting (S1.44) chooses the ages for each carnival.
159. (9 November 2026, answers question 73) Jordan said "Yes, fix it": any place taken off after "fewer places confirmed" clears it, so the Place Judge confirms again with Next race. Built as Swim Opt 2.17.
158. (9 November 2026) Jordan said "Yes, build 2.16": Place Judge Start again clears "fewer places confirmed"; Undo last brings the places back and the judge confirms again. Built as Swim Opt 2.16.
157. (9 November 2026) Jordan asked for the running version in the yellow Carnival Organiser badge and chose: same line, smaller and lighter ("CARNIVAL ORGANISER v2.15"), Organiser only. Hidden below 900 px so the approved iPad portrait header does not change. Built as Swim Opt 2.15.
156. (9 November 2026, answers question 72) The photo slip "Replace the Race N slip?" box adds the same sentence. Built as Swim Opt 2.14.
154. (8 November 2026, answers question 70) Multitimer places skip any lane the Recorder has marked DNS, DQ or No time; the places go to the next lanes in tap order. Worked out live, so taking the mark off (Use slip) gives the place back. Once the Place Judge changes the places, the judge's places stand. Built as Swim Opt 2.12.
153. (8 November 2026) Jordan approved Swim Opt 2.11 ("Yes, build 2.11"): late multitimer sends merge like photo slips and save times use the server clock. Check 3's fix (old re-swim sends ignored) added as the same kind of fix, no look change.
152. (4 November 2026, answers question 69) The Marshal's name list opens downwards for lanes 1 to 4 and upwards for lanes 5 to 8, on every device (Swim Opt 2.10). An upward list stays clear of Next heat and New race.
151. (Withdrawn 4 November 2026, Jordan tried it and asked for it to be undone) The Marshal's name list: a full-screen panel on a phone; on an iPad or MacBook it opens upwards when there is more room above.
148. (3 November 2026) Parents get a look-only results website on their phones (Swim Opt 2.8, design S1.43). Results show once every heat of an event is in.
149. (3 November 2026, Claude's call for privacy) On the parent site names are first name and surname initial, only swimmers who are in a heat, and nothing shows until parent results are turned on. Start lists and times of unfinished events are in the page's data with short names, but are not shown.
150. (3 November 2026) The parent site link is https://hammerpest.github.io/ccas-swimming-carnival/parents/. Parent results stay on with the made-up day so Jordan can look; after tools/simday.py undo the page shows "No results yet" until the carnival.
147. (3 November 2026) New timing equipment is organised: a Swiss Timing Quantum Aquatics timer (with harness and printer) and a Colorado Infinity start system plugged into the Quantum's start input. The app still takes times from a photo of the printed slip. When the order arrives and is tested, Jordan sends a sample slip from it and the slip reader is checked against it (question 30). A direct data link from the Quantum to the app is not planned.

## 4. Rules and constraints

### 4.1 Technical
- Cross country reference uses Claude's shared store, which does not work outside Claude. Swimming uses Supabase with a swappable storage layer so it can start in Claude with made-up data.
- Only people with the PIN read data; only the organiser changes settings and the student list. Names stay private.
- Age-as-at date 31/12/2026.
- Layouts: iPad landscape 1180 x 820 and portrait 820 x 1180; MacBook Pro 14 at 1512 x 982; phone 390 x 844. Touch targets 48 px or more.
- Several devices on the same job must not overwrite each other: live updates, a lock per heat, "Being entered by another device".
- Race number counter must be shared and safe when two marshals send at once (no repeats, no gaps), and must never go backwards or restart during the day.
- Time entry goes through one input step that accepts typed times and photographed times, matched to a race number and lane.
- Time Slips phone must keep photos when offline and send them later.
- Results lock: when locked, every job can look but nothing can be changed until the organiser unlocks.

### 4.2 Branding
- Logo: navy #1d3160, grey #989a9b. Primary: #1d3160, #2f50a3, #0989b8, #5ebeeb. Accent: #ffc907, #f15627, #a7b463.
- Houses: Bradman #c8302a (red), Jackson #23824a (green), Newcombe #2f5fc4 (blue). Subtle, house letter in the dot.
- Medals: gold #d4af37, silver #c0c4ca, bronze #cd7f32. Motto: Nihil sine Deo. Fonts: Red Hat Display (headings), Red Hat Text.

### 4.3 Writing style (chat, files, app text)
- Australian spelling. Simple, direct language. No em dashes (en dashes fine in ranges). No emojis. Avoid Jordan's banned words.
- Money in AUD, rounded to the nearest dollar.
- Number every design change S X.Y (S1.42 is reserved for the HY3 export panel; S1.43 is the parent site; S1.44 is the age groups setting; next new one is S1.45). The working app is numbered Swim Opt 1, Swim Opt 1.1 and so on (Claude Code builds started at Swim Opt 2.0; next is Swim Opt 2.19).
- Use the 620 test students for all testing and demo data (80).
- Ask outstanding questions each time. Remind Jordan of the handover routine when a chat gets long.
- Update PROJECT-STATE straight away after any decision and save it to Project Knowledge with today's date and a version letter.

### 4.4 School data
- Check with the principal or ICT before loading real student data into any hosted tool.
- Check newsletter permissions before naming students publicly.

---

## 5. Current problems

26. SOLVED by Swim Opt 2.30 (16 November 2026; cause: Supabase's limit of 5 presence updates in 30 seconds per device; the app now sends at most 4, rejoins a closed channel by itself and reads every table again; to confirm on staging in Jordan's solo run). (15 November 2026, half-day simulation, finding 1, Must fix) Live updates stop: the server closes the private "carnival" channel on the Recorder, Marshal and Organiser 15 to 25 seconds after they save something; the app only handles "subscribed", so it never rejoins, and the header still says "Online, all sent". The Recorder then sees no new races, the Marshal badge shows an old race number, and the Organiser's results and Clear practice data use an old copy. A reload fixes it until the next close. The phones did not lose it.
27. SOLVED in the app by Swim Opt 2.30 (16 November 2026): the phone now merges a late send with the server's copy at the moment it sends. The run's log shows the Recorder's typed save reached the server about 2 seconds before the phone's send, yet the server kept the multitimer time; the same docs on a local copy of 01-setup.sql keep the typed time, so staging's trigger may be older than the file. Jordan's read-only check (SETUP.md section 6) settles it. (15 November 2026, half-day simulation, finding 2, Must fix) A multitimer send that waited on the phone (no signal) replaced a time the Recorder had typed in the meantime, with no "Slip differs" note (race 43). Problem 20 was meant to be solved by 2.11; it may need the Recorder's save to be confirmed first.
28. SOLVED by Swim Opt 2.30 once Jordan runs the 2.30 01-setup.sql on staging (16 November 2026): one server call, public.clear_practice. (15 November 2026, half-day simulation, finding 3, Should fix) Clear practice data deletes one record at a time from the Organiser device's copy; closing the page within seconds left 33 races, 21 photos and race number 53 on staging. The other 8 findings are in work/half-day-sim-findings.md.

25. (13 November 2026) The school network's Fortinet web filter (FortiGuard DNS) blocks onlinecarnivals.au: the Mac on school Wi-Fi gets the "Fortiguard SDNS Blocked Page" certificate for every page there (swimming, athletics, the landing page), while github.com works. Staff devices on school Wi-Fi (practice sit-down, run-through) cannot open the apps at the new address until ICT allows the domain. Phones on mobile data, and Mingara's own network, are not affected by this filter. See question 91.

1. SOLVED (2.13, 2.14): Supabase staging project set up and used by both links. The live project for real names is still to come (step 9).
2. HY3 layout (decision 100) must match Jordan's sample: team code, athlete ID, date format, event codes and seed times.
3. SOLVED (79): organiser way in.
4. SOLVED in Swim Opt 1: "Already selected" and the Recorder lock use live presence, released on New race or Back and automatically when a device drops out. Test on real iPads (step 7).
5. SOLVED (28 October 2026): design doc updated.
6. The slip reader is built from a simulated sample (decision 110, 2.20 to 2.24). It still needs real Swiss Timing slip photos to be tuned and tested (question 30), and must be easy to adjust if the timing system changes.
7. Slip photos are stored in a private Supabase bucket "slips" (one photo per race, resized on the phone). Still to check: a full carnival's photos (about 120) fit the free plan, at the school run-through (step 4).
8. Records file layout not known until Jordan sends the list (71).
8b. Each age champion is out of 6 individual races (5 age races plus the 200 m freestyle, decision 72).
9. SOLVED in Swim Opt 1: phone home is a 2 by 2 grid plus full-width Announcer and Carnival Organiser tiles.
10. PROJECT-STATE.md keeps one file name in the repo; the date and version letter are at the top. A second save on the same day takes the next letter.
11. PARKED (76). Parent link clashes with decisions 6 and 7: only people with the PIN read data, names stay private, real names need principal and ICT approval, and students without media consent must never show publicly.
14. NEW (decision 95): keeping every year's student names and results goes further than the privacy summary (which says the list can be deleted after the carnival). The privacy summary must be updated and approved by the principal and ICT (question 1) before real names go in. Records holders' names were already kept.
12a. SOLVED by Swim Opt 2.0 (Supabase and GitHub Pages): helpers no longer need a Claude account.
15. SOLVED by 101 (28 October 2026): baseline/ was shot on a different machine. On Jordan's Mac, text is smoothed differently, so every screen is 0.25% to 3.71% off, even for the untouched Swim Opt 1.5. Check 1 cannot pass here against baseline/ as it is (question 50).
16. (3 November 2026) The job review's must-fix items: built in 2.7 (2.33) except A15 and A17 (need a design), A14 (dropped by 142) and A16 (nice to have). A5's non-app parts (signal test, offline copy of the page) are still open.
17. NEW (3 November 2026): GitHub Pages and phone browsers keep old files for up to about 10 minutes, so a phone may run the old version straight after a push. Close and reopen the tab before testing.
18. NEW (3 November 2026): Claude in Chrome cannot shrink the window below 500 px and its screenshots time out on this page (141).
19. SOLVED by 152 (4 November 2026): the Marshal's name list opens down for lanes 1 to 4 and up for 5 to 8 (Swim Opt 2.10). Jordan approved it.
24. (10 November 2026) A real phone photo of a photocopied slip (tests/slip-photo-2.jpg) reads as noise: the speckled grey background becomes black dots in the black-and-white step, so no line is found. Fix planned as Swim Opt 2.21 (version l).
22. (10 November 2026, found by check 3 on 2.20, already in 2.19) A race 10 slip with wider spacing, tilted, can read as race 19 in both readings with confidence (a slashed zero read as 9) and is then accepted. On the right screen race (10) the phone would say "Wrong slip?"; only if the screen is on race 19 would it be saved there. To look at with real Quantum slips (question 30).
23. (10 November 2026, check 3 on 2.20, already in 2.19) Races 100 to 120 are always refused: "1/100" reads as "1.100". Safe (the photo is asked for again), but every slip from race 100 on needs typed times. Decision 172 (11 November 2026): the slip prints "1/105"; fix to read races 100 and up.
20. SOLVED by Swim Opt 2.11 (8 November 2026, 2.37): a multitimer send saves the race's times and finish places whole, without the server merge that photo slips get. If the phone sends late (no signal at the far end) after the Recorder typed a time or marked DNS, DQ or No time, the Recorder's work is replaced, against decision 136. The "Replace the results?" box only sees what the phone already knew. Fix: send multitimer times through the same merge as photo slips (phone and server). No look change.
21. SOLVED by Swim Opt 2.11 (8 November 2026, 2.37): each saved record's time (updated_at) is set by the phone's clock. Only the parent page uses it (to tell if anything changed), so a slow phone clock or two saves in the same instant can hold back a parent update until the next save. Fix: a small server trigger that stamps the server's clock. No look change.
12. PARKED with 11. Supabase free plan allows 200 live connections. A parent page should poll every 30 to 60 seconds instead of holding a live connection, or be kept separate.

---

## 6. Unresolved questions (ask Jordan)

Ask now (asked 21 November 2026, no answer yet):
- (Closed by 201) 99. (Swim Opt 2.31) Start a new carnival works on the carnival it is pressed in: it keeps that carnival as its own past year (for example 2027 Primary) and moves only that one to 2028. The other carnival is kept and moved when its own Start a new carnival is pressed. (The S1.49 page said "keeps both".) OK, or should one press keep and move both?
- (Closed by 200) 98. (S1.49 version 3) OK to build the running carnival as drawn: every job PIN opens the running carnival; the Organiser switches it with the morning question (on the other carnival's date) or the button in 1. Carnival details; it never switches by itself. This also answers question 95.
- (Closed by 197) 94. Card style.
- (Closed by 198) 96. Same PINs.
- (Closed by 199) 97. Same day at the same time.
- 92. (from version d) Problem 27's read-only check: Jordan reran the 2.30 SQL before the check, so it can only show the server is right now. Suggested: close it, unless the solo run shows a typed time replaced.
- 93. (check 3 on 2.30) Keep or change, each a visible change: (a) the phone Place Judge needs a scroll for Start again while the two-judge note shows; (b) the phone toast "Another Place Judge changed the places for Race N." wraps to 3 lines; (c) Time Slips still says "Replace this slip with a new photo" when the Recorder typed the race.
- (Closed by 181) 86. (12 November 2026, S1.46) How far should the landing look go: parents page only, parents page and PIN screens, or every screen? Suggested: parents page and PIN screens before February; job screens after the carnival.
- (Closed by 182) 87. (S1.46) The yellow ticker: parents page yes, app PIN screens yes, job screens no?
- (Closed by 183) 88. (S1.46) Keep the runner dot that runs once along each house bar?
- (Closed by 179) 89. (S1.46) The job screens: keep the navy CCAS header (as drawn) or give it the landing brand bar?
- (Closed by 172) 85. (10 November 2026) How does the timer print a race number over 99, for example race 105: "LANE MODE 1/105", or something else? The reader refuses every slip from race 100 on (problem 23); the made-up day had 110 races. A photo of a slip from race 100 or later (from the new Quantum when it arrives) would settle it.
- (Closed by 171) 84. (10 November 2026, seen in check 2) With names on, two swimmers with the same first initial and surname look the same (made-up data: Levi Bell and Lucas Bell are both "L Bell" in the 15 boys). Their houses and times still differ. Keep as is, or show two letters of the first name only when two names clash (for example "Le Bell" and "Lu Bell")?
- (Closed by 169) 83. (10 November 2026) Design S1.45 (https://claude.ai/artifact/2yzUeX8uMwzpZtsdcfPUvS): OK to build as Swim Opt 2.19?
- (Closed by 165) 79. (10 November 2026, 2.45) Parents page plan: build the missing parts as Swim Opt 2.19 (names choice, server holds back unfinished results, show before final tick, Organiser section 9 with switch, ticks and copy link, test mode, tests), drawn first as S1.45?
- (Closed by 166) 80. (10 November 2026) When "show before final" is not ticked, which results leave the server? Suggested: only events where every heat is in (Final, the rule the page already uses), since Times checked is optional (143). The athletics rule (Recorder ticked checked) would hold back most swimming races.
- (Closed by 168) 81. (10 November 2026, rewritten in version b) Jordan wants names as first initial and surname ("J Dennis") instead of first name and surname initial. To confirm: (a) are names still off until the Organiser turns them on (the athletics default)? (b) A full surname is easier to search than a first name and initial, and it changes decision 149; OK with that, given the consent check (question 68) and the approval wait (question 1)? (c) With names off, parents see place, house and time, with "Swimmer" in place of the name.
- (Closed by 167) 82. (10 November 2026) The tick boxes: six (House points, Points by age group, Event results, Find a swimmer, Age champions, Records broken), all ticked to start, so the page looks as now once turned on?
- (Closed by 163) 78. (9 November 2026, after 161) Primary 4 x 50 m relays: what groups? For example one group per age (8 & under to 12), or Junior primary (8 to 10) and Senior primary (11 and 12), or one Open primary relay?
- (Closed by 160) 75. Primary and secondary together or separate?
- (Closed by 161) 76. Which races do primary students swim?
- (Closed by 162) 77. Where do primary results go?
- 74. (9 November 2026) The HY3 test file has never been opened in Meet Manager. Who can import it: Jordan, the person who runs the primary carnival in Meet Manager (they made the 2.29 sample), or the HRIS convenor who receives the file? Best is the HRIS convenor, importing into a copy of their own HRIS meet, because the app uses its own event numbers (1 to 74) and Claude does not know if Meet Manager matches entries by event number or by distance, stroke, sex and age. Their answer settles the repeated D1 lines, event numbers and age ranges (0–14, 18–109) in 2.30.
- (Closed by 159) 73. (9 November 2026, from check 3 on 2.16) After the Place Judge confirms fewer places (for example 2 of 4), removing a place with Undo last or by tapping a placed lane keeps the "fewer places confirmed" flag, so the race stays done with only 1 place. Same as before 2.16. Clear the flag on any place removed, so the judge confirms again (small fix, no look change), or keep as is?
- (Done 3 November 2026) Run the 2.7 supabase/01-setup.sql on the staging project.
- (Closed by 142, 143) 63. Swap check and records on swapped times.
- (Closed by 144) 64. A swimmer with no time.
- (Closed by 145) 65. Runner up beside joint champions.
- (Closed by 146) 66. Untapped equal times in a heat stay a tie.
- (Closed by 146) 67. The 2.7 list.

- (Closed by 154) 70. When the Recorder has marked a lane DNS, DQ or No time, or typed a time, and a multitimer send then arrives, the time is kept but the multitimer's places still replace the Place Judge's. A DNS lane can show a place, and the judge-order rule can move times between swimmers (pink) until the Recorder picks Use slip or Keep typed. Keep this (the race stays at To check), or leave lanes marked DNS, DQ or No time out of the multitimer's places?
- (Closed by 155) 71. The "Replace the Race N results?" box says the multitimer times "will replace them", but typed times and DNS, DQ or No time are now kept (as with photo slips since 2.7). Change the words (app text, needs Jordan's OK), for example "Typed times and DNS, DQ or No time are kept for the Recorder to check"?

- (Closed by 156) 72. The photo slip box "Replace the Race N slip?" says "This photo will replace its times." but, since 2.7, typed times and DNS, DQ or No time are kept there too. Add the same sentence as the multitimer box (decision 155)?

Still open (Jordan will send or answer later, 28 October 2026):
- 36. Records list, including relays and the 200 m freestyle (decision 99). Jordan uploading later.
- 30. (Partly answered, decision 110: the layout, from a simulated sample.) Still wanted: a few photos of real slips, now from the new Quantum timer (decision 147) once it arrives and is tested, to tune the reader.
- (Closed by 152) 69. How should the Marshal's name list work after 2.9 was undone?
- 68. (New, 3 November 2026) Students without media consent: on the parent site, hide their name (show "Swimmer"), leave them out, or show everyone as first name and initial? This needs a consent column in the student list. Ask before the parent link goes out with real names.
- 1. Principal and ICT approval for real names in Supabase (now also covers the parent site, 2.34) (privacy summary still to send; it now needs updating to say each year's names and results are kept, decision 95). Later.
- (Closed by 130) 2. Confirmed carnival date.
- 3. Sample HY3 file from the next level (decision 100). Layout answered (2.29, version d). The 5-digit and 3-digit numbers are made by the app at export (132).
- 55. Check 3 found low contrast in the dark theme (white on the green and red buttons, house dot letters), the bronze medal and NEW RECORD tag, and several tap targets under 48 px (2.17). All were already in the approved look. Fix them (a design change, S1.39, needs Jordan's OK) or keep as is? Options drawn (2.18). Colour: Option A chosen (109). Tap sizes: yes (111). Closed.
- (Closed by 115) 56. The slip reader cannot see what is not in the photo (a fully covered lane, a pen stroke that changes a digit, a torn race digit). Each is covered by another safeguard (2.21). Accept these, run check 3 a fourth time on the last fixes, or both? Real slip photos at the pool remain the best test (question 30).
- (Closed by 117) 57. A faded race digit can make a slip read as another race (23 read as 3). Safe in the normal flow; a risk only if the phone has gone back to that earlier race. Option: when a race already has a slip, a new photo asks "Replace the Race 3 slip?" first. Add that, or accept as is?
- (Closed by 118) 58. Check 3 has not passed the reader in five runs; the remaining cases (two slips in one photo, all flagged yellow) need the Recorder to look at the photo. Accept 2.1 as it is (it is on main), or keep working on the reader? Real slip photos at the pool remain the best test (question 30).
- (Closed by 120) 59. Jordan's annotated slip says ignore the clock numbers (09:19:41.700). The reader never uses them as times, but uses them quietly as a check (stop minus start should equal the time; a mismatch makes the lane yellow, and helps spot a second slip). Keep the check, or ignore the clocks completely?
- 39 (parked, 76). Parent live link. Ask again only if Jordan brings it back.
- (Closed by 107) 54. Repo public or private? Free GitHub Pages needs a public repo. Everything in it is made-up data, but the test PINs (1111 and so on) are visible in these notes, so anyone could open the staging data. Private needs GitHub Pro (about $6 AUD a month). Suggest public now; change all six PINs before any real names go in.

Closed: question 52 (106); questions 51 and 53 (102, 103); 4-digit PINs (104); home screen name (105); question 50 (101); question 49 (98); question 3 file type (100, sample still wanted); questions 44 to 48 (decisions 90 to 94); question 42 (decision 86, design canvas complete); question 43 (83); question 41 (81); questions 40 and 6 (77, 79); board reviews (78); question 38 (73 to 75); questions 34, 35, 37 (69, 70, 72); question 22 (42); Recorder gaps (43 to 47); reset check (48); questions 23 to 29 (49 to 55); question 31 and review answers B, C, D (57 to 60); questions 32 and 33 (62, 63); HRIS Team List name (64); records rules (65 to 67). All Marshal and Place Judge questions closed (14 to 41).

---

## 7. Exact next steps

43. (Done 21 November 2026) Swim Opt 2.31 tried on staging (all working) and pushed to main. Try it: Carnival Organiser, Add a carnival for 2027 (Primary), open it, Make 2027 Primary the running carnival, sign in a phone with a job PIN (it opens Primary), then make Secondary running again.
41. NOW (21 November 2026, decision 196): Jordan saves the staging PINs on the Mac, once. Open Terminal, then type: cd "SWIM 2027- App/ccas-swimming" and press Return; then python3 tools/set_staging_pins.py and press Return. Type each job's PIN when asked (nothing shows while typing) and press Return. It says "Saved to ...". Only needed before Claude runs tests/supabase_live.py; the solo run does not need it.
42. NEXT: Jordan's solo run on real devices on the staging link (https://onlinecarnivals.au/swimming/staging/), before the practice sit-down (step 29). Off school Wi-Fi (problem 25). Close and reopen the tab on each device; the Organiser badge says v2.30. (1) MacBook, Organiser: Clear practice data; how long does "Clearing..." stay (should be a second or two)? (2) iPad Marshal, iPhone Place Judge then Time Slips, MacBook Recorder. (3) About 6 races: a photo slip, a multitimer race, a time the Recorder types. (4) Every header: does "Reconnecting" show, for how long, and does it clear by itself? (5) Leave the Recorder and Marshal open with no reload for a few hours, then send a race: does the Recorder see it, is the Marshal badge right? (6) iPhone Place Judge: does the bottom bar cover Go to race or Start again (195)? (7) Flight mode on Time Slips, send, flight mode off: does it go? (8) Real Quantum slips if any (question 30). (9) Clear practice data again and time it. Jordan reports OK or what went wrong (screenshots help); Claude records it in a new dated PROJECT-STATE and plans fixes as Swim Opt 2.31 on (checks 1 to 3, Jordan's OK for any visible change).
40. (Done 16 November 2026: SQL run, 2.30 on staging and main; the read-only check's result was not seen) Jordan (a) runs the 2.30 supabase/01-setup.sql on the staging project (SETUP.md section 6), (b) runs the read-only check there and sends Claude the result (problem 27), (c) says when to push Swim Opt 2.30 (branch claude/sim-fixes-52b430) to staging, then main. Then Jordan's solo run on real devices (step 29), watching for "Reconnecting", the Recorder staying live all day, and the Place Judge bottom bar (195). The PIN question was answered by 196 (21 November 2026).
39. (Done 16 November 2026: Jordan picked all 11; built as Swim Opt 2.30) Jordan reads work/half-day-sim-findings.md (11 problems: 2 Must fix, 5 Should fix, 4 Nice to have) and picks what gets fixed and when. The two Must fix items (problems 26 and 27) come before Jordan's solo run on real devices and the practice day (step 29). Any fix is a new Swim Opt (2.30 on) through checks 1 to 3. Also decide whether the test scripts get the new staging PINs (kept out of the repo) or staging goes back to the test PINs.

Done: Swim Opt 2.7 on both links (3 November 2026: the job review's must-fix list, 2.33). Swim Opt 2.6 (phone Place Judge and Announcer, no Dead heat). Swim Opt 2.0 (port, Supabase, GitHub Pages); Swim Opt 2.1 (Option A colours, 48 px tap sizes, slip reader, Slip added ticks, slip photo on the Recorder, Replace slip box, odd slips sent in yellow); Swim Opt 2.2 (change marshalling after sending, job order); Swim Opt 2.3 (multitimer); Swim Opt 2.4 (multitimer fixes, screen stays on, confirmed on Jordan's iPhone 30 October 2026). All on both links; checks 1 to 3 passed for each.

1. (Done 30 October 2026) The iPhone screen stays on during a long multitimer race (decision 128). Still to do: fix Claude in Chrome (restart Chrome or the extension) before the next check 2.
2. (Done 2 November 2026) Jordan tested Swim Opt 2.4 on the site: all working. Any later changes as Swim Opt 2.5 and on.
3. Real slip photos (question 30), from the new Quantum timer once it arrives and is tested (decision 147): photograph a few slips (one with an empty lane, one with a DNS or DQ, one over a minute) and tune the reader. Check the new slip layout matches decision 110.
4. Try the app on real iPads and a phone at school: two marshals, two Recorders, the phone losing signal, reader speed on a real phone.
5. (Done in 2.2) Small known items.
6. When the records list arrives (question 36): load it in Carnival Organiser section 6.
7. NEXT: HY3 export (2.29, 2.30). Part 1 done: the writer and a test file. Jordan imports SWIM 2027- App/CCAS test HRIS 2027.hy3 into Meet Manager and reports what happens. Then part 2: the export panel (design S1.42, Jordan's OK first).
8. Privacy summary: update for kept years (problem 14) and send to the principal and ICT (question 1). Real names only once approved.
9. Before real names: make the live Supabase project (SETUP.md), point main at it, change all six PINs (decisions 107 and 108).
10. (Done 2 November 2026, decision 130) Carnival date: Wednesday 3 February 2027. Enter it in Carnival Organiser (date and Date confirmed tick) on the live project once it exists (step 9).
11. Staff run-through in term 1, on the live site (140). Wake the free Supabase project the day before (it pauses after 7 days unused). Clear the practice data afterwards (A7).
12. (Replaced by 15) Jordan tests Swim Opt 2.6 on the staging link on an iPhone (Place Judge and Announcer upright and sideways). Then push to main.
13. (Done 3 November 2026, 2.33) Swim Opt 2.7 (146), no look change, checks 1 to 3 as always:
   - Rules: 143 (Times checked optional, a heat is done when times or statuses and places are in), 144 ("No time" status with participation points), 145 (no runner up beside joint champions), 138 on the HRIS list (every tied swimmer).
   - A1: "Cancel this race (not swum)" for the Recorder and Organiser (135); "Re-swim this race" keeps the number and clears places and times (134); Organiser "Set next race number" (forward only).
   - A2 (a place change after Times checked sends the race back), A3 (136: typed times win, "Slip differs"), A4 (practice buttons for the organiser only), A6 (real CSV download and a full backup file with restore), A7 (140: Clear practice data), A9 (all 74 groups on the HRIS list, "Not swum" for a group with no swimmers), A11 (Announcer read list tied to the carnival, cleared on Sign out), A12 (139: In the water now = first sent heat with no places or times), A13 rest (Undo puts back a removed place; confirm Start again).
   - A5 app parts: the photo queue waits for a signed-in job and never drops a slip; "Waiting to send" shows the real queue; "Sent" only when sent.
   - B1 (open on the first race that still needs work), B2 (keep the Marshal's unsent lanes on the device).
   - Later, with a design and Jordan's OK: A15, A17, B3, B6, and an offline copy of the page.
15. NOW: (SQL run and 2.7 pushed to main, 3 November 2026.) Jordan tries 2.7 on either link:
   - the Place Judge and Announcer on an iPhone;
   - Clear practice data;
   - a full backup and restore.
   Close and reopen the tab first (problem 17).
16. (Done 4 November 2026) Jordan's iPad now reaches the app and the parent page. No app change needed.
17. (Done 9 November 2026, undone with tools/simday.py undo) Jordan looks at the made-up carnival day on either link (Announcer 5555, then Full results and Houses; Organiser 9999 for the HRIS file and backup). When finished, tell Claude to run ../.venv/bin/python tools/simday.py undo.
18. (Done 3 November 2026) Jordan ran supabase/03-parent-results.sql in the Supabase SQL Editor (paste it all, Run). Then the parent page shows the made-up day. Do not send the link to parents until question 1 (approval) and question 68 (media consent) are settled and the made-up day is undone.
19. (Closed 4 November 2026) Swim Opt 2.9 undone. See question 69.
20. (Done 4 November 2026) Jordan approved Swim Opt 2.10; pushed to main the same day.
21. (Done 8 November 2026) Swim Opt 2.11 on both links (2.37); the 2.11 01-setup.sql has been run on the staging project.
22. (Done 8 November 2026) Swim Opt 2.12 on both links (2.38); both SQL files run on the staging project and checked.
24. (Done 9 November 2026) Swim Opt 2.13 pushed to staging and main (9620054), checks 1 to 3 passed.
25. (Done 9 November 2026) Swim Opt 2.14 pushed to staging and main (cf56279), checks 1 to 3 passed.
26. (Done 9 November 2026) Swim Opt 2.15 pushed to staging and main (44e9f10), checks 1 to 3 passed.
27. (Done 9 November 2026) Swim Opt 2.16 pushed to staging and main (f92443d), checks 1 to 3 passed.
28. (Done 9 November 2026) Swim Opt 2.17 pushed to staging and main (4c260d8), checks 1 to 3 passed.
32. (Done 10 November 2026, version h: 39 of 39 pass) bring tests/supabase_live.py up to date with the current app (its flow and Time Slips offline steps date from Swim Opt 2.0, 28 October; 12 checks fail for that reason, version g). No app change. Also keep the staging settings (config) through its reset, or put them back after.
31. (Done 10 November 2026 except 31.4) Swim Opt 2.19 on both links (bf08a26). Jordan:
   1. (Done 10 November 2026: pushed to staging) says when to push main, after trying it on staging;
   2. after the push, runs the new SQL on the staging project: open supabase.com and sign in; open the project ccas-swimming-staging (Sydney); in the left menu click SQL Editor; click "+ New query" (always a new one: a saved query keeps its old text); open supabase/03-parent-results.sql from the ccas-swimming folder in TextEdit, press Cmd+A then Cmd+C; click in the query box and press Cmd+V; click Run; it should say "Success. No rows returned". This also does next step 30's re-run;
   3. tries it: Carnival Organiser 9999, 9. Parents page, turn it on, open the link on a phone; then turn names on and off. Turn the page off again afterwards (the link is not for parents yet: questions 1 and 68);
   4. opens the privacy summary and accepts or rejects the four suggestions (each card has a tick and a cross).
   Claude then runs tests/supabase_live.py on staging (about 25 sign-ins; leave 20 minutes between runs).
30. (Covered by 31.2) (Swim Opt 2.18 pushed to staging and main, 9 November 2026, e793adf.) Jordan runs supabase/03-parent-results.sql again on the staging project (Supabase, SQL Editor, paste it all, Run) so the parent page knows the carnival level. Then tries 2.18 on either link: Carnival Organiser 9999, 3. Program, choose Primary, then 2. Students, Load the 620 test students, then the Marshal (1111). Close and reopen the tab first. Set Secondary back afterwards, as both links share the staging project and its made-up data is secondary.
23. (Done 9 November 2026, Swim Opt 2.16, 2.42) After Start again on the Place Judge screen, the race no longer counts as done with no places.
14. Before the day, the "to plan" list in 2.31: signal test at Mingara, power, phone settings, paper fallback, job cards and practice. (9 November 2026: Jordan said "Not yet" to making it a checklist with a person and a date.)
33. Domain steps for onlinecarnivals.au (decision 173), in order, each on Jordan's word: push staging and main; make a public repo hammerpest.github.io holding the landing page, Pages on; in its Pages settings set the custom domain onlinecarnivals.au; in Crazy Domains DNS add four A records for @ (185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153) and a CNAME www to hammerpest.github.io, removing any parking records; wait for GitHub's DNS check, then tick Enforce HTTPS; verify the domain in GitHub account settings, Pages; rename ccas-swimming-carnival to swimming (the app then lives at onlinecarnivals.au/swimming/, staging at /swimming/staging/; the old hammerpest.github.io/ccas-swimming-carnival/ link stops working, so send staff the new one); Claude updates the git remote and Jordan's Keychain token for the new repo path; the athletics and cross country sessions rename theirs; check all six landing page links on a phone.
34. Redesign to match the landing page: S1.46 parts A and B OK (178); Jordan's screen picks (179) drawn as S1.46 version 4, approved (180); scope, ticker and dot settled (181 to 183). Build as Swim Opt 2.24 (parents page and PIN screens) then 2.25 (job screens), each on Jordan's word; then plan the build (Swim Opt numbers, new check 1 reference shots). The mock-up layers (theme.css, jobs.css, tilesfx.js) and shooters are in the shared notes folder s146/. Nothing built without Jordan's OK.
38. (Done 13 November 2026, uploaded through github.com) Push the landing page: the hammerpest.github.io repo (folder ../onlinecarnivals-site) has no push token saved. Either Jordan makes a token and enters it once when git asks, or Claude uploads index.html through github.com in Jordan's Chrome.
37. NEXT: Jordan says how to start the athletics updates (first) and their onlinecarnivals.au links, then the cross country look and its links from the landing page. Both are other projects (other folders and repos).
36. (Done 13 November 2026) Jordan runs the new supabase/03-parent-results.sql on the staging project (the name clash rule needs it): supabase.com, project ccas-swimming-staging (Sydney), SQL Editor, "+ New query", open supabase/03-parent-results.sql in TextEdit, Cmd+A, Cmd+C, paste, Run; it should say "Success. No rows returned". Then close and reopen the app tab and check the Organiser badge says v2.27.
35. (Done 13 November 2026, Swim Opt 2.27) One batch with 2.22, 2.23, 2.25, the S1.47 B runner dot on the landing page (185) and Jordan's further items (186). Checks 1 to 3 as always.
29. NEXT: practice sit-down. About 5 or 6 people, each on the device they will use on the day (iPad Marshal, iPhone Place Judge, Time Slips and Announcer, MacBook Recorder and Organiser), run a few races to test and learn. Date and people not set yet. Practice pack (race script and job cards): https://claude.ai/artifact/1cJ2Wc1arDzLCFZMVncqVz (version n). Before: wake the Supabase project if unused for 7 days, close and reopen each tab so every device runs the current version (check the Organiser badge). After: Clear practice data (A7, 140), and note what people found for the next Swim Opt change.

---

## 8. Files and links

- PROJECT-STATE.md in the repo, 21 November 2026 version b (this file; the latest)
- Design S1.49 version 2, Which carnival cards and two carnivals in one year (21 November 2026, approved, decision 197): https://claude.ai/artifact/CfwXdYhjUHPP4QMaSK3Ydp
- Landing page for onlinecarnivals.au: landing/index.html (Swim Opt 2.21; moves to the hammerpest.github.io repo when the domain goes live)
- Job review reports (3 November 2026): side-session notes folder local_3875fa25-d29d-4ed1-9ae2-3c6788ef88db/job-review/ (COMBINED.md and one file per job), outside the repo
- CLAUDE.md (repo rules, how to run and test), HANDOVER.md (original handover), SETUP.md (Jordan's Supabase steps)
- Supabase staging: https://uutmoyqpynfllhacwhok.supabase.co (project ccas-swimming-staging, Sydney)
- Handover package: handover/ in Project Knowledge and ccas-swimming-handover.zip
- Style options canvas: https://claude.ai/artifact/FrNio15kHRpDrY9ifVozzp
- Swim Opt 1 (working app): https://claude.ai/artifact/HwqWg91FJcq2coJe2eyiNA. Source: claude/ccas-swim-opt1.html
- CCAS XC test students 620.xlsx (test student list, decision 80)
- claude/ccas-xc-app-opt13.html (cross country reference only)
- Swimming design doc: https://claude.ai/artifact/HZ925j4FKGWoxwPeJWE6cS
- Design canvas S1.1 to S1.38: https://claude.ai/artifact/XhQHZdJAwjyhP2K27GApn8
- S1.45 parents page and Organiser section 9: https://claude.ai/artifact/2yzUeX8uMwzpZtsdcfPUvS
- Student data summary for principal and ICT: https://claude.ai/artifact/W4ZLx85ckd3h6Y584Yueox
- Jordan's program sheet and sketches: IMG_8474 to IMG_8476 and two screenshots (27 October 2026) in Project Knowledge
