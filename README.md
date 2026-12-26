# workerd agent demo

The same hello world agent in TypeScript, Python and Rust. It keeps notes in its own SQLite store on [workerd](https://github.com/cloudflare/workerd), scans them with a tool, and answers questions using a local Ollama model.

Walkthrough: https://vwh-consultancy.github.io/hugo/posts/workerdagentpost/

## Run it

Start Ollama first: `ollama pull qwen3-coder:30b`, then `ollama serve`.

| Folder | Commands | Port |
|---|---|---|
| `typescript` | `npm install`, `npm start` | 8787 |
| `python` | `uv sync`, `uv run pywrangler dev --port 8788` | 8788 |
| `rust` | `rustup target add wasm32-unknown-unknown`, `cargo install worker-build --locked`, `npx wrangler dev --port 8789` | 8789 |

```bash
curl -d "Standup is at 09:30 on Tuesdays" http://localhost:8787/notes
curl "http://localhost:8787/ask?q=When+is+standup"
```

There is no authentication, so keep it on localhost.
