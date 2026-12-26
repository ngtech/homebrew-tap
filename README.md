# ngtech Homebrew Tap

Personal Homebrew tap for `ngtech` macOS packages.

## Installation

```bash
brew tap ngtech/tap
brew trust --tap ngtech/tap   # Required on Homebrew 7+
brew install --cask ngtech/tap/x2goclient
```

## Available Casks

| Cask | Description | Upstream |
| :--- | :--- | :--- |
| `x2goclient` | Native Apple Silicon (`arm64`) X2Go Client patched for modern macOS | [ngtech/x2goclient-macos](https://github.com/ngtech/x2goclient-macos) |

## Notes

- `x2goclient` is ad-hoc signed (not Apple-notarised). If macOS Gatekeeper blocks it on first launch, run:
  ```bash
  xattr -dr com.apple.quarantine /Applications/x2goclient.app
  ```
- XQuartz is installed automatically as a cask dependency (`depends_on cask: "xquartz"`).
