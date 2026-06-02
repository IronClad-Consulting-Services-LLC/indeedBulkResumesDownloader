Indeed CV Downloader - macOS
============================

Easiest way to run
------------------
1. Double-click "Launch IndeedCVDownloader.command".
2. The first time, macOS may say it is from an unidentified developer.
   Click Open. If there is no Open button, right-click the .command file
   and choose Open, or go to:
       System Settings > Privacy & Security > "Open Anyway".
3. Terminal opens and the app starts. Log in to Indeed in the Chrome
   window that appears, then follow the on-screen menu.

Manual alternative (Terminal)
-----------------------------
Open Terminal in this folder and run:
    chmod +x IndeedCVDownloader
    xattr -dr com.apple.quarantine IndeedCVDownloader
    ./IndeedCVDownloader

Notes
-----
- Google Chrome must be installed.
- This is a command-line tool; it has no window of its own.
- Optional settings: put a ".env.config" file in this folder.
