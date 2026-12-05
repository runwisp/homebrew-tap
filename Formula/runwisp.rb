class Runwisp < Formula
  desc "Cron and process supervisor with run history, logs, web UI and TUI"
  homepage "https://runwisp.com"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.12.0/runwisp-darwin-arm64.tar.gz"
      sha256 "6879679eecac2ec3e803bc1c6cc24ef9825760148deb1b3098633d8c200648c1"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.12.0/runwisp-darwin-x64.tar.gz"
      sha256 "355aaa0be3b569d6854996e8f4ac9822616e7dd7625821273945661a72f9befa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.12.0/runwisp-linux-arm64.tar.gz"
      sha256 "360b806a0e54211774fa13834fefe0ae8d2626c88c88c3e123ead7cbdedfd0f7"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.12.0/runwisp-linux-x64.tar.gz"
      sha256 "827d10e71466b28ad935a166a4ce5716cc9001b989d7ec8923185f4e1155b7d5"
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
