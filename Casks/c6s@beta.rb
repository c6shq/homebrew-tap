cask "c6s@beta" do
  version "0.6.0-beta.3"
  sha256 "efc10ec464c81a51026f0579987acd8823301f07ea504a3323d097da9a2bd72e"

  url "https://github.com/c6svault/homebrew-tap/releases/download/cerberus-beta-v#{version}/Cerberus-Beta_#{version}_darwin_universal.zip"
  name "Cerberus Beta"
  desc "Concurrent beta of the native encrypted vault client for c6s"
  homepage "https://c6svault.com/"

  livecheck do
    url "https://github.com/c6svault/homebrew-tap.git"
    regex(/^cerberus-beta[._-]v?(.+)$/i)
  end

  depends_on macos: :sonoma

  app "Cerberus Beta.app"

  zap trash: [
    "~/Library/Application Scripts/link.whitekiwi.c6s.desktop.beta",
    "~/Library/Containers/link.whitekiwi.c6s.desktop.beta",
  ]
end
