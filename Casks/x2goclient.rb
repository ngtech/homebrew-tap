cask "x2goclient" do
  version "4.1.2.4"
  sha256 "c4a9c6e056242312d51ff09e09b9c37a218b0761883a5f434be00859a9940a03"

  url "https://github.com/ngtech/x2goclient-macos/releases/download/v#{version}-macos-arm64/X2GoClient-#{version}-macos-arm64.dmg"
  name "X2Go Client"
  desc "Remote desktop client patched for Apple Silicon"
  homepage "https://github.com/ngtech/x2goclient-macos"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)-macos-arm64$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on cask: "xquartz"
  depends_on :macos

  app "x2goclient.app"

  zap trash: [
    "~/.x2go",
    "~/.x2goclient",
    "~/Library/Application Support/CrashReporter/x2goclient_*.plist",
    "~/Library/Preferences/org.x2go.x2goclient.plist",
    "~/Library/Preferences/x2goclient.plist",
  ]

  caveats <<~EOS
    This build is ad-hoc signed (not Apple-notarised). If macOS Gatekeeper blocks it on first launch, run:
      xattr -dr com.apple.quarantine /Applications/x2goclient.app
  EOS
end
