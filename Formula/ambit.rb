class Ambit < Formula
  desc "Enterprise control proxy for AI agents: install, check and validate Ambit"
  homepage "https://ambitproject.dev"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.0/ambit_darwin_arm64.tar.gz"
      sha256 "179bacb83844a417ec10e70c7ed6fa169ec10dc70b4513def13ef9b5d02f8673"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.0/ambit_darwin_amd64.tar.gz"
      sha256 "8537b3949b80ad536b99cbb6b18d091094a6386755473ab75ce3bf4199d4eb4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.0/ambit_linux_arm64.tar.gz"
      sha256 "b8344282b82a6e33de095a2c8dd1e3e727eb569e6ecf5a109a2767b0d627266b"
    end
    on_intel do
      url "https://github.com/craftsman-apps/ambit/releases/download/v0.8.0/ambit_linux_amd64.tar.gz"
      sha256 "818ce89404675fd9d8054b1d75a7075b2a5d1b67387082ad4eb84bf4c5b92fbc"
    end
  end

  def install
    bin.install "ambit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ambit version --kubeconfig /dev/null")
  end
end
