class Ttail < Formula
  desc "Small program to display last N lines of output."
  homepage "https://github.com/DTchebotarev/ttail"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.3/ttail-aarch64-apple-darwin.tar.xz"
      sha256 "c4469ff90639b5bebd78d5c88beafd758aaafb44e86d28d2b344eb5e842e2003"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.3/ttail-x86_64-apple-darwin.tar.xz"
      sha256 "8847193cb26ce39f1ac44d7ebb98759747e2e90a20f4f575a0989355ca254beb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.3/ttail-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9d962a5bcef139ebb95375488a7e4c63000f5bb953d4058867fd6810d9f07430"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.3/ttail-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3778af4b9932c27e742fec02c89b0a92f557a8a39008696fc939f6ed6b6dab0b"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
    bin.install "ttail" if OS.mac? && Hardware::CPU.arm?
    bin.install "ttail" if OS.mac? && Hardware::CPU.intel?
    bin.install "ttail" if OS.linux? && Hardware::CPU.arm?
    bin.install "ttail" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
