# BMAD Method — Exo Package

This is the Exo package wrapper for [BMAD Method](https://github.com/bmad-code-org/BMAD-METHOD), the AI-driven agile development framework.

## Install via Exo

```bash
exo install bmad
```

## What it does

The install script runs `npx bmad-method install` which:
- Installs BMAD core + BMM module to `_bmad/`
- Compiles agents and generates IDE commands
- Configures `.claude/commands/bmad/` (and `.opencode/` if enabled)
- Creates `_bmad/bmm/config.yaml` with project settings

## Update

```bash
exo update bmad
```

## Remove

```bash
exo remove bmad
```

Removes BMAD framework files but preserves your `_bmad-output/` project artifacts.
