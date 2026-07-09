class EnclaveCli < Formula
  desc "Secure secrets management CLI for developer teams"
  homepage "https://enclave.ankitbhavarthe.xyz"
  url "https://registry.npmjs.org/@ankitbhavarthe/enclave-cli/-/enclave-cli-0.1.6.tgz"
  sha256 "952733dd8b9b8ad763c395090e637b3861bc6b0e67a6813d34c5e733a60dda38"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args(keep_bin: true)
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    system "#{bin}/enc", "--version"
  end
end
