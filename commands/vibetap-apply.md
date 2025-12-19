---
description: Apply VibeTap test suggestions to your project
allowed_args: Suggestion number(s) to apply (e.g., "1", "1 2 3", "1-3", "all")
---

# Apply VibeTap Suggestions

Apply previously generated test suggestions to your project.

## Arguments

The command accepts:
- Single number: `/vibetap-apply 1`
- Multiple numbers: `/vibetap-apply 1 2 3`
- Comma-separated: `/vibetap-apply 1,2,3`
- Range: `/vibetap-apply 1-3`
- All suggestions: `/vibetap-apply all`

## How to Apply

### Step 1: Run VibeTap Apply

Execute the CLI to apply suggestions:

```bash
vibetap apply $ARGUMENTS
```

Replace `$ARGUMENTS` with the user's selection (the number(s) after `/vibetap-apply`).

If no arguments provided, run interactively:
```bash
vibetap apply
```

### Step 2: Handle File Changes

If source files have changed since suggestions were generated, the CLI will warn. Options:
- Tell user to regenerate with `/vibetap`
- Force apply with `vibetap apply --force $ARGUMENTS`

### Step 3: Confirm Success

After applying, show:
- Which files were created/modified
- How to run the tests
- How to revert if needed

## Fallback: Direct Application

If the VibeTap CLI isn't available, apply suggestions directly by:

1. Reading the last suggestions from `.vibetap/last-suggestions.json`
2. Creating the test files at the specified paths
3. Creating parent directories if needed

### Example Direct Apply

```typescript
// Read suggestions
const suggestions = JSON.parse(
  fs.readFileSync('.vibetap/last-suggestions.json', 'utf-8')
);

// Apply selected suggestion
const suggestion = suggestions.response.suggestions[selectedIndex];
fs.mkdirSync(path.dirname(suggestion.file_path), { recursive: true });
fs.writeFileSync(suggestion.file_path, suggestion.code);
```

## Output Format

```
Applying suggestion {N}...

✓ Created {file_path}

Next steps:
  • Run tests: {test_command}
  • Revert if needed: vibetap revert
  • View applied: vibetap status
```

## Test Commands by Framework

Suggest the appropriate test command:
- **vitest**: `pnpm vitest run {file_path}`
- **jest**: `pnpm jest {file_path}`
- **pytest**: `pytest {file_path}`
- **go**: `go test -run {test_name}`
- **cargo**: `cargo test {test_name}`

## Revert Option

If the user wants to undo, run:
```bash
vibetap revert
```

This restores original files or removes newly created test files.
