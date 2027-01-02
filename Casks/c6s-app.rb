cask "c6s-app" do
  version "0.7.24"
  sha256 "a3cdb2936371839b1b773e8d081476cc2f86e054b6e577fe7fefc1ff34849652"

  url "https://github.com/c6svault/homebrew-tap/releases/download/c6s-macos-v#{version}/c6s-macos_#{version}_darwin_universal.zip"
  name "c6s"
  desc "Native encrypted vault client for c6s"
  homepage "https://c6svault.com/"

  livecheck do
    url :url
    regex(/^c6s-macos[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "c6s.app"

  zap trash: [
    "~/Library/Application Scripts/link.whitekiwi.c6s.desktop",
    "~/Library/Containers/link.whitekiwi.c6s.desktop",
  ]
end
