cask "track-draw" do
  version "0.2.1"
  sha256 "c13258a1dd114025f170e6a2f7f4c673fd4d70a4746ab93c42fbfcec72ccbf12"

  url "https://github.com/izanmaizan/track/releases/download/v#{version}/TRACK-v#{version}-macos-universal.zip",
      verified: "github.com/izanmaizan/track/"
  name "TRACK"
  desc "Draw on your screen with the trackpad"
  homepage "https://openstrack.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "TRACK.app"

  caveats <<~EOS
    TRACK is not notarized by Apple yet, so macOS blocks the first launch.
    Open System Settings, Privacy & Security, and choose Open Anyway.
  EOS
end
