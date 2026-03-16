class Ttail < Formula
  desc "Small program to display last N lines of output."
  homepage "https://github.com/DTchebotarev/ttail"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.2/ttail-aarch64-apple-darwin.tar.xz"
      sha256 "714a0664d2855f47ad0d414ff3f92a6b952d8d468802de98cdf837766107b180"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.2/ttail-x86_64-apple-darwin.tar.xz"
      sha256 "a0f09037cc56b3e90c040b63c3eaebd0580d4fcb1eec94461f8dcf6e322b0640"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.2/ttail-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0b0b0793ced2133642585ee531aac469fab10e059f062be21e092077ea081b8c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/DTchebotarev/ttail/releases/download/v0.3.2/ttail-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9eff410a68f068f2ded575288a5d30222f059701f0a40a4aab2c6905ac782207"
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
