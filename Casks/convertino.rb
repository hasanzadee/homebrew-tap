cask "convertino" do
  arch arm: "arm64", intel: "x64"

  version "1.7.0"
  sha256 arm:   "ba33a69d5733b85594bfc13ac091463ba2deb960c97eaef8a41c99d646a617b5",
         intel: "fc2bcff1f06c9c77d830ff494f9ba76c87b495612322d799b385cc0eab6bff0b"

  url "https://github.com/hasanzadee/convertino/releases/download/v#{version}/convertino-macos-#{arch}.zip"
  name "Convertino"
  desc "Radial file converter that opens under the cursor while you drag"
  homepage "https://hasanzadee.github.io/convertino/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  installer script: {
    executable: "convertino/install.sh",
  }

  uninstall script: {
    executable: "convertino/install.sh",
    args:       ["--uninstall"],
  }

  zap trash: "~/Library/Application Support/Convertino"

  caveats <<~EOS
    Convertino isn't notarized by Apple. Its installer puts the app into ~/Applications
    and lifts the download quarantine for that copy.
  EOS
end
