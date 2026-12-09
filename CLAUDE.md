# Warrior-dev: test copies of the Warrior apps

- `/` is the test copy of **Warrior** (Chels-dev-admin/Warrior). `/mini/` is the test copy of **Mini-warrior** (Chels-dev-admin/Mini-warrior, iPhone styling, targets from weight/height/age in Setup).
- **Every requested change goes here first.** Apply it to both `index.html` files unless it's meant for only one app. Push here, let the user test at https://chels-dev-admin.github.io/Warrior-dev/ and /mini/.
- **Only deploy to Warrior and Mini-warrior after the user confirms.** Use `./deploy.sh <Warrior clone> <Mini-warrior clone>`, then commit and push each live repo.
- All three apps share the chels-dev-admin.github.io origin. The code detects a `-dev/` path: test copies use their own localStorage keys (`wgdev-log`, `wg2dev-log`) and cache prefixes (`wdev1-v`, `wdev2-v`), and show a TEST COPY badge. Live apps use `wg-log`/`warrior-v` and `wg2-log`/`warrior2-v`. Never change those live keys, or the user's log disappears.
- Bump the version number in `sw.js` (and `mini/sw.js`) whenever its app changes.
- Before each deploy, push a restore-point branch to each live repo: `backup-pre-YYYY-MM-DD` (tag pushes are refused here). To roll back, reset main to that branch and push.
- Both apps keep automatic backups in localStorage (`<logkey>-autobk`, last 10) and an error log (`<logkey>-errors`), both shown in Setup → Your data. Bump `APP_VER` in both index.html files with each deploy.
- When reporting a finished change, always include the test links (https://chels-dev-admin.github.io/Warrior-dev/ and /mini/) in the completion message; after a deploy, include the live links (https://chels-dev-admin.github.io/Warrior/ and /Mini-warrior/).
