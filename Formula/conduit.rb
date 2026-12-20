class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.153.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.153.0/infersec-conduit-1.153.0-linux-x64.tar.gz"
    sha256 "3059118527a113e676875f48cf8b6c002a3d417c2476bac37ad594b028f7fef9"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.153.0/infersec-conduit-1.153.0-macos-arm64.tar.gz"
    sha256 "59ca9ab6de092427050ba2774c0c022f510a23a2115027c0548cb9ff79ad527d"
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
