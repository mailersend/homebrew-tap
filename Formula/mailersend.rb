class Mailersend < Formula
  desc "Command-line interface for the MailerSend API"
  homepage "https://github.com/mailersend/mailersend-cli"
  version "3.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.1.0/mailersend-aarch64-apple-darwin.tar.gz"
      sha256 "a95cdd736a8510eabe5afc839b24125e4f7e4c2635f34b4bae9fe4e9d138b514"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.1.0/mailersend-x86_64-apple-darwin.tar.gz"
      sha256 "aa39f01fb7dd0e926984bd7041f2b5981dcf80841706de0de5b712f2e9b9779d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.1.0/mailersend-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "80e1aff795726b8d14f352af6a364ae8a969c5c74cbb6568970ef2176aef9183"
    end
    if Hardware::CPU.intel?
      url "https://github.com/mailersend/mailersend-cli/releases/download/v3.1.0/mailersend-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9cf0fa9353c914dadc96b93aea692b27cc170257e010fe39bcfff09c911a4a55"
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
