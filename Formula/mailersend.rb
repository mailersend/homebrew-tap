class Mailersend < Formula
  desc "Command-line interface for the MailerSend API"
  homepage "https://github.com/mailersend/mailersend-cli"
  version "3.5.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.5.0/mailersend-aarch64-apple-darwin.tar.gz"
      sha256 "486fdab9fe3ce867e73d4f68a21457c7209216ea5a8d06dab1b6e819d52ec5d3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.5.0/mailersend-x86_64-apple-darwin.tar.gz"
      sha256 "43cc3f62e31a381205d171e47ca37d95f434accf998407912928f04cec57c84c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.5.0/mailersend-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e018da1fbe5622a79ae98f453bc981f0a62f4b30608c9112a25f0883c8e72066"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.5.0/mailersend-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59b9cfbbfa23f20d47506c688b0c2a85e32dbe89c34bf39f750356e278116c2c"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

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
      bin.install "mailersend"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "mailersend"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "mailersend"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "mailersend"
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
