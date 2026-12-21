# Feature

New or changed behavior.

1. Trace the code the change touches before you plan: the entry point, the callers and the existing tests.
2. Name the data shape first. The plan states the tables, types or payloads before any logic.
3. Write the done check as observable behavior. Include what must stay unchanged.
4. Write the tests first, one per requirement. Run them and confirm each fails for the right reason.
5. Implement one requirement at a time. Run the tests after each. Commit each unit once it passes.
6. Done means the new behavior was seen on the running app, and the unchanged behavior was seen unchanged.
