class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge"
  version "0.15.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.1/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "d6351487b61619ce1bc18351de6677bce589aadc614db51a691343a0b4fe2858"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.1/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "5b359f7d7d4572c7184f0044eb1288d273fc6f14f42245d135577079dc84dcc7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.1/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4ca823adbb06327ea6cfa754e6e00c83af51d6b48d5855846babd890b114d7a9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.15.1/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "dc90e1dab5e4967eb2d31a29be7c182d78e71cd0146ebb5000569b8f5b28de60"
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
