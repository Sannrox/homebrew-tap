class Sekai < Formula
  desc "Portable local SQLite ontology"
  homepage "https://github.com/Sannrox/sekai-chisei"
  version "0.2.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.1/sekai-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "e2320730cdf439184117f0abd27c4274ac95bd96fd94abb8096e76e3b04d3181"
    else
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.1/sekai-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "950d1b3d1d72a9f3c6fc7e461def0b58dcff5ffe7959ed66311a88f6d4bd06bd"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.1/sekai-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e52ac966e67096667632e9f4bb31c4e37a84b21babeca431ba95b1b065ffa87"
    else
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.1/sekai-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd857b79acf332c8121decd0c702ecf8dd3e42b708a5a9078f5d6d7668f83d9f"
    end
  end

  def install
    bin.install "sekai"
  end

  test do
    system bin/"sekai", "--db", testpath/"knowledge.db", "init"
  end
end
