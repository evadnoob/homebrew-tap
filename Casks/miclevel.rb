cask "miclevel" do
  version "1.0.1"
  sha256 "318e2f7d6294b2ee3913f769eb722037f35e338badc7b677e10d9e23adeeed58"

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
