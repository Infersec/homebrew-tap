class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.154.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.154.0/infersec-conduit-1.154.0-linux-x64.tar.gz"
    sha256 "515f7f1f3509ffa47a27e74b30c2bf3ca2b525e9f474e53dd741fa3fd2e83e0e"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.154.0/infersec-conduit-1.154.0-macos-arm64.tar.gz"
    sha256 "a6899f269514b36fe4dce2cc183e1a2b4fd694904f5c8375ab08151b991bba1f"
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
