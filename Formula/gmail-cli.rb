class GmailCli < Formula
  desc "Unofficial command line and full-screen inbox for Gmail"
  homepage "https://github.com/alexcolls/gmail-cli"
  version "1.0.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.0/gmail-cli-aarch64-apple-darwin.tar.xz"
      sha256 "db8d60aa3a6032c1a28a32e133cff59885bf256f6d7e3a2539107e694737a4aa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.0/gmail-cli-x86_64-apple-darwin.tar.xz"
      sha256 "ad6e3c15a2a4ba2957918fa96ac28558341f781286a3264625b8de575f6b9067"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.0/gmail-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c0096a073c77f7bc7d76dcfd0ae35935069a9191223d32fea7da74dc9637e77d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.0/gmail-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4d58b222e984ae49bc2fc8ca8489a57cb9ce0c8377242e3dd26a388742b937c8"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-pc-windows-gnu": {},
    "x86_64-unknown-linux-gnu": {}
  }

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "gmail"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gmail"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gmail"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gmail"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
