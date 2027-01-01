class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.164.1"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.164.1/infersec-conduit-1.164.1-linux-x64.tar.gz"
    sha256 "b9969c1b53d099451b349673e2bb650a965223a3a7e3772bd0be12bbffe2f756"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.164.1/infersec-conduit-1.164.1-macos-arm64.tar.gz"
    sha256 "fd52c58b3311342328e5ba1243bb10e80140c9430050ce2d4022d975ba1af98a"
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
