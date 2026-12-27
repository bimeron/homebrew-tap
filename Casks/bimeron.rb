cask "bimeron" do
  version "0.5.0"
  sha256 "3a11759468ea23469e33ff17d6b5d39e354dbbd5352292b1a7abead6f514981c"

  url "https://github.com/bimeron/bimeron-apple/releases/download/v#{version}/bimeron-macos-#{version}.dmg"
  name "Bimeron Direct"
  desc "VPN client"
  homepage "https://github.com/bimeron/bimeron-apple"

  livecheck do
    skip "Prereleases are reviewed manually"
  end

  depends_on macos: ">= :sonoma"

  app "Bimeron Direct.app"
end
