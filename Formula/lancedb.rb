class Lancedb < Formula
  desc "Command-line client for LanceDB"
  homepage "https://lancedb.com"
  version "0.42.0"
  license "Apache-2.0"

  archive = "https://github.com/lancedb/lancedb/releases/download/v#{version}/lancedb-v#{version}"

  on_macos do
    url "#{archive}-aarch64-apple-darwin.tar.gz"
    sha256 "21087ed2264acd670ca3722d8492127e1484b31fd9ea15c81053767b0d07a9ff"

    depends_on arch: :arm64
    depends_on macos: :sonoma
  end

  on_linux do
    on_arm do
      url "#{archive}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d2c6976a2ad5dc0c559d1e1c19286274c61214701986db4214795dad351b10c"
    end
    on_intel do
      url "#{archive}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1e862b4d91d54e4cab6cd01c5684953632baf5e346424cec9d9df68a4ad3a9c"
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
