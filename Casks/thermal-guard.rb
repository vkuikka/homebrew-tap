cask "thermal-guard" do
  version "1.4"
  sha256 "6828af8c6bdcee2579b2e841c66ff1e36f0c5afeb59a27a4ecf4e0da79911d98"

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
