class C6sCli < Formula
  desc "Agent-friendly client for c6s — Cerberus"
  homepage "https://c6svault.com/"
  url "https://github.com/c6svault/homebrew-tap/releases/download/c6s-v0.19.0/c6s_v0.19.0_darwin_arm64.tar.gz"
  version "0.19.0"
  sha256 "3226514e4022be6f0cb6db6eface6b8bd9b3044de13a1e961104390a41e6d783"
  license "GPL-3.0-only"
  version_scheme 1

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "c6s"
  end

  test do
    assert_match "c6s v#{version}", shell_output("#{bin}/c6s version")
    assert_match "--remote [--title <title>] [--kind <kind>]", shell_output("#{bin}/c6s item edit --help")
    assert_match "--create-field", shell_output("#{bin}/c6s item set --help")
    assert_match "--resume", shell_output("#{bin}/c6s attachment upload --help")
    assert_match "--revision", shell_output("#{bin}/c6s attachment policy --help")
    assert_match "--resume", shell_output("#{bin}/c6s attachment policy --help")
    assert_match "--item <local-item-id>", shell_output("#{bin}/c6s vault upload --help")
    assert_match "credential-store", shell_output("#{bin}/c6s doctor --help")
    assert_match "outputSuppressed", shell_output("#{bin}/c6s request execute --help")
    assert_match "typed wait diagnostics on stderr", shell_output("#{bin}/c6s request wait --help")
    assert_match "--min-validity", shell_output("#{bin}/c6s otp get --help")
    assert_match "--duration", shell_output("#{bin}/c6s otp session --help")
    assert_match "--ungrouped", shell_output("#{bin}/c6s item list --help")
    assert_match "--group-state", shell_output("#{bin}/c6s item list --help")
    assert_match "--name-stdin", shell_output("#{bin}/c6s item group --help")
    settings = JSON.parse(shell_output("#{bin}/c6s request config --json"))
    assert_equal 900, settings.fetch("approvalTTLSeconds")
    assert_equal 900, settings.fetch("executionTTLSeconds")
    assert_match "unknown command: agent", shell_output("#{bin}/c6s agent 2>&1", 2)
  end
end
