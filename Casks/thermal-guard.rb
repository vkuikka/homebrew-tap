cask "thermal-guard" do
  version "1.0"
  sha256 "57e7894750384313a4b848606bf0701d3e12efec77edbfaee0681eda62e19e3d"

  url "https://github.com/vkuikka/thermal-guard/releases/download/v#{version}/ThermalGuard-#{version}.zip"
  name "Thermal Guard"
  desc "Menu bar app that shows the CPU temperature and controls the fans"
  homepage "https://github.com/vkuikka/thermal-guard"

  depends_on arch: :x86_64
  depends_on macos: :sonoma

  app "Thermal Guard.app"

  uninstall quit:   "com.vkuikka.thermalguard",
            delete: [
              "/etc/sudoers.d/thermal-guard",
              "/usr/local/libexec/thermal-guard-helper",
            ]

  zap trash: "~/Library/Preferences/com.vkuikka.thermalguard.plist"
end
