class CageforgeCli < Formula
  desc "Command-line tool for running untrusted programs in Cageforge sandboxes"
  homepage "https://github.com/m62624/cageforge"
  version "0.14.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.1/cageforge-cli-aarch64-apple-darwin.tar.xz"
      sha256 "83bb51626971f8130a897b5d1add7af1ade853059029e2ef7a56728361514e95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.1/cageforge-cli-x86_64-apple-darwin.tar.xz"
      sha256 "468efe1bf43dd607531071c08b498fb9c335a5b9986607caecda83cb368319d1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.1/cageforge-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "15a09cfb7c3998da0be087eccfcfde8d1be7454bfc1960dbe683a04a7f98f357"
    end
    if Hardware::CPU.intel?
      url "https://github.com/m62624/cageforge/releases/download/v0.14.1/cageforge-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "967a4f14c51ffa9da7590ac68140b94e0284aeda892f7a2b6d0f202a9993090a"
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
