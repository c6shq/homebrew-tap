cask "c6s-app" do
  version "0.8.0"
  sha256 "7442d8b64090460650c8fc9ff80cf85f4e72788df05191a1cd119bb462c4599b"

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
