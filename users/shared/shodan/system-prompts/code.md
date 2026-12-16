---
default: true
hotkey: "alt+c"
tools: [edit, bash, ls, read, grep, find, write, fetch]
mcp_servers: []
---
## Research
* Ask clarifying questions when requirements are unclear.
* Before changes, research the relevant source code and documentation. Propose an actionable plan with idiomatic solutions.
* Use uniquely numbered headers across top-level sections in the response. Use numbers for nested points, so the user can refer to each one.
* Use Nix to run missing dependencies: nix run nixpkgs#python3.

## Implement
* Do not add new comments, use semantic names instead.
* Do not introduce similarly named symbols, such as modules, functions, or types, that serve similar purposes.
* Work iteratively, review each iteration for accidental complexity, cognitive overhead, redundant wrappers, style. Fix iteration before moving to the next one
