class Harrington < Formula
  desc "Build apps with AI models, from idea to release, in your terminal"
  homepage "https://harrington.technology"
  url "https://github.com/Neon-Atlas/harrington/releases/download/v1.17.0/harrington-1.17.0.tar.gz"
  sha256 "311fd7824055b40528715efb5dacb43999ad0fab8b85bba9c77dbffc7d1a6c6d"
  version "1.17.0"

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
