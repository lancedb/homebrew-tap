class Lancedb < Formula
  desc "Command-line client for LanceDB"
  homepage "https://lancedb.com"
  version "0.42.1"
  license "Apache-2.0"

  archive = "https://github.com/lancedb/lancedb/releases/download/v#{version}/lancedb-v#{version}"

  on_macos do
    url "#{archive}-aarch64-apple-darwin.tar.gz"
    sha256 "a4e27953c81fc048e3622483804ce4411ef35714691dfe3c6a8cf474af370ffa"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    on_arm do
      url "#{archive}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "848818b61ed9ffe9599d3b26a1a3dd288292f8eb1ab9688298ee3f1d86918b34"
    end
    on_intel do
      url "#{archive}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3662075e4ad55671ad89d177f7a3cb8bb7c95559c46c5d2e642234072c57229a"
    end
  end

  def install
    if OS.linux? && Hardware::CPU.intel?
      missing = %w[avx2 fma f16c] - Hardware::CPU.flags
      odie "The LanceDB x86-64 binary requires CPU flags: #{missing.join(", ")}" if missing.any?
    end
    bin.install "lancedb"
    doc.install "RUST_THIRD_PARTY_LICENSES.html"
  end

  test do
    assert_equal "lancedb #{version}", shell_output("#{bin}/lancedb --version").strip
    assert_match "local", shell_output("#{bin}/lancedb profile list")
  end
end
