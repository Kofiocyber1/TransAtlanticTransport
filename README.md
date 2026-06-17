# TransAtlantic Transport — Deploy Guide

A static landing page with a working waitlist form. Signups are stored in
**Supabase**, the site lives on **GitHub**, and it's served live by **Vercel**.

Files:

| File | What it is |
|---|---|
| `index.html` | The site |
| `config.js` | Where you paste your Supabase URL + key |
| `supabase-schema.sql` | Run once to create the waitlist table |
| `vercel.json` | Vercel static-hosting config |
| `videos/` | Background videos (`bg1.mp4`, `bg2.mp4`, `bg3.mp4`) |
| `.gitignore` | Keeps junk out of the repo |

> **Background video:** the three clips in `videos/` play on a loop behind the
> whole page and stay fixed while you scroll. Make sure you upload the entire
> `videos/` folder to GitHub (Step 1) — it's ~8.7 MB total, well within limits.
> To swap a clip, replace the file but keep the same name (e.g. `bg1.mp4`).

Do the steps **in order**. Total time: ~15 minutes. You'll need free accounts
at [github.com](https://github.com), [supabase.com](https://supabase.com), and
[vercel.com](https://vercel.com) — sign in to all three with the same email to
keep it simple.

---

## Step 1 — Create the GitHub repo

1. Go to <https://github.com/new>.
2. Repository name: `transatlantic-transport`. Leave it **Public** (or Private — both work). Do **not** add a README (you already have one). Click **Create repository**.
3. On the next page, click **uploading an existing file**.
4. Drag in everything from this folder: `index.html`, `config.js`, `supabase-schema.sql`, `vercel.json`, `.gitignore`, `README.md`. Click **Commit changes**.

> Prefer the command line? From this folder run:
> ```bash
> git init
> git add .
> git commit -m "Initial commit: TransAtlantic Transport landing page"
> git branch -M main
> git remote add origin https://github.com/YOUR_USERNAME/transatlantic-transport.git
> git push -u origin main
> ```

---

## Step 2 — Set up Supabase (the waitlist database)

1. Go to <https://supabase.com/dashboard>, click **New project**. Give it a name (e.g. `transatlantic`), set a database password (save it somewhere), pick a region close to your users, and create it. Wait ~1 minute for it to spin up.
2. In the left sidebar open **SQL Editor → New query**. Open `supabase-schema.sql` from this folder, copy all of it, paste it in, and click **Run**. You should see "Success". This creates the `waitlist` table and the rule that lets visitors sign up but not read the list.
3. In the left sidebar open **Project Settings → API**. Copy two values:
   - **Project URL** (looks like `https://abcd1234.supabase.co`)
   - **anon / public** key (a long string under "Project API keys")
4. Open `config.js` in this folder and paste those two values in, replacing the placeholders:
   ```js
   window.SUPABASE_URL = "https://abcd1234.supabase.co";
   window.SUPABASE_ANON_KEY = "eyJhbGci....your-long-key....";
   ```
5. Save the file, then push the change to GitHub (re-upload `config.js` via GitHub's web UI, or `git add config.js && git commit -m "Add Supabase config" && git push`).

> **Is it safe to commit the anon key?** Yes. The anon key is designed to be
> public. Row Level Security (set up by the SQL) only lets the public *insert*
> a signup — nobody can read, edit, or delete the list with it. Never commit
> the **service_role** key, though.

---

## Step 3 — Deploy to Vercel

1. Go to <https://vercel.com/new>.
2. Click **Import** next to your `transatlantic-transport` GitHub repo. (First time? Vercel will ask to connect your GitHub account — approve it.)
3. Framework Preset: **Other** (it's plain HTML — no build step needed). Leave everything else default.
4. Click **Deploy**. After ~30 seconds you'll get a live URL like `https://transatlantic-transport.vercel.app`.

That URL is your live site. Every time you push to GitHub's `main` branch,
Vercel redeploys automatically.

---

## Step 4 — Test it

1. Open your Vercel URL, scroll to **Join the Waitlist**, enter an email, click **Join**. You should see **✓ Done** and "You're on the waitlist."
2. Back in Supabase → **Table Editor → waitlist**, refresh — your email should be there with `signup_type` = `passenger` or `operator`.

If the button says *"Signup is not configured yet"*, your `config.js` still has
placeholders — redo Step 2.4 and push the change.

---

## Optional — a custom domain

In Vercel → your project → **Settings → Domains**, add a domain you own (e.g.
`transatlantictransport.com`) and follow the DNS instructions. SSL is automatic.

## Viewing / exporting signups

Supabase → **Table Editor → waitlist**. The **Export** button gives you a CSV
of every signup.
