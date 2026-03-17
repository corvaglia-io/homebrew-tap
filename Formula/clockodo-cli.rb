class ClockodoCli < Formula
  desc "A terminal-first CLI for Clockodo"
  homepage "https://github.com/corvaglia-io/clockodo-cli"
  url "https://github.com/corvaglia-io/clockodo-cli/releases/download/v0.1.0/clockodo-cli-0.1.0.tgz"
  sha256 "54364389ef713db1a2cc6256d1d74d578b8a408953d2b1cc3597d576746f62fb"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    output = shell_output("#{bin}/clockodo --help")
    assert_match "clockodo", output
  end
end
