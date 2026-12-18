class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.151.2"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.151.2/infersec-conduit-1.151.2-linux-x64.tar.gz"
    sha256 "50500d51b5143d7143b4715d6bfae6ac6db46be32b10d9f8740b4560b9d82b9e"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.151.2/infersec-conduit-1.151.2-macos-arm64.tar.gz"
    sha256 "02572aaa85c020b12fe9e6d21760893fe7821e522a98c9ed006c9e89d9a95d11"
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
