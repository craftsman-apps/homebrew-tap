class Ambit < Formula
  desc "Install, check and validate Ambit, the open-source MCP and LLM gateway"
  homepage "https://ambitproject.dev"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.6.0/ambit_darwin_arm64.tar.gz"
      sha256 "8a7bf67cd4029d4fb73633f12d4b8e39fd7bb562acabfba43634015ae5116bae"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.6.0/ambit_darwin_amd64.tar.gz"
      sha256 "f85669600c4622976dd1c66c64499f906e9aa88bb3e8ff6497d71732ce46ee54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.6.0/ambit_linux_arm64.tar.gz"
      sha256 "de05824a88cbfeb6b5a883fd14929327f591ef494688f8ed7d5ee46fd091bb1c"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.6.0/ambit_linux_amd64.tar.gz"
      sha256 "42844ebb22bc95d139acd86f84a348c4742d6b76db4eb197a80f4a3595a6cc57"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
