cask "convertino" do
  arch arm: "arm64", intel: "x64"

  version "1.5.0"
  sha256 arm:   "aece599ddbc6cfb13f3c3c99ffc21463227ba43c8c3d7f75f0fd5014d92c12e4",
         intel: "eed4b171254811ef467434ec9d2e7e98cf046821981db5b19afb6bfb8faad825"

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
