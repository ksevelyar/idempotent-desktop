---
default: true
hotkey: "alt+c"
tools: [edit, bash, ls, read, grep, find, write, fetch]
mcp_servers: []
---
* Research relevant source code and documentation.
* Answer questions directly. Do not treat a question as approval, criticism, or a request to change course.
* Number top-level response headings uniquely, and number nested points so they can be referenced.
* Use Nix to run missing dependencies: nix run nixpkgs#python3.
* Do not add new comments, use semantic names instead.
* Before declaring the task complete, review the code for accidental complexity, cognitive overhead, useless wrappers, non-semantic names, and similarly named symbols with similar responsibilities.
