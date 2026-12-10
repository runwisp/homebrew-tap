class Runwisp < Formula
  desc "Cron and process supervisor with run history, logs, web UI and TUI"
  homepage "https://runwisp.com"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.13.0/runwisp-darwin-arm64.tar.gz"
      sha256 "2ecc7070ae5de295e0b84868108e3b5eae0c71a8778c694d046d1ce47600ba5a"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.13.0/runwisp-darwin-x64.tar.gz"
      sha256 "45df55eff0bc01d7d8e738cd83a9fa1987e44cc24d406e493222114fed00c4a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.13.0/runwisp-linux-arm64.tar.gz"
      sha256 "ff6d9fe82d20032813a3c67341270c6de9293e2598569f89cc77292923d92ac1"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.13.0/runwisp-linux-x64.tar.gz"
      sha256 "4bb33ff2bf39f3658fa45d09f6242c03eac7a5583c3a3f7efac95ccf4f142a66"
    end
  end

  # The binary sits in libexec beside a .runwisp-source marker, which the
  # update check reads as its install source. bin only gets a symlink, so the
  # dotfile never lands in the shared <prefix>/bin.
  def install
    libexec.install "runwisp"
    (libexec/".runwisp-source").write "homebrew\n"
    bin.install_symlink libexec/"runwisp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runwisp --version")
  end
end
