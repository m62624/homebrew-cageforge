class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge"
  version "0.15.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "1ed71f0b4a2bcf83c932f9359d3a3d41f2aba64e68fe43dfa3800e449b2851a5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "535db99afad9db5130c501c2c0efb7b5153a36b2bc6e0d224880cee45ee5bc4b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6f4b9a0c869c77790dbf2e88f2ba03cf33f2b452e6e704972f500bc87e1f25a1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d5ef8c792437f8a067ca5f834286328caa60670008025d2581f084274eb07624"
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
