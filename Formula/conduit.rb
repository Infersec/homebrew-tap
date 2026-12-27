class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.159.2"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.159.2/infersec-conduit-1.159.2-linux-x64.tar.gz"
    sha256 "60d01bc10b046a7a6fbf022c3225efaee3838df45a2396dff8479fc87c41e96b"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.159.2/infersec-conduit-1.159.2-macos-arm64.tar.gz"
    sha256 "168baaac662b33099c3cf5156fa8e177e93cafc664f6251e84db0fee56e4c039"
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
