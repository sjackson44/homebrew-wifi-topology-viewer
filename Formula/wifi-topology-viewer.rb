class WifiTopologyViewer < Formula
  desc "CLI for launching the Wi-Fi topology viewer"
  homepage "https://github.com/sjackson44/wifi-topology-viewer"
  url "https://registry.npmjs.org/wifi-topology-viewer/-/wifi-topology-viewer-0.1.2.tgz"
  sha256 "a5ddbe2bf30c9520a819c5f476b701af66ed38ec523106ec743e13fbdf5d638e"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args(prefix: false)
    bin.install_symlink Dir[libexec/"bin/*"]
  end

  test do
    assert_predicate bin/"wifi-topology-viewer", :exist?
  end
end
