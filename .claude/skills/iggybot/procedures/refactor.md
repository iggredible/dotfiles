# Refactor

The structure changes. The behavior does not.

1. Pin the behavior first with a test, a snapshot or recorded output of what the code does today. Type checks and lint are not a pin. The pin must pass before any structure moves.
2. Name the target shape in the plan: the modules, types and call paths as they should be.
3. If the cleanup reveals a bug or a missing feature, note it in `task.md` and leave it. That is a separate task.
4. Delete before you add: dead code, wrappers with one caller, duplicate checks.
5. Move in small steps and keep the pin passing after each. Migrate every caller and delete the old path in the same change. Leave no compatibility layer.
6. Done means the pin passes unchanged and a real run shows the same behavior. If the diff does not make the code easier to read somewhere, revert it.
