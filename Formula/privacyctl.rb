class Privacyctl < Formula
  desc "Local macOS CLI tool for redacting sensitive fields in PDFs and images"
  homepage "https://github.com/madneal/privacyctl"
  version "0.1.1"
  license "Apache-2.0"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_arm64.tar.gz"
      sha256 "1ca61dbce1de8af7f71e685f9b5fd562f0a5e65065233d7ae833305a67ff896d"
    else
      url "https://github.com/madneal/privacyctl/releases/download/v#{version}/privacyctl_v#{version}_darwin_amd64.tar.gz"
      sha256 "81db4cad73674f17743ec832fb81d8a989a2316093a28981dbb978fee98b6e33"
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
