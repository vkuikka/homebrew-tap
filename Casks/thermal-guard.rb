cask "thermal-guard" do
  version "1.2"
  sha256 "a0d45144601e3190db65c4b9207cab46a0e7209c5c2443177d734582f434cd6e"

  url "https://github.com/vkuikka/thermal-guard/releases/download/v#{version}/ThermalGuard-#{version}.zip"
  name "Thermal Guard"
  desc "Menu bar app that shows the CPU temperature and controls the fans"
  homepage "https://github.com/vkuikka/thermal-guard"

  depends_on macos: :sonoma

  app "Thermal Guard.app"

  uninstall quit:   "com.vkuikka.thermalguard",
            delete: [
              "/etc/sudoers.d/thermal-guard",
              "/usr/local/libexec/thermal-guard-helper",
            ]

  zap trash: "~/Library/Preferences/com.vkuikka.thermalguard.plist"
end
