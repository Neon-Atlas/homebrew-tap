class Harrington < Formula
  desc "Build apps with AI models, from idea to release, in your terminal"
  homepage "https://harrington.technology"
  url "https://github.com/Neon-Atlas/homebrew-tap/releases/download/v1.0.2/harrington-1.0.2.tar.gz"
  sha256 "f4d0a26f3419403f36294cc032646df165f339d0b693de2eaaf249af8eac1151"
  version "1.0.2"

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
