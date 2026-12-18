class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.151.1"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.151.1/infersec-conduit-1.151.1-linux-x64.tar.gz"
    sha256 "2c6b94ddf8627798369f3f399558a9b882ef5dd3569b1493aed96c08c676317e"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.151.1/infersec-conduit-1.151.1-macos-arm64.tar.gz"
    sha256 "1b562cb6a39f2cfc20e71742b682b62168eb2627135833b2dbaa0eec204bf944"
  else
    on_macos do
      raise "Infersec Conduit provides macOS arm64 and Linux x64 builds. On Intel Macs use: npx @infersec/conduit"
    end
    on_linux do
      raise "Infersec Conduit provides Linux x64 builds. On Linux arm64 use: npx @infersec/conduit"
    end
  end

  def install
    bin.install "infersec-conduit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/infersec-conduit --version")
  end
end
