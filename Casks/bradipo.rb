cask "bradipo" do
  version "0.1.7"
  sha256 "15d54f82facf802a16e457a8e322bd59c8ebf1f4c8978ed690f7195c803167f3"

  url "https://github.com/marcoieni/bradipo/releases/download/v#{version}/bradipo-#{version}.dmg"
  name "bradipo"
  desc "Menu bar break reminder"
  homepage "https://github.com/marcoieni/bradipo"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "bradipo.app"

  # bradipo isn't notarized, so macOS would block each new version until users
  # allow it in System Settings.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/bradipo.app"]
  end

  uninstall quit: "com.marcoieni.bradipo"

  zap trash: "~/Library/Preferences/com.marcoieni.bradipo.plist"

  caveats <<~EOS
    bradipo isn't notarized by Apple. This cask removes its quarantine, so macOS
    opens it without Gatekeeper's check.
  EOS
end
