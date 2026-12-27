# Contributing to ARA 5206

Thank you for helping improve this circular agent.

- Keep the interface and documentation trilingual: English, Portuguese (Brasil) and Spanish. Update all three when you change user-facing text.
- Keep it local-first: user data stays in the browser; do not add servers, trackers or accounts.
- Keep the Crystal core small and readable, and mirror behavior in the web interface.
- Before opening a pull request, run:

```sh
crystal spec
node tests/run.mjs
```

- Describe what changed and why, in any of the three languages.
