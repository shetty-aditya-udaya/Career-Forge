# Debug Job Notification Tracker in Microsoft Edge

## Working link (use with dev server running)

**URL:** http://localhost:5173/

1. Start the dev server (in a terminal):
   ```powershell
   cd C:\Users\Aditya\job-notification-tracker
   npm run dev
   ```
2. Open in Edge:
   - Run the script: `.\open-in-edge.ps1`
   - Or paste **http://localhost:5173/** into Edge’s address bar.

## Debug in Edge

1. **Open DevTools:** Press **F12** (or right‑click → Inspect).
2. **Console:** Check for:
   - `[Job Tracker] KodNest Premium — dev mode. Router and nav links active.`  
     → App and router loaded.
   - Any red errors → note the message and file/line.
3. **Test links:** Click **Dashboard**, **Saved**, **Digest**, **Settings**, **Proof**.
   - URL should change (e.g. `.../dashboard`) and the page title should update.
   - No full page reload; only the content area changes.
4. **Network:** DevTools → Network. Click a nav link; you should see no new document request, only optional chunk/assets if any.
5. **If a link doesn’t work:**
   - Confirm the URL in the address bar (no `file://`; must be `http://localhost:5173/...`).
   - Hard refresh: **Ctrl+Shift+R**.
   - Clear site data for localhost (Edge → Settings → Privacy → Clear browsing data → Cached images and files, or use Application tab in DevTools).

## Direct links (same origin)

- http://localhost:5173/
- http://localhost:5173/dashboard
- http://localhost:5173/saved
- http://localhost:5173/digest
- http://localhost:5173/settings
- http://localhost:5173/proof

All of these work when the dev server is running. Opening them in a new tab or from the address bar should show the correct placeholder page.
