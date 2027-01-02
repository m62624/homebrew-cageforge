class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.21.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.21.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d0cb835dd9692dd02b510bd2480e2987a2181bc037e6f71f7b2b1eba91c3d4ad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.21.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "8e633dd7a5a1bdb1461c35839227e5ada2853b084147f1809c49664977a56668"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.21.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e4d04f1e56c461ad08690b6b549a34349902012a2402cfc0f687a01772091333"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.21.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "22b404895e2a41ea7e00eb1fbbe46d42d778f685502637a0ea744a03c48443ab"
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
