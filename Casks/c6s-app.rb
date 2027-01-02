cask "c6s-app" do
  version "0.7.25"
  sha256 "ae8b8fe3ec5e909e9e6749cf97e76c77da8a92b4ef0a90dd01fc8ef77f808306"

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
