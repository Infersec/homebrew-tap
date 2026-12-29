class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.161.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.161.0/infersec-conduit-1.161.0-linux-x64.tar.gz"
    sha256 "21134675d6cc0dcc026465d8959292debad39fb4823dd2bad78f1fd3ca28f09d"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.161.0/infersec-conduit-1.161.0-macos-arm64.tar.gz"
    sha256 "49c9dfea50bd594e861353e0fd6b8515d852ce7a6a59080d81e5414b8fc2e387"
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
