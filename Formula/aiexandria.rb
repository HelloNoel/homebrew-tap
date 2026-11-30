class Aiexandria < Formula
  desc "MCP server for Git documentation with optional semantic search"
  homepage "https://hellonoel.github.io/aiexandria/"
  license "Apache-2.0"

  depends_on "git"

  on_macos do
    on_arm do
      url "https://github.com/HelloNoel/aiexandria/releases/download/v0.6.0/aiexandria-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "8da697f7b0c78ac643ca2d0ca862ac25ce6cabd107064df1861993108516bd2f"
    end
    on_intel do
      url "https://github.com/HelloNoel/aiexandria/releases/download/v0.6.0/aiexandria-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "62334e54475c58e97de59290f78035f770ff92e34aa0e6d6508bef4f1b72589f"
    end
  end

  on_linux do
    on_arm do
      depends_on arch: :arm64
      url "https://github.com/HelloNoel/aiexandria/releases/download/v0.6.0/aiexandria-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "73f45622e99d20ccd72b7c946745af8e9d154e0a051193bd958489a5860e2448"
    end
    on_intel do
      depends_on arch: :x86_64
      url "https://github.com/HelloNoel/aiexandria/releases/download/v0.6.0/aiexandria-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a593f618dcd983380c93ce56c18b0e664b9a5618e83073b36b2b7bacf4cbdb24"
    end
  end

  def install
    bin.install "aiexandria"
  end

  test do
    assert_match "aiexandria #{version}", shell_output("#{bin}/aiexandria --version")
    (testpath/"README.md").write("# Homebrew test\n\nDocumentation for a local source.\n")
    output = shell_output("#{bin}/aiexandria generate --repo #{testpath} --no-search --no-nested")
    assert_match "README.md", output
    assert_match "kind: doc", output
  end
end
