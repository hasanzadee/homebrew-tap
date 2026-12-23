cask "convertino" do
  arch arm: "arm64", intel: "x64"

  version "1.6.0"
  sha256 arm:   "4d937051b891b72ac3a237b562be90fe82feb6a9972e4603212a7efe3545ba07",
         intel: "cefd52408f8367830efaaeeccbaf52a9444757fcd4820dd8656fc5fe0ab16093"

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
