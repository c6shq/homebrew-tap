cask "c6s" do
  version "0.7.20"
  sha256 "0a5c36f108ef3827ed5254fc6e94d1bc6dc6f81a6bf306384775997f85f350bf"

  url "https://github.com/c6shq/homebrew-tap/releases/download/c6s-macos-v#{version}/c6s-macos_#{version}_darwin_universal.zip"
  name "c6s"
  desc "Native encrypted vault client for c6s"
  homepage "https://c6s.app/"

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
