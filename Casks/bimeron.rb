cask "bimeron" do
  on_macos do
    version "0.5.0,8"
    sha256 "e2ae85ca47844351a52a156cdfdc49fc825cb18c28b0eb0b372e0311da29a24b"

    url "https://github.com/bimeron/bimeron-apple/releases/download/v#{version.csv.first}/bimeron-macos-#{version.csv.first}.dmg"
    name "Bimeron Direct"
    homepage "https://github.com/bimeron/bimeron-apple"

    depends_on macos: :sonoma

    app "Bimeron Direct.app"
  end
  on_linux do
    arch arm: "arm64", intel: "amd64"

    version "0.5.0"
    sha256 arm64_linux:  "1d9ed2b213fa4de4df994c82db4b1a9e4eb93b0756035f955a2355e478656659",
           x86_64_linux: "74031809589fb862131bf47377adc5ec15799a33fd2e1c436a9b1e54279ec747"

    url "https://github.com/bimeron/bimeron-desktop/releases/download/v#{version}/bimeron-desktop-#{version}-linux-#{arch}.deb"
    name "Bimeron Desktop"
    homepage "https://github.com/bimeron/bimeron-desktop"

    container type: :naked

    installer script: {
      executable: "/usr/bin/apt-get",
      args:       ["install", "-y", "#{staged_path}/bimeron-desktop-#{version}-linux-#{arch}.deb"],
      sudo:       true,
    }

    uninstall script: {
      executable: "/usr/bin/apt-get",
      args:       ["remove", "-y", "bimeron-desktop"],
      sudo:       true,
    }
  end

  desc "VPN client"

  livecheck do
    skip "Prereleases are reviewed manually"
  end
end
