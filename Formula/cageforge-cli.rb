class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.20.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.20.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "2c006afb0ffcf2c79fd33f165245c701692c4df75bcb0ad6ed8b6eafd3180aa2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.20.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "d8c856d43efedc8d4b5ed3cdbd29f079b1c73cab983538e2e230299f377c630f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.20.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0a4aed5010f57273bcfbaf61dfeeffc640676c1c2f3d5a870c867140e20040c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.20.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e0ece09008ed0cce6ffd0c5d711af9a3f96846294d6fc44f410d9cc140962414"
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
