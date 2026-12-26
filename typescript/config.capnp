using Workerd = import "/workerd/workerd.capnp";

const config :Workerd.Config = (
  services = [
    (name = "main", worker = .agent),
    # workerd blocks private addresses by default. This allows only this machine, where Ollama runs.
    (name = "model", network = (allow = ["local"])),
    (name = "disk", disk = (path = "data", writable = true)),
  ],
  sockets = [(name = "http", address = "127.0.0.1:8787", http = (), service = "main")],
);

const agent :Workerd.Worker = (
  modules = [
    (name = "index.js", esModule = embed "dist/index.js"),
  ],
  compatibilityDate = "2026-12-01",
  bindings = [
    (name = "OLLAMA_URL", text = "http://127.0.0.1:11434"),
    (name = "MODEL", text = "qwen3-coder:30b"),
    (name = "AGENT", durableObjectNamespace = "HelloAgent"),
  ],
  durableObjectNamespaces = [(className = "HelloAgent", uniqueKey = "hello-agent", enableSql = true)],
  durableObjectStorage = (localDisk = "disk"),
  globalOutbound = "model",
);
