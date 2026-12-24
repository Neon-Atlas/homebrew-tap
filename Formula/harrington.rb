class Harrington < Formula
  desc "Build apps with AI models, from idea to release, in your terminal"
  homepage "https://harrington.technology"
  url "https://github.com/Neon-Atlas/harrington/releases/download/v1.2.1/harrington-1.2.1.tar.gz"
  sha256 "23d0ede7bdc14b254dce4fcf23af03f5262a2ebb38f43bb75a23575ef9ce0f38"
  version "1.2.1"

  depends_on arch: :arm64
  depends_on :macos
  depends_on "node@26"

  # Proprietary: see LICENSE in the download and harrington.technology/terms.
  license :cannot_represent

  def install
    libexec.install Dir["*"]
    (bin/"harrington").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node@26"].opt_bin}/node" "#{libexec}/lib/harrington.mjs" "$@"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/harrington --version")
  end
end
