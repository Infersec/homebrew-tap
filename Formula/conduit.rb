class Conduit < Formula
  desc "Infersec conduit agent for connecting local LLMs to the cloud"
  homepage "https://infersec.ai"
  version "1.158.0"
  license :cannot_represent

  if OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://files.infersec.ai/conduit/1.158.0/infersec-conduit-1.158.0-linux-x64.tar.gz"
    sha256 "efbfea1a621a1a7413ace337c0649c7ce58df83d82f2939ef3d13f92d570c48f"
  elsif OS.mac? && Hardware::CPU.arm?
    url "https://files.infersec.ai/conduit/1.158.0/infersec-conduit-1.158.0-macos-arm64.tar.gz"
    sha256 "8540aa1abe6261ab8d8fbc0c7aae9db0d374dc916b8223ae74caaf9bc08def04"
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
