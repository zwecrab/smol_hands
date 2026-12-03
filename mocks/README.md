# Mock apps (built in M1)

Real apps (LINE, Viber, POS, banks) are never used in tests. These fakes give repeatable tasks with known answers.

| Mock | Mimics | Must expose |
| --- | --- | --- |
| `mock_chat` | Desktop chat app: contact list, history, input box, send button | Every control visible in the Windows UI tree (check with Accessibility Insights) |
| `mock_pos` | POS / stock form: product search, qty, price, save, order list | Same; plus a JSON state dump for verifiers |
| `mock_chat --no-a11y` | Same app with UI tree hidden | Forces vision fallback tests |

Rules: seeded data, deterministic, offline. Each mock writes its true state to `mocks/state/<app>.json` so gates can check results without trusting the agent.
