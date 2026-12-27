cask "cerberus" do
  version "0.7.15"
  sha256 "c20933724b44b315d2b07425072959b3d4d18546d3d65443208380fffc93bd4f"

  url "https://github.com/c6shq/homebrew-tap/releases/download/cerberus-v#{version}/Cerberus_#{version}_darwin_universal.zip"
  name "c6s"
  desc "Native encrypted vault client for c6s"
  homepage "https://c6s.app/"

  livecheck do
    url :url
    regex(/^cerberus[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on macos: :sonoma

  app "Cerberus.app"

  zap trash: [
    "~/Library/Application Scripts/link.whitekiwi.c6s.desktop",
    "~/Library/Containers/link.whitekiwi.c6s.desktop",
  ]
end
