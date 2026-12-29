cask "track-draw" do
  version "0.2.0"
  sha256 "59ed1bc62fb3114488d719c6ceb2689b15f63b6b76691abab5cb39fca3d3bb27"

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
