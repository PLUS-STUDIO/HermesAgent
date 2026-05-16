# HermesAgent Install Plan

## Goal

Install Hermes Agent into this standalone repository and run the official Web Dashboard without coupling runtime state to SIW.

## Paths

- Project root: `/Users/bytedance/AiWorkShop/HermesAgent`
- Hermes source: `.vendor/hermes-agent`
- Hermes runtime home: `.hermes-home`
- Dashboard URL: `http://127.0.0.1:9129`

## Commands

```bash
bash scripts/install-hermes.sh
bash scripts/doctor.sh
bash scripts/start-dashboard.sh
```

## Isolation Rules

- Do not write Hermes runtime data to `~/.hermes`.
- Do not expose Dashboard on `0.0.0.0`.
- Do not commit `.hermes-home`, `.vendor`, sessions, logs, or API keys.
- Do not modify SIW code during Hermes installation.

## Rollback

```bash
rm -rf .hermes-home .vendor
```
