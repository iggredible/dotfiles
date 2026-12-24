---
name: prd
description: Interview the user about a feature and build a one-page HTML PRD that updates live in the browser as they answer. Use for "write a PRD", "spec this feature", or before planning a feature that isn't pinned down yet. Not for bug fixes or design docs.
---

# PRD

Interview the user until the feature is pinned down, writing each answer into an HTML page they have open. The PRD covers what and why, never how.

## Start

1. Pick a short slug. If `.claude/prds/<slug>.html` exists, resume it: read it and continue from "Still open".
2. Otherwise copy `assets/template.html` from this skill's folder to `.claude/prds/<slug>.html` in the current repo, and set the title.
3. Serve the folder in the background and open the page:
   `python3 -m http.server 4173 --bind 127.0.0.1 --directory .claude/prds`
   Then open `http://127.0.0.1:4173/<slug>.html`. If the port is taken, use another. If you can't open a browser, give the user the URL.
4. Fill in what the user's request and the repo already answer. Say what you assumed and ask them to correct it.

With no shell or local browser, publish the page as an artifact and update that same artifact after each answer.

## Interview

Ask one question at a time, in plain words. Skip anything already answered.

1. **Problem:** Who has this problem, and what do they do about it today?
2. **Goals:** What should be true once this ships that isn't true now?
3. **Not doing:** What would be tempting to add that you don't want in version one?
4. **User stories:** Walk me through it as the user, first step to last.
5. **Edge cases:** What if it fails, there's nothing there, or someone does it twice?
6. **Done when:** What would you check by hand before accepting it?

- Push back on vague answers. "Fast" needs a number.
- When the user is stuck, suggest one answer they can accept or change.
- "Not sure" goes in Still open. Come back to it before finishing.
- If a new answer contradicts an earlier one, point it out and ask which wins.
- If the user drifts into schemas, APIs or architecture, note it in chat for the design doc and leave it out of the page.

## Update the page after every answer

Edit the file before asking the next question. The open page picks up the change by itself.

- Edit only the sections that changed. Keep each section's `id`; the page uses it to highlight changes.
- Delete what the user drops. Don't strike it through or keep old versions.
- Replace a section's `<p class="todo">` with its content once there is an answer.
- Number criteria AC1, AC2, and so on. Each must clearly pass or fail. Don't reuse a deleted number.
- Remove an item from Still open once it's settled. When nothing is open, remove the whole section.
- Leave the `<style>` and `<script>` alone.

Add an optional section only when the interview shows it's needed, as `<section id="..."><h2>...</h2>...</section>`: `mockup` (there's a screen), `metrics` (someone will measure it), `constraints` (speed, privacy, access), `assumptions` (one could be wrong), `rollout` (not everyone gets it at once).

## Finish

When every core section is filled and Still open is gone:

1. Read back a summary in five lines or fewer and ask for approval.
2. On a clear yes, set the status to `Approved, <date>` and stop the server you started.
3. Give the file path and stop. Don't start the design doc, tests or code unless asked.

If the user wants to stop early, leave the status as Draft and say what's still open.
