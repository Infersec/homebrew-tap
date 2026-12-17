class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "9.9.9"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/9.9.9/infersec-conduit-9.9.9-linux-x64.tar.gz"
    sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/9.9.9/infersec-conduit-9.9.9-macos-arm64.tar.gz"
    sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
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
