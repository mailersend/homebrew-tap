class Mailersend < Formula
  desc "Command-line interface for the MailerSend API"
  homepage "https://github.com/mailersend/mailersend-cli"
  version "3.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.3.0/mailersend-aarch64-apple-darwin.tar.gz"
      sha256 "6e2e59cb029a4bfbcf2d71cd9ca5ed01251cfd6e3c7b37ca886b3eb601823d30"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.3.0/mailersend-x86_64-apple-darwin.tar.gz"
      sha256 "8f6a9ab56d1dc4945d6ff597e50c850c5d159c4bf9c5dae8ff96e1366744b641"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.3.0/mailersend-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eed13ab5e4eaf8eb2f73ff297817cfeb626eb5ae67048100be110f99e03a1b78"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.3.0/mailersend-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "16297b8e7668fb61ad35217fb60825f3bb2065304765fc1f1bdf34ede2afac13"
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
