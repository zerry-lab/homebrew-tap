cask "battsafe" do
  version "2.0.6"
  sha256 "c2fd6b4b0fcf01c44d7e063f10965146b8327d18d2bb26191aa25f1ebd6604d6"

  url "https://github.com/zerry-lab/battsafe-releases/releases/download/v2.0.6/BattSafe.zip"
  name "BattSafe"
  desc "Battery charge limit manager for Apple Silicon Macs"
  homepage "https://github.com/zerry-lab/battsafe-releases"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "BattSafe.app"

  postflight_steps do
    run "/bin/chmod",
        args: ["+x", "{{appdir}}/BattSafe.app/Contents/MacOS/BattSafeHelper"],
        sudo: false
  end

  uninstall launchctl: "com.cyj.battsafe.helper",
            quit:      "com.cyj.battsafe",
            delete:    [
              "/Library/PrivilegedHelperTools/com.cyj.battsafe.helper",
              "/Library/PrivilegedHelperTools/com.cyj.battsafe.helper.client-requirement",
              "/Library/LaunchDaemons/com.cyj.battsafe.helper.plist",
            ]

  zap trash: [
    "~/Library/Preferences/com.cyj.battsafe.plist",
    "~/Library/Caches/com.cyj.battsafe",
    "~/Library/Logs/com.cyj.battsafe",
  ]

  caveats <<~EOS
    Open BattSafe after installation or reinstallation. Approve the
    administrator prompt to register the helper for charge control.

    If macOS cannot verify BattSafe, check the download source first.
    If you trust this copy, try opening it, then choose Open Anyway
    in System Settings > Privacy & Security.
  EOS
end
