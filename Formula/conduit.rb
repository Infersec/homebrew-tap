class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.152.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.152.0/infersec-conduit-1.152.0-linux-x64.tar.gz"
    sha256 "973ffbaf7e3875b3477e2dab18f08596d21c58cc69bc00d9dcf26cfaa5c86dfe"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.152.0/infersec-conduit-1.152.0-macos-arm64.tar.gz"
    sha256 "311dc92d0c2cf1933578d893a0255ef6df25c749ce08c81e4e84c2368c8ebde4"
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
