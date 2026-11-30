cask "bradipo" do
  version "0.1.3"
  sha256 "3c3a1d367f5f073b521eebe8cb17ce74aca34fc51789cd925a12a1c1969063be"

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
