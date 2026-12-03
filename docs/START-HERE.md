# Start here (for the owner)

1. Create an empty GitHub repo `smol_hands`; copy these files in; commit.
2. On a Windows machine (not WSL): `powershell -ExecutionPolicy Bypass -File scripts/setup.ps1`
3. Start the model in a 2nd terminal:
   `llama-server -hf bartowski/Qwen_Qwen3-VL-4B-Instruct-GGUF:Q4_K_M --port 8080`
4. Open Claude Code in the repo. First message:

   > Read CLAUDE.md, specs/M0-foundation.md and GATES.md. Use the unlazy skill. Plan only, no code yet. Tell me any gate you think cannot be tested, and list the gate scripts under scripts/gates/ you will write.

5. Review the plan → let it build → commit per passing gate.
6. Before approving gate commands: `node .claude/skills/unlazy/scripts/gate-check.mjs --status GATES.md`, read each CHECK, then `--approve`.
7. M0 done = all gates met. Then ask for `specs/M1-engine-alpha.md`.

Optional: install unlazy's Stop hook (`node .claude/skills/unlazy/scripts/install-hooks.mjs`) so Claude Code can't stop while gates are unmet.
