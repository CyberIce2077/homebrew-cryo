cask "cryo" do
  version "0.1.14"
  sha256 "ce8502e3f6a845673b8deb3d993f933ce3a1fb1c5d4b1c45937e1b3ca76707a3"

  url "https://github.com/CyberIce2077/cryo/releases/download/v#{version}/Cryo-#{version}.zip"
  name "Cryo"
  desc "Menu bar meeting recorder with on-device transcription and an MCP server"
  homepage "https://github.com/CyberIce2077/cryo"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Cryo.app"
  binary "#{appdir}/Cryo.app/Contents/MacOS/Cryo", target: "cryo"

  # Cryo is signed but not notarized, so Gatekeeper would block the download; lift its quarantine flag.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Cryo.app"]
  end

  uninstall quit: "io.github.cyberice2077.cryo"

  zap trash: [
    "~/Library/Application Support/Cryo",
    "~/Library/Application Support/FluidAudio/Models/parakeet-ultra",
    "~/Library/Application Support/FluidAudio/Models/speaker-diarization",
    "~/Library/Preferences/io.github.cyberice2077.cryo.plist",
  ]
end
