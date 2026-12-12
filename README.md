# Folder → Google Docs Converter

A browser page that walks a local folder (and all subfolders) and creates a Google Doc
for every `.doc`, `.docx` and `.pdf` it finds, mirroring the folder structure in Google Drive.
Optional: `.rtf`, `.odt`, `.txt`. Your original files are only read, never changed.

Everything runs in your browser — files go straight from your PC to your Google Drive.

## One-time setup (about 5 minutes)

Google requires an OAuth "Client ID" before any app can write to your Drive.

1. Go to <https://console.cloud.google.com/> and create a project (any name, e.g. "Docs Converter").
2. **APIs & Services → Library** → search **Google Drive API** → **Enable**.
3. **APIs & Services → OAuth consent screen** (also called *Google Auth Platform*):
   - User type: **External** (or **Internal** if you're on a Google Workspace domain).
   - Fill in app name and your email.
   - Under **Audience / Test users**, add your own Google account.
4. **APIs & Services → Credentials → Create credentials → OAuth client ID**:
   - Application type: **Web application**
   - Authorized JavaScript origins: `http://localhost:8765`
   - (No redirect URI needed.) Create, then copy the **Client ID**.

## Using it

1. Double-click **`Start-Converter.bat`**. It starts a tiny local web server (needs Python, already installed)
   and opens <http://localhost:8765>. Leave the black window open while you work.
2. Paste the Client ID and click **Sign in with Google**. Since the app is in "testing" mode, Google
   shows an "unverified app" warning — click *Continue*; it's your own app.
3. **Choose folder…** and pick the top folder of your old documents. The page lists everything it will convert.
4. Adjust options if you like, then **Start conversion**.

Use **Chrome or Edge** for the best experience (Firefox works via a fallback folder upload dialog).

## What it does

- Creates `My Drive / <folder> (Google Docs)` and recreates each subfolder inside it.
- Uploads each file with Drive's built-in conversion to Google Docs format. PDFs are converted with OCR,
  so scanned PDFs become editable text too (layout of complex PDFs may be simplified).
- Skips Word lock files (`~$...`), hidden files, empty files and files over 50 MB (Google's import limit).
- **Resumable:** each Doc is tagged with its source path. Run it again with the same destination name and
  already-converted files are skipped, so you can stop, come back, or retry failures.
- **Download log (CSV)** gives every source path, status and the link to its new Google Doc.

## Notes

- The app only asks for the `drive.file` permission: it can see and edit only files and folders it created,
  not the rest of your Drive.
- Sign-in tokens last an hour; for long runs the page refreshes it automatically (allow pop-ups for localhost
  if your browser blocks the refresh).
- Conversion quality is Google's: old `.doc` files with complex layouts, text boxes or macros may need touch-up.
