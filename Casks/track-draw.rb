cask "track-draw" do
  version "0.1.0"
  sha256 "07e42f3282a25352d7792cb6a9883a92080d070fa939f7988a96f7d7dd854066"

  url "https://github.com/izanmaizan/track/releases/download/v#{version}/TRACK-v#{version}-macos-universal.zip",
      verified: "github.com/izanmaizan/track/"
  name "TRACK"
  desc "Draw on your screen with the trackpad"
  homepage "https://openstrack.vercel.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :monterey"

  app "TRACK.app"

  caveats <<~EOS
    TRACK is not notarized by Apple yet, so macOS blocks the first launch.
    Open System Settings, Privacy & Security, and choose Open Anyway.
  EOS
end
