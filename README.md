# HermesAgent

Independent Hermes Agent lab for local Web Dashboard experiments.

## Boundaries

- Runtime is isolated under this repository's `.hermes-home/`.
- Hermes source and virtualenv are isolated under `.vendor/hermes-agent/`.
- Dashboard binds to `127.0.0.1:9129` by default.
- SIW is not a runtime dependency. It can be inspected later as an external repo only.

## Usage

```bash
bash scripts/install-hermes.sh
bash scripts/doctor.sh
bash scripts/start-dashboard.sh
```

Then open:

```text
http://127.0.0.1:9129
```

For a persistent local dashboard, run it inside tmux:

```bash
tmux new-session -d -s hermes-dashboard -c "$PWD" 'bash scripts/start-dashboard.sh > logs/dashboard.log 2>&1'
```

Stop it with:

```bash
bash scripts/stop-dashboard.sh
```

## Safety

Do not commit `.hermes-home/`, `.vendor/`, `.env`, logs, sessions, or API keys.
