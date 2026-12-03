# Spec M0 — Foundation

Dates: Dec 2026 – Jan 2027. Gates: `GATES.md`.

## Goal
A public repo where anyone can install, detect their hardware tier, talk to a local model, and benchmark it.

## Build
1. **Skeleton:** `src/smol_hands/` package, CLI `smolhands` (typer), pytest, CI on Windows + Linux.
2. **Hardware detect:** `smolhands hw --json` → CPU, RAM, GPU + VRAM, NPU if found, OS, and tier:
   Rules, checked in this order (first match wins):
   - A: NVIDIA discrete GPU with ≥6 GB dedicated VRAM
   - B: Apple Silicon (macOS arm64) with ≥16 GB unified memory (= total system RAM)
   - D: AMD CPU whose name contains "Ryzen AI" and model series 3xx or 4xx
   - C: Intel CPU whose name contains "Core Ultra"
   - E: everything else (CPU only)
   Print which rule matched and why.
3. **Runner layer:** one client for any OpenAI-compatible endpoint (default `http://127.0.0.1:8080/v1`). `smolhands runner ping` sends one text prompt and one image prompt; prints `RUNNER_OK` only if both return.
4. **Model registry:** `models.yaml` — id, source, licence, params, file_gb (filled on download), tiers. Licence allowlist = `MIT`, `Apache-2.0`; any other value (incl. `unknown`) is refused. Default: Qwen3-VL-4B-Instruct GGUF Q4_K_M. Loader refuses non-MIT/Apache models unless `--allow-research`.
5. **Bench:** `smolhands bench --tier auto [--quick]` measures per screenshot-sized image (1280×800):
   - image + prompt processing time (prefill), decode tok/s, total step time, peak RAM
   - writes `bench/results/<date>-<tier>.json`; prints `BENCH_OK` only if all metrics were captured
   - fails clearly (non-zero exit, no `BENCH_OK`) when no runner is reachable
6. **CI (Windows + Linux):** runs offline gates G1, G2, G5, G6 only. G3/G4 need a real `llama-server` and run on the owner's machine. A fake OpenAI-compatible server may exist under `tests/fakes/` for unit tests, but never counts as G3/G4 evidence.
7. **Docs:** README quickstart (Windows), `scripts/setup.ps1` tested on a clean machine.

## Out of scope
UI Automation, input control, verifier, workflows, packs (M1+).

## Done when
All gates in `GATES.md` are met with evidence.
