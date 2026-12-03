# smol_hands

Small local models that use your PC like a person — keyboard, mouse, screen — on a mid-range laptop. No cloud, no paid API.

**Status:** M0 (foundation) in progress. Not usable yet.

## Quickstart (Windows)
```powershell
git clone https://github.com/zwecrab/smol_hands
cd smol_hands
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1   # if it installs tools, open a new terminal and run it again
uv run smolhands hw --json
```

Start the model in a second terminal (the first run downloads the model):
```powershell
llama-server -hf bartowski/Qwen_Qwen3-VL-4B-Instruct-GGUF:Q4_K_M --port 8080
```

Then, back in the first terminal:
```powershell
uv run smolhands runner ping
uv run smolhands bench --tier auto --quick
```

## Share your bench result
Run the bench and open a PR with your file in `bench/results/`. Every laptop helps.

## Roadmap
M0 Foundation → M1 Engine alpha → M2 Pack 1 (chat commerce) beta → M3 v1.0 → M4 Pack 2. See `docs/charter.md`.

## Licence
Apache-2.0. Created by Zwe Htet.
