# Bench tasks

One YAML per task. M0 uses speed only; M1+ adds success tasks against `mocks/`.

```yaml
id: chat-reply-001
app: mock_chat
goal: "Reply to Mya's latest message confirming 2 bags of rice"
start_state: mocks/seeds/chat-001.json
expected:            # checked against mocks/state, not the agent's claim
  last_sent_to: "Mya"
  message_contains: ["2", "rice"]
irreversible_steps: [send]   # requires approval in tests
max_steps: 15
effort: auto
```

Results go to `bench/results/<date>-<tier>.json`.
