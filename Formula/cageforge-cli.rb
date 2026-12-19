class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge"
  version "0.14.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "8d2adc3fc19ba27e191c725796d2e8b5a4c60e68acfd03128ac2cfc888f612c5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "dbfcb801e85d13c73ea6d78f98ad10350711185ec16392482e19c7a7625a3f5f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bb224da9ea4a7682021e58cc0f8c05f1aea74a5c60cc526b7ccea420df6f9ee1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a0ebfa5763ce6515122e341c78f2d8d0be0b0d90457e324444c3d258265095a9"
    end
  end
  license "Apache-2.0"

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "cageforge-cli"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "cageforge-cli"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "cageforge-cli"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "cageforge-cli"
    end

    man1.mkpath
    (man1/"cageforge-cli.1").write Utils.safe_popen_read(bin/"cageforge-cli", "manual", "--format", "man")

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    output = shell_output("#{bin}/cageforge-cli manual --format man")
    assert_match "Cageforge #{version}", output
    assert_equal (man1/"cageforge-cli.1").read, output
  end
end
