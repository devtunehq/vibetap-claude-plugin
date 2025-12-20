<p align="center">
  <img src="https://vibetap.dev/logo.svg" alt="VibeTap" width="120" />
</p>

<h1 align="center">VibeTap for Claude Code</h1>

<p align="center">
  <strong>AI-powered test generation, right in your IDE</strong>
</p>

<p align="center">
  Ship fast. Ship safe. Never forget to write tests.
</p>

<p align="center">
  <a href="https://github.com/devtunehq/vibetap-claude-plugin/releases"><img src="https://img.shields.io/github/v/release/devtunehq/vibetap-claude-plugin?style=flat-square&color=blue" alt="Release" /></a>
  <a href="https://github.com/devtunehq/vibetap-claude-plugin/blob/main/LICENSE"><img src="https://img.shields.io/badge/license-MIT-green?style=flat-square" alt="License" /></a>
  <a href="https://discord.gg/vibetap"><img src="https://img.shields.io/discord/1234567890?style=flat-square&label=discord&color=5865F2" alt="Discord" /></a>
</p>

<p align="center">
  <a href="#installation">Installation</a> •
  <a href="#commands">Commands</a> •
  <a href="#features">Features</a> •
  <a href="#how-it-works">How It Works</a> •
  <a href="#contributing">Contributing</a>
</p>

---

## What is VibeTap?

**VibeTap is a safety net for vibe coders.**

You ship fast, iterate quickly, and don't want to slow down. But bugs, security holes, and regressions can ruin your day.

VibeTap automatically suggests tests for your code changes:

- **Catch bugs** before users do
- **Find vulnerabilities** before hackers
- **Build confidence** in every commit
- **Match your style** - learns from your existing tests

```
User: /vibetap

🔍 Analyzing your staged changes...

📝 Found 3 test suggestions:

1. 🧪 Unit Test: validateEmail function
   Tests email validation with edge cases: empty, invalid format, special chars

2. 🔒 Security Test: Password handling
   Tests for timing attacks, rate limiting, and secure comparison

3. 🔗 Integration Test: User signup flow
   End-to-end test for registration with email verification

Run `/vibetap-apply 1` to add the first test, or `/vibetap-apply all` for everything.
```

## Installation

### Option 1: Claude Code Marketplace

```bash
/plugins marketplace add devtunehq
/plugins install vibetap@devtunehq
```

### Option 2: From GitHub

```bash
/plugins install https://github.com/devtunehq/vibetap-claude-plugin
```

### Requirements

For full functionality, install the VibeTap CLI:

```bash
# One-liner (macOS / Linux)
curl -sSL https://vibetap.dev/install.sh | sh

# Or with Cargo
cargo install vibetap-cli

# Authenticate
vibetap auth login
```

## Commands

| Command | Description |
|---------|-------------|
| `/vibetap` | Generate test suggestions for your current changes |
| `/vibetap-security` | Focus specifically on security vulnerability tests |
| `/vibetap-apply <n>` | Apply one or more test suggestions |

### Usage Examples

```bash
# Generate tests for staged changes
/vibetap

# Focus on security tests
/vibetap-security

# Apply specific suggestions
/vibetap-apply 1        # Apply suggestion 1
/vibetap-apply 1 2 3    # Apply multiple
/vibetap-apply 1-3      # Apply range
/vibetap-apply all      # Apply everything
```

## Features

### Proactive Suggestions

VibeTap doesn't wait for you to ask. It notices when you're writing code that needs tests:

```
💡 Security-sensitive code detected: Password hashing
   Run `/vibetap-security` to generate security tests.
```

Suggestions appear when you:
- Create authentication or authorization code
- Handle user input or form data
- Work with databases or external APIs
- Fix bugs (regression test opportunity)
- Add new public functions or endpoints

### Test Generator Agent

For complex testing needs, Claude automatically invokes the VibeTap agent:

- Multi-file test suite generation
- Comprehensive security audits
- Integration test scaffolding
- Test coverage analysis

### Smart Style Matching

VibeTap learns from your existing tests:

- Matches your assertion style (expect vs assert)
- Uses your naming conventions (describe/it vs test)
- Follows your setup/teardown patterns
- Adapts to your framework (Vitest, Jest, Pytest, etc.)

### Security First

Every analysis includes security checks:

| Category | What It Catches |
|----------|-----------------|
| Injection | SQL, XSS, command injection |
| Authentication | Weak passwords, session issues |
| Authorization | Privilege escalation, IDOR |
| Data Exposure | Logging secrets, error leaks |
| Input Validation | Type confusion, buffer issues |

## Supported Frameworks

| Language | Test Frameworks |
|----------|----------------|
| TypeScript/JavaScript | Vitest, Jest, Mocha, Playwright, Cypress |
| Python | Pytest, unittest, Robot Framework |
| Go | testing, testify, ginkgo |
| Rust | cargo test, proptest |
| Ruby | RSpec, Minitest |
| Java | JUnit, TestNG |

## Configuration

Create `.vibetap/config.json` in your project for customization:

```json
{
  "version": "1.0",
  "testRunner": "vitest",
  "testDirectory": "tests",
  "generation": {
    "maxSuggestions": 5,
    "includeSecurity": true,
    "includeNegativePaths": true,
    "includeEdgeCases": true
  },
  "ignore": [
    "*.config.ts",
    "migrations/**",
    "scripts/**"
  ]
}
```

## How It Works

```
┌────────────────────────────────────────────────────────────────────┐
│                         Claude Code IDE                             │
├────────────────────────────────────────────────────────────────────┤
│                                                                     │
│    You:  /vibetap                                                  │
│                                                                     │
│    ┌─────────────────────────────────────────────────────────────┐ │
│    │  VibeTap Plugin                                              │ │
│    │  ├── Reads staged git changes                               │ │
│    │  ├── Analyzes code context                                  │ │
│    │  ├── Calls VibeTap API (or CLI)                            │ │
│    │  └── Presents suggestions                                   │ │
│    └─────────────────────────────────────────────────────────────┘ │
│                                                                     │
│    Claude:                                                          │
│    📝 Found 3 test suggestions for src/auth.ts                     │
│                                                                     │
│    1. Unit Test: validateToken function          [HIGH PRIORITY]   │
│       Tests JWT validation including expiry and signature          │
│                                                                     │
└────────────────────────────────────────────────────────────────────┘
```

1. **You run** `/vibetap` in Claude Code
2. **Plugin analyzes** your staged git changes
3. **AI generates** test suggestions matching your style
4. **You review** and pick which tests to add
5. **Plugin writes** tests directly to your project

## CLI Integration

The plugin uses the VibeTap CLI for heavy lifting:

```bash
vibetap now          # Generate suggestions (what /vibetap does)
vibetap apply 1      # Apply suggestion (what /vibetap-apply does)
vibetap watch        # Continuous mode
vibetap hook install # Pre-commit integration
```

## Privacy

Your code privacy is our priority:

- Only git diffs are sent (not full files)
- No code is stored on VibeTap servers
- All API calls use TLS 1.3 encryption
- Self-hosted option available for enterprise

See our [Privacy Policy](https://vibetap.dev/privacy) for details.

## Troubleshooting

### Plugin not responding?

```bash
# Check plugin is installed
/plugins

# Verify CLI installation
vibetap --version

# Check authentication
vibetap auth status
```

### No suggestions generated?

1. Make sure you have staged changes: `git add .`
2. Ensure changes are code files (not just config/docs)
3. Check your VibeTap account limits at [vibetap.dev/dashboard](https://vibetap.dev/dashboard)

### Tests don't match my style?

VibeTap learns from existing tests. Add a few example tests to your project and VibeTap will match their patterns automatically.

## Contributing

We welcome contributions! VibeTap is open source under the MIT license.

### Plugin Structure

```
vibetap-claude-plugin/
├── .claude-plugin/
│   └── plugin.json        # Plugin manifest
├── commands/
│   ├── vibetap.md         # Main command
│   ├── vibetap-security.md # Security focus
│   └── vibetap-apply.md   # Apply suggestions
├── agents/
│   └── test-generator.md  # Complex test generation
├── skills/
│   └── test-suggester/    # Proactive suggestions
│       └── SKILL.md
└── README.md
```

### Local Development

```bash
# Clone the repo
git clone https://github.com/devtunehq/vibetap-claude-plugin.git

# Link locally for testing
cd vibetap-claude-plugin
# (In Claude Code)
/plugins install ./path/to/vibetap-claude-plugin
```

### Submitting Changes

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test locally in Claude Code
5. Submit a pull request

## Support

- **Docs**: [vibetap.dev/docs](https://vibetap.dev/docs)
- **Discord**: [discord.gg/vibetap](https://discord.gg/vibetap)
- **Issues**: [GitHub Issues](https://github.com/devtunehq/vibetap-claude-plugin/issues)
- **Twitter**: [@vibetapdev](https://twitter.com/vibetapdev)

## License

MIT License - see [LICENSE](LICENSE) for details.

---

<p align="center">
  Made with ❤️ by <a href="https://devtunehq.com">DevTune HQ</a> for vibe coders everywhere.
</p>

<p align="center">
  <sub>Works best with <a href="https://github.com/devtunehq/vibetap-cli">VibeTap CLI</a></sub>
</p>
