class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge/tree/main/crates/cageforge-cli"
  version "0.17.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6affe8637d2b071692d0aa9c02fef7243777ab756bbf02216ead434a7085a7dd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "fd83482b624199dce0ec950c6224b877561a0638b15474c92f8d3652167c56c4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c7e408253ae56a93ca75e3da28d274e7f111b5595ffc709dba33b5882bed89f3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.17.0/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "32ce0b14df50dbb4253d9262bbf94255b9a301fe1107aff41edbcf405cbd612a"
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
