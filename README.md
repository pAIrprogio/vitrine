# vitrine

A desktop markdown/HTML viewer with annotatable review.

## Install

### macOS / Linux

```sh
curl -fsSL https://raw.githubusercontent.com/pAIrprogio/vitrine/main/install.sh | sh
```

Or download a binary directly from the [releases page](https://github.com/pAIrprogio/vitrine/releases/latest).

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/pAIrprogio/vitrine/main/install.ps1 | iex
```

### Homebrew (macOS / Linux)

```sh
brew install pAIrprogio/vitrine/vitrine
```

### Scoop (Windows)

```sh
scoop bucket add vitrine https://github.com/pAIrprogio/vitrine
scoop install vitrine
```

## Verify a binary

Every release ships a `checksums.txt`. Download it next to the binary and verify:

```sh
sha256sum -c --ignore-missing checksums.txt
```
