---
description: Automatically commit and push changes to GitHub after editing files in this workspace.
---

# Auto-Push to GitHub on File Changes

Whenever you create, edit, or delete files in this repository (`bas139/hun-mt5`):

1. Ensure no secrets or ignored files (e.g., `.env`, credentials, API keys) are staged.
2. Run `git status -s` to review changed files.
3. Stage, commit with a clear concise message describing the change, and push to `origin main`:
   ```powershell
   git add -A; if ($?) { git commit -m "<short summary of changes>" }; if ($?) { git push origin main }
   ```
4. If `git status -s` is empty, skip committing and pushing.
5. Report the pushed commit hash (or any push error) to the user.
