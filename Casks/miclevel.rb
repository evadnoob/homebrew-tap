cask "miclevel" do
  version "1.0.0"
  sha256 "4bdc32bbf94e0fc86c303be678df34ac80c9fb41f11c1c2b1aec91228def1cb5"

  url "https://github.com/evadnoob/mic-input-level-manubar/releases/download/v#{version}/MicLevel-#{version}.zip"
  name "MicLevel"
  desc "Menu bar meter for microphone input level"
  homepage "https://github.com/evadnoob/mic-input-level-manubar"

  depends_on macos: :ventura

  app "MicLevel.app"

  # MicLevel is not notarized, so remove the quarantine flag to let it open normally.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "MicLevel.app"], chdir: "{{appdir}}"
  end

  uninstall quit: "dev.davidboon.MicLevel"

  zap trash: "~/Library/Preferences/dev.davidboon.MicLevel.plist"
end
