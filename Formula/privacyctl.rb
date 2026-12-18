class Privacyctl < Formula
  desc "Local macOS CLI tool for redacting sensitive fields in PDFs and images"
  homepage "https://github.com/madneal/privacyctl"
  version "0.1.3"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_arm64.tar.gz"
      sha256 "60d570f13e79a29a785c3babb516803c69339ea25cd48f9380479120e897b9f9"
    else
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_amd64.tar.gz"
      sha256 "ddd15ecbb7adab5267553d2a6e2afa349590718de3efd020df1713aa8eb40c6b"
    end
  end

  def install
    bin.install "privacyctl"
    pkgshare.install "SKILL.md"
  end

  def caveats
    <<~EOS
      To enable the bundled AI agent skill:
        mkdir -p ~/.agents/skills/privacyctl
        ln -sf #{opt_pkgshare}/SKILL.md ~/.agents/skills/privacyctl/SKILL.md
    EOS
  end

  test do
    assert_match "privacyctl", shell_output("#{bin}/privacyctl --help")
  end
end
