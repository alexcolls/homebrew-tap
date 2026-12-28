class GmailCli < Formula
  desc "Unofficial command line and full-screen inbox for Gmail"
  homepage "https://github.com/alexcolls/gmail-cli"
  version "1.0.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.1/gmail-cli-aarch64-apple-darwin.tar.xz"
      sha256 "66f8a8a4b0a10e51192cc9cbea8fccb1ad73a7249c9ff7ce6453417da5647be4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.1/gmail-cli-x86_64-apple-darwin.tar.xz"
      sha256 "f940e339386661bf3475c2fb48091c9e760b137a4c0dc94f3d0df64eda6f0b32"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.1/gmail-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "cc09cde356ea31b605e4ca8249f1ac5efc12a0d0fa04cd35279e28e0128b97a3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/alexcolls/gmail-cli/releases/download/v1.0.1/gmail-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "71a19275a6ac735316b184ba7792454ffed78b45d6f0aa018344956563110e89"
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
