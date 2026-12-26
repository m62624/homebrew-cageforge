class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.16.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.16.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "9b5caeeaa41b2f130dc5b09f09e661eed3113189b53de6ff688016923776c196"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.16.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "69f2cbab4df485eec6b48f13591d43d6522c0947e244fb121e60778e2f55a702"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.16.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e6084d0db6a1b5f2ceaacadcc5968d77f2443f442e51d059cd6f65afdf89848c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.16.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ff891f92b1f5a970a4b79f372cf9e988357e5abcefe85e25817a1fa635f8cc45"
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
