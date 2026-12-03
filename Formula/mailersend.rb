class Mailersend < Formula
  desc "Command-line interface for the MailerSend API"
  homepage "https://github.com/mailersend/mailersend-cli"
  version "3.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.2.0/mailersend-aarch64-apple-darwin.tar.gz"
      sha256 "7632ff9afb9fe5ca9862ea667748ed956c664fcb8b846194c1c7d3621bd730ef"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.2.0/mailersend-x86_64-apple-darwin.tar.gz"
      sha256 "a529c152d2c1a65875992548032a1035d7f8a4086d6fc56d1d8c786d70f7380e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.2.0/mailersend-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "abdd43345ebb243ada2d1d6c048e607acd6c4fe6d6b9d9c1cf9821cf9df2191f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.2.0/mailersend-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbf4ec03961939a8721c0ebc798aa00e99503019e46fb1a90c3a144dd6c5438a"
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
