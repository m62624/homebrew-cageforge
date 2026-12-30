class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.19.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.19.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2763ef683728bf68107d77557e7c787504d55fa4e1812df45185c86a2180449f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.19.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "42954c1d64f8c6f461224fc5a5d79d3fe696094d97c7466727ab1e024849be18"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.19.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cf6c1a3314b4ef38d77040137cc9638c811ea06c1ba499251e56337253356190"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.19.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cf3a7fdfb0df4a2c393ff73b203be947285f84bd3a0e34848ab93ece1473dd70"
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
