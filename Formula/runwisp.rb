class Runwisp < Formula
  desc "Cron and process supervisor with run history, logs, web UI and TUI"
  homepage "https://runwisp.com"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.14.0/runwisp-darwin-arm64.tar.gz"
      sha256 "a4a834a6790db05df9dfed9b40113c9bd1116b2249c9248aa86d9b5db4ff25a7"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.14.0/runwisp-darwin-x64.tar.gz"
      sha256 "f5be4a542eb4066cd7d40eca31c6d8b47d705f52b72f871ad296e243c2dd2122"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/runwisp/runwisp/releases/download/v1.14.0/runwisp-linux-arm64.tar.gz"
      sha256 "4f9d6247520037232910478c2d0a77283a92ce5096944e9f7ed37f4fb980fdf3"
    else
      url "https://github.com/runwisp/runwisp/releases/download/v1.14.0/runwisp-linux-x64.tar.gz"
      sha256 "778bfa1c5e4f5b1f0444fec6b5164fff72fd273cd409657858c6bb3aecc07089"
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
