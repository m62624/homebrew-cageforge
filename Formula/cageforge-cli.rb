class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.17.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "cf34af8962cb764c5ece9e956674813cb5d8501212cf29d5477465b807de5a77"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "08622cf2115e1b714d0f67b69ea5c597f8b516efee7e5796143b593545bf57c2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da5392a1351607716bf3c561c26ff23a7c92c47e0cf67465cd8d22e682624685"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3ab4c3a87b7d939f38cb08897a4c8b6290b7841ac0e74d301f407f0e8c728a34"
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
    assert_equal (man1/"cageforge-cli.1").binread, output.b
  end
end
