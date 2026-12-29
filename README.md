# agent-plugins

[![Latest tag](https://img.shields.io/badge/dynamic/json?label=Latest%20tag&query=$.version&url=https://raw.githubusercontent.com/zsxoff/agent-plugins/main/plugins/zsxoff/plugin.json&style=flat-square)](https://github.com/zsxoff/agent-plugins/tags)

Based on [Agent Plugins](https://agent-plugins.org/).

## Installation

### Kimi Code

Run the following slash commands in Kimi Code. Replace `main` with a branch name, tag, or commit SHA to pin a specific version:

```text
/plugins install https://github.com/zsxoff/agent-plugins/tree/main/plugins/zsxoff
/reload
```

### Codex

Run the following commands in your terminal to add the marketplace and install the plugin:

```bash
codex plugin marketplace add zsxoff/agent-plugins
codex plugin add zsxoff@zsxoff-plugins
```

Start a new Codex session after installation so bundled skills are loaded. You can also browse and manage the plugin with `/plugins` inside Codex.

## For developers

See [CONTRIBUTING.md](CONTRIBUTING.md) for local installation and testing instructions.

## License

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=flat-square)](https://opensource.org/licenses/MIT)

This project is licensed under the terms of the [MIT](https://opensource.org/licenses/MIT) license (see [LICENSE](https://github.com/zsxoff/agent-plugins/blob/main/LICENSE) file).
