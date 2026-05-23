# Neo4j CLI — GraphAcademy companion repo

Companion Codespace for the [Neo4j CLI course on GraphAcademy](https://graphacademy.neo4j.com/courses/neo4j-cli/).

The course teaches [neo4j-cli](https://github.com/neo4j-labs/neo4j-cli) — an agentic command-line tool for Neo4j — through a live terminal embedded in the lesson page. This repo is what that terminal is attached to.

## What's in here

- `.devcontainer/` — GitHub Codespaces config. The platform mandates Jupyter on port 8888; the terminal you see in the lesson is proxied through Jupyter's terminal API.
- `requirements.txt` — minimal Python dependencies (Jupyter only; no notebook code).
- `env.template` — copy to `.env` to set your Aura credentials.

The CLI itself is installed automatically as part of the Codespace setup.

## Running locally

You don't need to. The course is designed around the in-platform Codespace terminal. If you want to play with neo4j-cli outside of the course, install it directly:

```sh
NEO4J_CLI_AUTO_INSTALL_SKILL=1 curl -sSfL https://neo4j.sh/install.sh | bash
```
