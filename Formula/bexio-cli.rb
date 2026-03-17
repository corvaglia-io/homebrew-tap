class BexioCli < Formula
  desc "Human-first CLI for the Bexio API"
  homepage "https://github.com/corvaglia-io/bexio-cli"
  url "https://github.com/corvaglia-io/bexio-cli/releases/download/v0.1.0/bexio-cli-0.1.0.tgz"
  sha256 "9cb7cf7e339bb32f16e667e3facd25d6b772b692229284c0f1d32df89f67b161"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    output = shell_output("#{bin}/bexio --help")
    assert_match "bexio", output
  end
end
