# VibeTap Claude Code Plugin

AI-powered test generation for vibe coders. Ship fast, ship safe.

## What is VibeTap?

VibeTap is a safety net for solo devs who ship fast and want confidence without slowing down. It automatically suggests tests for your code changes, focusing on:

- **Risk reduction**: Catch bugs before users do
- **Security**: Find vulnerabilities before hackers
- **Confidence**: Know your changes won't break things
- **Speed**: Tests are generated, not written from scratch

## Installation

### From Marketplace

```bash
/plugin marketplace add devtunehq
/plugin install vibetap@devtunehq
```

### From GitHub

```bash
/plugin install https://github.com/devtunehq/vibetap-claude-plugin
```

### Requirements

For full functionality, install the VibeTap CLI:

```bash
# macOS / Linux
curl -sSL https://vibetap.dev/install.sh | sh

# Or with Cargo
cargo install vibetap-cli
```

## Features

### Commands

| Command | Description |
|---------|-------------|
| `/vibetap` | Generate test suggestions for staged changes |
| `/vibetap-security` | Focus on security vulnerability tests |
| `/vibetap-apply <n>` | Apply suggestion(s) to your project |

### Proactive Suggestions

The plugin automatically suggests tests when you:

- Create security-sensitive code (auth, passwords, tokens)
- Add new public APIs or functions
- Fix bugs (regression test opportunity)
- Modify error handling

You'll see non-intrusive suggestions like:

```
💡 Security-critical: Password validation should have tests.
   Run `/vibetap-security` to generate security tests.
```

### Agent

The **Test Generator Agent** handles complex test generation tasks:

- Multi-file test suite generation
- Security audit test creation
- Integration test scaffolding
- Test coverage analysis

Claude invokes this agent automatically for comprehensive testing needs.

## Usage Examples

### Generate Tests for Current Work

```
/vibetap
```

Analyzes your staged changes and suggests tests.

### Security-Focused Tests

```
/vibetap-security
```

Generates tests for OWASP Top 10 vulnerabilities, auth bypasses, injection attacks, etc.

### Apply Suggestions

```
/vibetap-apply 1        # Apply suggestion 1
/vibetap-apply 1 2 3    # Apply multiple
/vibetap-apply 1-3      # Apply range
/vibetap-apply all      # Apply all suggestions
```

### Watch Mode

For continuous test suggestions as you code:

```bash
vibetap watch
```

## Configuration

The plugin works out of the box. For customization, create `.vibetap/config.json`:

```json
{
  "version": "1.0",
  "testRunner": "vitest",
  "generation": {
    "maxSuggestions": 5,
    "includeSecurity": true,
    "includeNegativePaths": true
  }
}
```

## Supported Frameworks

| Language | Frameworks |
|----------|------------|
| TypeScript/JavaScript | Vitest, Jest, Mocha, Playwright |
| Python | Pytest, unittest |
| Go | testing, testify |
| Rust | cargo test |
| Ruby | RSpec, Minitest |

## How It Works

1. **Analyze**: VibeTap examines your code changes
2. **Identify**: Finds functions, APIs, and logic to test
3. **Generate**: Creates comprehensive test cases
4. **Match**: Adapts to your existing test style
5. **Apply**: Writes tests to your project

## Privacy

- Code is analyzed locally when possible
- API calls only send diff context, not full files
- No code is stored on VibeTap servers
- See https://vibetap.dev/privacy for details

## CLI Commands

The plugin uses the VibeTap CLI under the hood:

```bash
vibetap now          # Generate suggestions
vibetap apply        # Apply suggestions
vibetap revert       # Undo applied tests
vibetap run          # Run generated tests
vibetap watch        # Continuous mode
vibetap hush         # Silence suggestions temporarily
```

## Troubleshooting

### Plugin not working?

1. Check installation: `/plugins`
2. Verify CLI: `vibetap --version`
3. Check auth: `vibetap auth status`

### No suggestions generated?

1. Stage some changes: `git add .`
2. Ensure changes are code (not config/docs)
3. Check VibeTap account limits

### Tests don't match my style?

The plugin learns from your existing tests. If you have existing test files, VibeTap will match their patterns.

## Support

- Documentation: https://vibetap.dev/docs
- Issues: https://github.com/devtunehq/vibetap-claude-plugin/issues
- Discord: https://discord.gg/vibetap

## License

MIT License - see [LICENSE](LICENSE) for details.

---

Made with ❤️ by [DevTune HQ](https://devtunehq.com) for vibe coders everywhere.
