class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.153.1"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.153.1/infersec-conduit-1.153.1-linux-x64.tar.gz"
    sha256 "fd1efdbfc7b618160e5fe726674217ba04faf9344f4bc6d78209c4b6f982ef53"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.153.1/infersec-conduit-1.153.1-macos-arm64.tar.gz"
    sha256 "c63964cf3dd374eb5eddf9dd00fb4d09182fe0773ded907a1afcd402a84db68a"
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
