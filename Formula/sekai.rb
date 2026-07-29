class Sekai < Formula
  desc "Portable local SQLite ontology"
  homepage "https://github.com/Sannrox/sekai-chisei"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.0/sekai-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "d94f05f24a5978f6983d9a0293305dd9e88b5d9f36a954ec6891dc7653f1a8d1"
    else
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.0/sekai-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "84f81ab476a706d3f96ce28f84df472cec83bdda5fd559520a672f0464571e76"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.0/sekai-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "871baaef53a9915f783a6a984413d4470ed983ee80f2db221fc99ca80f6452d9"
    else
      url "https://github.com/Sannrox/sekai-chisei/releases/download/v0.2.0/sekai-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb1895bef5be6ae30a638d559759c341b63c7a32ae7d0e6b22b93da0eaf191f2"
    end
  end

  def install
    bin.install "sekai"
  end

  test do
    system bin/"sekai", "--db", testpath/"knowledge.db", "init"
  end
end
