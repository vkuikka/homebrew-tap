cask "thermal-guard" do
  version "1.3"
  sha256 "a4ea780c8b004b5edbf108347397c53aec43419ffb48eb8ad531eb28ab5bb1a6"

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
