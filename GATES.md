# Gates: M0 foundation

OWNS: src/**, tests/**, scripts/**, bench/**, models.yaml, pyproject.toml, README.md, .github/**

Scope: installable repo with hardware-tier detection, local runner client, licence-checked model registry, and a benchmark that reports real speed.

- [ ] G1: unit tests pass with no failures or errors (pytest also exits non-zero on any failure)
  CHECK: uv run pytest -q
  EXPECT: /^(?!.*\b(failed|errors?)\b).*\b\d+ passed\b/m
  EVIDENCE: pending

- [ ] G2: hardware detection prints a valid tier as JSON
  CHECK: uv run python scripts/gates/check_hw.py
  EXPECT: HW_GATE_OK
  EVIDENCE: pending

- [ ] G3: runner answers both a text prompt and an image prompt from a real local server (local only, not CI)
  CHECK: uv run smolhands runner ping
  EXPECT: RUNNER_OK
  EVIDENCE: pending

- [ ] G4: (local only, not CI) quick bench captures prefill time, decode tok/s, step time and peak RAM, and writes a result file
  CHECK: uv run python scripts/gates/check_bench.py
  EXPECT: BENCH_GATE_OK
  EVIDENCE: pending

- [ ] G5: bench fails clearly when no runner is reachable (negative control against G4)
  CHECK: uv run python scripts/gates/check_bench_negative.py
  EXPECT: BENCH_NEGATIVE_OK
  EVIDENCE: pending

- [ ] G6: model registry defaults contain only MIT or Apache-2.0 models, and the loader refuses others
  CHECK: uv run python scripts/gates/check_licences.py
  EXPECT: LICENCE_GATE_OK
  EVIDENCE: pending

- [ ] G7: README quickstart works on a clean Windows machine (owner runs it and records date + machine)
  EVIDENCE: pending

- [ ] G8: bench results committed for at least two hardware tiers (owner or contributors)
  EVIDENCE: pending
