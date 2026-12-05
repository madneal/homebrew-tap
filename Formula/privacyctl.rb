class Privacyctl < Formula
  desc "Local macOS CLI tool for redacting sensitive fields in PDFs and images"
  homepage "https://github.com/madneal/privacyctl"
  version "0.1.2"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_arm64.tar.gz"
      sha256 "e8371cf21ee3197602a0e15f432e366f82136ee6ba6da271f403f14d4ffdec1d"
    else
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_amd64.tar.gz"
      sha256 "10e059b084d0e88bf9b396d73d72b26b9a66615987f0fb5314c3cbaa25d87423"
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
