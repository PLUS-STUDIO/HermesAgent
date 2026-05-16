# SIW Reference Notes

HermesAgent is independent from SIW.

Allowed future interaction:

- Use SIW as a read-only repository target for analysis.
- Add a narrow MCP/API bridge later if needed.
- Keep all Hermes runtime state in this repository.

Not allowed in the first install:

- Import SIW source packages directly.
- Read or write SIW runtime SQLite databases.
- Reuse SIW ports or process supervisors.
- Replace SIW `cli-bridge`, `SessionPool`, or project lifecycle behavior.
