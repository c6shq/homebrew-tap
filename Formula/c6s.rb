class C6s < Formula
  desc "Use passwords and keys from c6s without showing them to agents"
  homepage "https://c6svault.com/"
  url "https://github.com/c6svault/cli/releases/download/v0.21.1/c6s_v0.21.1_darwin_arm64.tar.gz"
  sha256 "462bd6f1ef82c86f2ede7fd07f7c1f9816428aacc3913a00dc01f33babde9832"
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
