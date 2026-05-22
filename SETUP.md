# Rozana Fashion Buying Workflow — GitHub Pages Setup

Deploy this as a free webpage hosted on GitHub Pages, backed by your existing Supabase project.

**Time required:** ~10 minutes (you've already done the Supabase part).

You'll do three phases:

1. **Edit `config.js`** with your Supabase URL and ANON key.
2. **Upload to GitHub** as a new repository.
3. **Enable GitHub Pages** so it becomes a live URL.

(Optional Phase 4: connect a custom subdomain like `buying.rozana.in`.)

---

## Phase 1 — Edit config.js

You should already have your Supabase URL and ANON key in your notes. If not, go to Supabase → Project Settings → API and grab them.

1. Unzip this bundle on your computer.
2. Open the file **`config.js`** in any text editor (TextEdit on Mac, Notepad on Windows, Cursor, VS Code — anything works).
3. You'll see this:
   ```js
   window.ROZANA_CONFIG = {
     SUPABASE_URL:      "PASTE_YOUR_PROJECT_URL_HERE",
     SUPABASE_ANON_KEY: "PASTE_YOUR_ANON_KEY_HERE"
   };
   ```
4. Replace `PASTE_YOUR_PROJECT_URL_HERE` with your Supabase URL (e.g. `https://abcxyz.supabase.co`).
5. Replace `PASTE_YOUR_ANON_KEY_HERE` with your ANON key (the long `eyJhbG...` string).
6. **Keep the quotes around both values.** The end result looks like:
   ```js
   window.ROZANA_CONFIG = {
     SUPABASE_URL:      "https://abcxyz.supabase.co",
     SUPABASE_ANON_KEY: "eyJhbGciOiJIUzI1NiIs..."
   };
   ```
7. Save the file.

**Quick local test (optional):** Open `index.html` directly in your browser by double-clicking it. The page should load. Try adding a test item and clicking Submit — if Supabase is wired up right, the test row appears in Supabase Table Editor → submissions. (Opening as a file works for testing; for sharing with the team it needs to be on GitHub Pages.)

---

## Phase 2 — Upload to GitHub

1. Go to **https://github.com** and sign in. (Create an account first if you don't have one — same email as Supabase is fine.)
2. Top-right, click the **+** icon → **New repository**.
3. Fill in:
   - **Repository name**: `rozana-buying-workflow` (or anything — this becomes part of your URL)
   - **Description**: leave blank
   - **Public / Private**: choose **Public** ⚠️ — GitHub Pages on the free plan requires a public repo. (Your Supabase data stays private; only the HTML/JS code is public, which is fine — there are no secrets in it. The ANON key is meant to be public.)
   - Leave all "Initialize this repository with..." boxes **unchecked**.
   - Click **Create repository**.
4. On the empty-repo page, look for the small grey text "...or upload an existing file" — click that link.
5. A drag-and-drop area appears. Open the unzipped folder, **select ALL the files inside it** (Ctrl+A or Cmd+A — including `index.html`, the edited `config.js`, `schema.sql`, `README.md`, `SETUP.md`), and drag them into the upload zone.
6. Scroll down to "Commit changes" and click the green **Commit changes** button.
7. Wait a few seconds for the upload to finish. You'll land on your repo's main page with all files listed.

---

## Phase 3 — Enable GitHub Pages

1. Still in your repo, click the **Settings** tab at the top (gear icon).
2. In the left sidebar of Settings, scroll down to find **Pages** and click it.
3. Under "Build and deployment" you'll see a section called **Source**. The dropdown probably says "None". Change it to **Deploy from a branch**.
4. Just below appears a **Branch** dropdown. Set it to **main** (or `master` if that's what your branch is called) and folder to **`/ (root)`**. Click **Save**.
5. GitHub will take ~1 minute to build and deploy. Refresh the Pages settings page after a minute — at the top you'll see "Your site is live at `https://<your-username>.github.io/rozana-buying-workflow/`".
6. **Click that URL.** You should see the buyer's Fashion Buying Review page.
7. Add a test item, submit it. If it works → you'll get the 3 stage URLs. 🎉

**This is your team's URL.** Bookmark it and share with whoever creates buying submissions.

---

## Phase 4 (Optional) — Custom domain like `buying.rozana.in`

1. In your GitHub repo → **Settings → Pages**.
2. Under "Custom domain", type `buying.rozana.in` (or whichever subdomain) and click **Save**.
3. Go to wherever you bought `rozana.in` (GoDaddy / Hostinger / Cloudflare / Namecheap / etc.) and add a DNS record:
   - **Type**: CNAME
   - **Name** (or "Host"): `buying`
   - **Value** (or "Points to"): `<your-github-username>.github.io.` (yes, with the trailing dot)
4. Save. DNS usually propagates in a few minutes.
5. Back in GitHub Pages settings, check the box **Enforce HTTPS** once it becomes available (GitHub auto-provisions a free SSL cert after DNS resolves — takes 5-30 min).
6. Your URL is now `https://buying.rozana.in/`. Share this with the team.

---

## How the team uses it

- **Buyer's URL** = your GitHub Pages URL root, e.g. `https://buying.rozana.in/`. Bookmark this.
- Buyer fills items (photo, CP, MRP, MOQ, notes — IMU auto-calcs).
- Buyer clicks **Submit for Review →**. App returns 3 stage URLs.
- Buyer copies the WhatsApp message and shares the Design Lead link.
- Design Lead reviews → forwards Category Head link → Category Head reviews (sees Design Lead's verdicts) → forwards Final → Final Approver marks complete.
- A view-only summary URL is always available for the audit trail.

Every verdict, note, reviewer name, and timestamp lives in your Supabase project. Photos live in the `buying-photos` storage bucket. Browse anytime in Supabase Table Editor.

---

## Updating the code later

Whenever you (or whoever you bring in — a designer, an engineer, Cursor) want to tweak something:

1. Open the repo on **github.com**, click the file you want to change, click the pencil ✏️ icon.
2. Edit, scroll down, click **Commit changes**.
3. GitHub Pages auto-redeploys within ~1 minute. The URL stays the same.

Or clone the repo locally with `git clone <repo-url>` and edit in any editor, then `git push`.

---

## Troubleshooting

**"Setup incomplete — open config.js and paste..." popup** — You opened the page but `config.js` still has the placeholders. Edit `config.js` in your repo, commit, wait 1 min for Pages to redeploy, refresh the page.

**Submit button shows error "violates row-level security policy"** — RLS is enabled on the tables but the schema disables it. Re-run `schema.sql` in your Supabase SQL editor — the lines at the bottom that say `disable row level security` matter.

**Photos don't show** — In Supabase → Storage → `buying-photos` bucket → Settings → ensure **"Public bucket"** is ON.

**404 when I open the GitHub Pages URL** — GitHub Pages takes 30-60s to publish on first deploy. Wait, then refresh. If still 404, check Settings → Pages shows "Your site is live at..." (not a build error).

**Want to test the app before sharing** — Just open `index.html` directly in your browser by double-clicking the file. It works locally for testing.

**Need to wipe data** — Supabase Table Editor → select all rows in `items` and delete, then `submissions`. Storage objects can be deleted from Storage → buying-photos.

---

## What you might want next

- Auto-email each reviewer when their stage opens (Supabase Edge Function + Resend).
- Slack / WhatsApp Business API notifications.
- A buyer history page listing past submissions.
- Restrict reviewer URLs to specific emails (Supabase Auth).
- Sync to ClickHouse for joining with Rozana analytics.

Tell me which one and I'll wire it in.
